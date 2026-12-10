/// Pembuatan akun dan login dengan IdP custom: username atau no. HP plus
/// kata sandi, token JWT dari modul auth Serverpod (PRD §5.14, §8; ADR-0014).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../galat.dart';
import '../generated/protocol.dart';
import 'kata_sandi.dart';
import 'peran.dart';

/// Nama metode login yang tercatat di token modul auth.
const metodeLogin = 'jeniuzkids';

/// Username dan no. HP dibandingkan tanpa spasi tepi dan tanpa membedakan
/// huruf besar/kecil.
String normalkanUsername(String username) => username.trim().toLowerCase();

/// Membuat akun beserta AuthUser modul auth dengan id yang sama. Kata sandi
/// < 8 karakter ditolak `ERR_KATA_SANDI_TERLALU_PENDEK` (422). Tidak ada
/// endpoint pendaftaran umum: akun dibuat oleh seed atau oleh endpoint yang
/// memeriksa perannya sendiri (mis. guru membuat akun Perangkat Kelas).
Future<Pengguna> buatAkun(
  Session session, {
  required String namaLengkap,
  required String username,
  required String kataSandi,
  required Peran peran,
  UuidValue? idRombelPerangkat,
}) async {
  isiAtauLempar(periksaKataSandi(kataSandi));
  final hash = await hashKataSandi(kataSandi);
  return session.db.transaction(
    (transaksi) => simpanAkun(
      session,
      transaksi,
      namaLengkap: namaLengkap,
      username: username,
      hashKataSandi: hash,
      peran: peran,
      idRombelPerangkat: idRombelPerangkat,
    ),
  );
}

/// Menyimpan AuthUser dan baris `pengguna` dengan id yang sama di dalam
/// [transaksi]. Kata sandi sudah diperiksa dan di-hash pemanggil, agar bcrypt
/// tidak berjalan selama transaksi terbuka (dipakai juga oleh seed).
Future<Pengguna> simpanAkun(
  Session session,
  Transaction transaksi, {
  required String namaLengkap,
  required String username,
  required String hashKataSandi,
  required Peran peran,
  UuidValue? idRombelPerangkat,
}) async {
  final authUser = await AuthServices.instance.authUsers.create(
    session,
    scopes: {scopePeran(peran)},
    transaction: transaksi,
  );
  return Pengguna.db.insertRow(
    session,
    Pengguna(
      id: authUser.id,
      namaLengkap: namaLengkap,
      noHpAtauUsername: normalkanUsername(username),
      passwordHash: hashKataSandi,
      peran: peran.kode,
      idRombelPerangkat: idRombelPerangkat,
    ),
    transaction: transaksi,
  );
}

/// Login: dibatasi `PembatasPercobaan.loginServer` per username (429), lalu
/// kata sandi diperiksa dengan bcrypt. Username tidak dikenal, kata sandi
/// salah, dan akun nonaktif sama-sama `ERR_LOGIN_GAGAL`.
///
/// Pemeriksaan batas sampai pencatatan hasil berjalan dalam satu transaksi
/// yang memegang advisory lock per username, sehingga tebakan serentak
/// diproses bergiliran dan tidak bisa melewati batas.
Future<HasilLogin> login(
  Session session, {
  required String username,
  required String kataSandi,
  required DateTime sekarang,
}) async {
  const pembatas = PembatasPercobaan.loginServer;
  final kunci = normalkanUsername(username);
  final hasil = await session.db.transaction<Object>((transaksi) async {
    await session.db.unsafeExecute(
      'SELECT pg_advisory_xact_lock(hashtext(@kunci))',
      parameters: QueryParameters.named({'kunci': 'login:$kunci'}),
      transaction: transaksi,
    );
    final riwayat = await LoginGagal.db.find(
      session,
      where: (t) => t.username.equals(kunci),
      transaction: transaksi,
    );
    final waktuGagal = [for (final r in riwayat) r.waktu];
    if (pembatas.periksa(waktuGagal, sekarang) case Gagal(:final kode)) {
      return kode;
    }

    final pengguna = await Pengguna.db.findFirstRow(
      session,
      where: (t) => t.noHpAtauUsername.equals(kunci),
      transaction: transaksi,
    );
    final cocok = await cocokKataSandi(kataSandi, pengguna?.passwordHash);
    await LoginGagal.db.deleteWhere(
      session,
      where: (t) =>
          t.username.equals(kunci) | _sudahTidakBerpengaruh(t, sekarang),
      transaction: transaksi,
    );
    if (pengguna == null || !cocok || !pengguna.statusAktif) {
      await LoginGagal.db.insert(session, [
        for (final w in pembatas.catatGagal(waktuGagal, sekarang))
          LoginGagal(username: kunci, waktu: w),
      ], transaction: transaksi);
      return KodeGalat.loginGagal;
    }
    return pengguna;
  });
  // Galat dilempar sesudah transaksi selesai agar catatan gagal tersimpan.
  final pengguna = switch (hasil) {
    KodeGalat.terlaluBanyakPercobaan => throw galatTerlaluBanyakPercobaan(
      pembatas,
    ),
    KodeGalat kode => throw galatDari(kode),
    Pengguna p => p,
    _ => throw StateError('hasil login tidak dikenal: $hasil'),
  };

  final peran = Peran.dariKode(pengguna.peran);
  final token = await AuthServices.instance.tokenManager.issueToken(
    session,
    authUserId: pengguna.id!,
    method: metodeLogin,
    scopes: {scopePeran(peran)},
  );
  return HasilLogin(
    token: token,
    peran: peran.kode,
    namaLengkap: pengguna.namaLengkap,
    idRombelPerangkat: pengguna.idRombelPerangkat,
  );
}

/// Baris gagal milik username mana pun yang tidak lagi bisa memengaruhi
/// `PembatasPercobaan.loginServer` (lebih tua dari jendela + jeda), agar
/// tabel tidak tumbuh terus oleh username acak.
Expression<dynamic> _sudahTidakBerpengaruh(
  LoginGagalTable t,
  DateTime sekarang,
) {
  const p = PembatasPercobaan.loginServer;
  return t.waktu < sekarang.subtract(p.jendela! + p.jeda);
}
