/// `rombelPdp.daftarkanSiswa` (PRD §5.1, REQ-F01): siswa baru beserta akun
/// walinya.
library;

import 'dart:isolate';
import 'dart:math';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/akun.dart';
import '../akun/kata_sandi.dart';
import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import 'isian.dart';
import 'rombel.dart';

/// Panjang salt PIN Profil dalam byte, sama dengan seed.
const _panjangSaltPin = 16;

final _acak = Random.secure();

/// Mendaftarkan siswa ke [idRombel] milik guru pemanggil: `AKTIF`,
/// `BELUM_ASESMEN_AWAL`, tanpa level, persetujuan wali `MENUNGGU`.
///
/// `usernameWali` milik akun wali → ditautkan, kata sandinya tidak berubah;
/// milik peran lain → `ERR_USERNAME_TERPAKAI`; belum ada → akun wali baru
/// dengan nama dan kata sandi awal dari guru. Siswa, akun wali, dan
/// persetujuan tersimpan dalam satu transaksi.
Future<HasilPendaftaranSiswa> daftarkanSiswa(
  Session session, {
  required UuidValue idRombel,
  required DataSiswaBaru data,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, {Peran.guruKelas});
  await pastikanGuruRombel(session, guru, idRombel);

  final namaLengkap = isianSah(
    rapikanTeksWajib(data.namaLengkap, panjangMaks: panjangMaksNamaLengkap),
    'Isi nama lengkap siswa, paling panjang $panjangMaksNamaLengkap huruf.',
  );
  final namaPanggilan = isianSah(
    rapikanTeksWajib(data.namaPanggilan, panjangMaks: panjangMaksNamaPanggilan),
    'Isi nama panggilan siswa, paling panjang $panjangMaksNamaPanggilan huruf.',
  );
  final nisn = isianSah(
    rapikanTeksWajib(data.nisnLokal, panjangMaks: panjangMaksNisn),
    'Isi NISN siswa, paling panjang $panjangMaksNisn angka atau huruf.',
  );
  isianSah(
    periksaTanggalLahir(data.tanggalLahir, sekarang: sekarang),
    'Tanggal lahir tidak boleh sesudah hari ini.',
  );
  isianSah(
    periksaPinProfil(data.pin),
    'PIN Profil harus $panjangPinProfil angka.',
  );
  final username = normalkanUsername(
    isianSah(
      rapikanUsername(data.usernameWali),
      'Isi nama pengguna atau no. HP wali tanpa spasi, paling panjang '
      '$panjangMaksUsername huruf.',
    ),
  );

  // bcrypt dan PBKDF2 dihitung sebelum transaksi dibuka.
  final waliBaru = await _waliDengan(session, username) == null
      ? await _siapkanWaliBaru(data)
      : null;
  final pin = await _hashPinBaru(data.pin);

  return denganGalatUnik(
    () => session.db.transaction((t) async {
      final rombel = await kunciRombel(session, t, idRombel);
      isiAtauLempar(
        periksaKuotaRombel(
          await statusSiswaRombel(session, t, idRombel),
          kuotaMaksimal: rombel.kuotaMaksimal,
        ),
      );
      // Dengan [waliBaru], username yang keburu dipakai orang lain ditolak
      // unique index.
      final wali = waliBaru == null
          ? (await _waliDengan(session, username, transaction: t))!
          : await simpanAkun(
              session,
              t,
              namaLengkap: waliBaru.nama,
              username: username,
              hashKataSandi: waliBaru.hash,
              peran: Peran.wali,
            );
      final siswa = await Siswa.db.insertRow(
        session,
        Siswa(
          nisnLokal: nisn,
          namaLengkap: namaLengkap,
          namaPanggilan: namaPanggilan,
          tanggalLahir: data.tanggalLahir,
          pinHash: pin.hash,
          pinSalt: pin.salt,
          idRombel: idRombel,
          idWali: wali.id,
          statusBelajar: StatusBelajar.belumAsesmenAwal.kode,
          statusKeanggotaan: StatusKeanggotaan.aktif.kode,
        ),
        transaction: t,
      );
      await PersetujuanWali.db.insertRow(
        session,
        PersetujuanWali(
          idSiswa: siswa.id!,
          statusPersetujuan: StatusPersetujuan.menunggu.kode,
        ),
        transaction: t,
      );
      final dto = await keSiswaRombel(
        session,
        [siswa],
        sekarang: sekarang,
        transaction: t,
      );
      return HasilPendaftaranSiswa(
        siswa: dto.single,
        waliSudahPunyaAkun: waliBaru == null,
      );
    }),
  );
}

/// Akun wali dengan [username]; `null` bila belum ada akun, 422 bila akun itu
/// milik peran lain.
Future<Pengguna?> _waliDengan(
  Session session,
  String username, {
  Transaction? transaction,
}) async {
  final akun = await Pengguna.db.findFirstRow(
    session,
    where: (p) => p.noHpAtauUsername.equals(username),
    transaction: transaction,
  );
  if (akun != null && akun.peran != Peran.wali.kode) {
    throw galatDari(KodeGalat.usernameTerpakai);
  }
  return akun;
}

Future<({String nama, String hash})> _siapkanWaliBaru(
  DataSiswaBaru data,
) async {
  final nama = isianSah(
    rapikanTeksWajib(data.namaWali ?? '', panjangMaks: panjangMaksNamaLengkap),
    'Akun wali ini belum ada. Isi nama wali, paling panjang '
    '$panjangMaksNamaLengkap huruf.',
  );
  final sandi = data.kataSandiWali ?? '';
  isiAtauLempar(periksaKataSandi(sandi));
  return (nama: nama, hash: await hashKataSandi(sandi));
}

Future<({String salt, String hash})> _hashPinBaru(String pin) async {
  final salt = [
    for (var i = 0; i < _panjangSaltPin; i++)
      _acak.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
  final hash = await Isolate.run(() => hashPin(pin: pin, saltHex: salt));
  return (salt: salt, hash: hash);
}
