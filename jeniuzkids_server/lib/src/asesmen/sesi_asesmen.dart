/// Token Sesi Asesmen dan sesi asesmen ulang di Perangkat Kelas
/// (PRD §5.6 butir 1–3, §8; ADR-0005). Aturan status sesi, masa berlaku
/// token, dan skor per bab berasal dari `jeniuzkids_domain`; di sini hanya
/// otorisasi, penyimpanan, dan pembuatan token acak. Waktu [sekarang] adalah
/// jam server yang dioper oleh endpoint.
library;

import 'dart:math';
import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../seed/seed_jlarem.dart' show storageAudio;

const _peranGuru = {Peran.guruKelas};
const _peranPerangkat = {Peran.perangkatKelas};
const _soalAsesmen = 'ASESMEN_ULANG';

final _acak = Random.secure();

/// `asesmen.buatToken`: guru wali rombel membuat token 4 digit untuk siswa
/// `SIAP_ASESMEN_ULANG` yang `AKTIF` (selain itu 422). Token unik di antara
/// token aktif rombel itu, berlaku 60 menit, dan dipakai sekali. Token `MENUNGGU` lama
/// milik siswa yang sama ditandai `KEDALUWARSA`, sehingga satu siswa paling
/// banyak punya satu token yang belum dipakai.
Future<TokenSesiAsesmen> buatToken(
  Session session, {
  required UuidValue idSiswa,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final siswa = await Siswa.db.findById(session, idSiswa);
  if (siswa == null) throw galatDari(KodeGalat.tidakBerhak);
  await pastikanGuruRombel(session, guru, siswa.idRombel);
  isiAtauLempar(
    periksaSiswaAktif(StatusKeanggotaan.dariKode(siswa.statusKeanggotaan)),
  );
  final kedaluwarsaPada = isiAtauLempar(
    periksaBuatTokenSesi(
      StatusBelajar.dariKode(siswa.statusBelajar),
      sekarang: sekarang,
    ),
  );

  return session.db.transaction((t) async {
    await _kunciAdvisory(session, t, 'token-rombel:${siswa.idRombel}');
    await _tandaiKedaluwarsa(session, t, siswa.idRombel, sekarang);
    await SesiAsesmenUlang.db.updateWhere(
      session,
      columnValues: (s) => [s.statusSesi(StatusSesi.kedaluwarsa.kode)],
      where: (s) =>
          s.idSiswa.equals(idSiswa) &
          s.statusSesi.equals(StatusSesi.menunggu.kode),
      transaction: t,
    );
    final terpakai = {
      for (final s in await SesiAsesmenUlang.db.find(
        session,
        where: (s) => s.idRombel.equals(siswa.idRombel) & _aktif(s),
        transaction: t,
      ))
        s.token,
    };
    String token;
    do {
      token = _acak.nextInt(10000).toString().padLeft(4, '0');
    } while (terpakai.contains(token));

    final sesi = await SesiAsesmenUlang.db.insertRow(
      session,
      SesiAsesmenUlang(
        idSiswa: idSiswa,
        idRombel: siswa.idRombel,
        idLevelDiuji: siswa.idLevelAktif!,
        idGuruPembuat: guru.idPengguna,
        token: token,
        kedaluwarsaPada: kedaluwarsaPada,
        statusSesi: StatusSesi.menunggu.kode,
      ),
      transaction: t,
    );
    return TokenSesiAsesmen(
      idSesi: sesi.id!,
      token: token,
      kedaluwarsaPada: kedaluwarsaPada,
    );
  });
}

/// `asesmen.masukSesi`: Perangkat Kelas menukar token dengan nama panggilan
/// dan soal asesmen ulang semua bab di level yang diuji, tanpa kunci jawaban.
///
/// - 5 kali gagal → terkunci 60 dtk (429, `PembatasPercobaan
///   .tokenPerangkatKelas`), dicatat per perangkat;
/// - token yang tidak aktif di rombel perangkat (kedaluwarsa, sudah
///   terpakai, atau tidak dikenal) → 422;
/// - token yang hanya aktif di rombel lain → 403 (AT-14).
///
/// Setiap penolakan selain 429 dihitung sebagai satu kali gagal. Semua
/// langkah berjalan dalam satu transaksi dengan advisory lock per perangkat,
/// dan galat baru dilempar setelah transaksi selesai agar catatan gagal dan
/// penanda `KEDALUWARSA` tersimpan.
Future<SesiAsesmenMasuk> masukSesi(
  Session session, {
  required String token,
  required DateTime sekarang,
}) async {
  final perangkat = await identitasPengguna(session, _peranPerangkat);
  final idPerangkat = perangkat.idPengguna;
  final idRombel = perangkat.idRombelPerangkat;
  if (idRombel == null) throw galatDari(KodeGalat.tidakBerhak);
  const pembatas = PembatasPercobaan.tokenPerangkatKelas;

  final hasil = await session.db.transaction<Object>((t) async {
    await _kunciAdvisory(session, t, 'token-perangkat:$idPerangkat');
    final riwayat = [
      for (final g in await TokenSesiGagal.db.find(
        session,
        where: (g) => g.idPerangkat.equals(idPerangkat),
        transaction: t,
      ))
        g.waktu,
    ];
    if (pembatas.periksa(riwayat, sekarang) case Gagal(:final kode)) {
      return kode;
    }

    Future<void> hapusRiwayatGagal() => TokenSesiGagal.db.deleteWhere(
      session,
      where: (g) => g.idPerangkat.equals(idPerangkat),
      transaction: t,
    );

    Future<KodeGalat> gagal(KodeGalat kode) async {
      await hapusRiwayatGagal();
      await TokenSesiGagal.db.insert(session, [
        for (final w in pembatas.catatGagal(riwayat, sekarang))
          TokenSesiGagal(idPerangkat: idPerangkat, waktu: w),
      ], transaction: t);
      return kode;
    }

    await _tandaiKedaluwarsa(session, t, idRombel, sekarang);
    // Hanya token aktif yang dicari: token lama (terpakai atau kedaluwarsa)
    // berangka sama di rombel ini tidak boleh menutupi token aktif rombel
    // lain, yang harus 403.
    final sesi = await SesiAsesmenUlang.db.findFirstRow(
      session,
      where: (s) =>
          s.idRombel.equals(idRombel) & s.token.equals(token) & _aktif(s),
      transaction: t,
    );
    if (sesi == null) {
      final diRombelLain = await SesiAsesmenUlang.db.findFirstRow(
        session,
        where: (s) =>
            s.idRombel.notEquals(idRombel) & s.token.equals(token) & _aktif(s),
        transaction: t,
      );
      return gagal(
        diRombelLain != null
            ? KodeGalat.tidakBerhak
            : KodeGalat.prerequisiteNotMet,
      );
    }
    final StatusSesi statusBaru;
    switch (masukSesiAsesmen(
      StatusSesi.dariKode(sesi.statusSesi),
      kedaluwarsaPada: sesi.kedaluwarsaPada,
      sekarang: sekarang,
    )) {
      case Gagal(:final kode):
        return gagal(kode);
      case Berhasil(:final isi):
        statusBaru = isi;
    }

    await hapusRiwayatGagal();
    await SesiAsesmenUlang.db.updateRow(
      session,
      sesi.copyWith(
        statusSesi: statusBaru.kode,
        idPerangkatPengguna: idPerangkat,
        waktuMulai: sekarang,
      ),
      transaction: t,
    );
    final siswa = (await Siswa.db.findById(
      session,
      sesi.idSiswa,
      transaction: t,
    ))!;
    final soal = await soalAsesmenUlang(session, t, sesi.idLevelDiuji);
    return SesiAsesmenMasuk(
      idSesi: sesi.id!,
      namaPanggilan: siswa.namaPanggilan,
      soal: [
        for (final (bab, s) in soal)
          SoalAsesmenUlang(
            id: s.id!,
            idBab: bab.id!,
            nomorUrutBab: bab.nomorUrutBab,
            kategoriKompetensi: bab.kategoriKompetensi,
            teksBacaan:
                s.jenisKompetensiSoal == JenisKompetensiSoal.pemahamanIsi.kode
                ? bab.teksBacaan
                : null,
            pertanyaanTeks: s.pertanyaanTeks,
            teksAudioPrompt: s.teksAudioPrompt,
            urlAudioPrompt: s.urlAudioPrompt,
            urlIlustrasi: s.urlIlustrasi,
            opsiA: s.opsiA,
            opsiB: s.opsiB,
            opsiC: s.opsiC,
          ),
      ],
    );
  });
  return switch (hasil) {
    KodeGalat.terlaluBanyakPercobaan => throw galatTerlaluBanyakPercobaan(
      pembatas,
    ),
    KodeGalat kode => throw galatDari(kode),
    SesiAsesmenMasuk masuk => masuk,
    _ => throw StateError('hasil masukSesi tidak dikenal: $hasil'),
  };
}

/// `asesmen.audioSoal`: berkas audio soal [idSoal] untuk Perangkat Kelas yang
/// membuka sesi [idSesi]. Sesi harus `DIKERJAKAN` (422). Soal di luar sesi itu
/// dan soal tanpa audio → 403.
Future<ByteData> audioSoal(
  Session session, {
  required UuidValue idSesi,
  required UuidValue idSoal,
}) async {
  final perangkat = await identitasPengguna(session, _peranPerangkat);
  final sesi = await SesiAsesmenUlang.db.findById(session, idSesi);
  if (sesi == null || !_milikPerangkat(sesi, perangkat)) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  if (StatusSesi.dariKode(sesi.statusSesi) != StatusSesi.dikerjakan) {
    throw galatDari(KodeGalat.prerequisiteNotMet);
  }
  final soal = await Soal.db.findById(session, idSoal);
  final idBab = soal?.idBab;
  final kunci = soal?.urlAudioPrompt;
  if (soal == null ||
      idBab == null ||
      kunci == null ||
      soal.peruntukanSoal != _soalAsesmen ||
      (await MateriBab.db.findById(session, idBab))?.idLevel !=
          sesi.idLevelDiuji) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  return session.storage.retrieveFile(storageId: storageAudio, path: kunci);
}

/// `asesmen.kirimJawaban`: hanya Perangkat Kelas yang membuka sesi itu yang
/// boleh mengirim (selain itu 403). Sesi harus `DIKERJAKAN` (422); jawaban
/// yang dikirim sesudah `kedaluwarsa_pada` token tetap diterima, karena batas
/// token hanya membatasi `masukSesi`. Setiap jawaban harus untuk soal sesi itu, paling banyak
/// satu per soal, dan berisi A, B, atau C (422). Soal tanpa jawaban dinilai
/// salah. Status sesi menjadi `DIKIRIM`.
///
/// Kiriman ulang dengan jawaban yang sama diterima tanpa mengubah apa pun:
/// bila balasan pertama hilang di jaringan, perangkat boleh mengirim lagi.
Future<void> kirimJawaban(
  Session session, {
  required UuidValue idSesi,
  required List<JawabanSesi> jawaban,
  required DateTime sekarang,
}) async {
  final perangkat = await identitasPengguna(session, _peranPerangkat);
  final galat = await session.db.transaction<KodeGalat?>((t) async {
    final sesi = await SesiAsesmenUlang.db.findById(
      session,
      idSesi,
      transaction: t,
      lockMode: LockMode.forUpdate,
    );
    if (sesi == null || !_milikPerangkat(sesi, perangkat)) {
      return KodeGalat.tidakBerhak;
    }
    final tersimpan = StatusSesi.dariKode(sesi.statusSesi);
    if (tersimpan.adaJawaban && _jawabanSama(sesi.jawaban, jawaban)) {
      return null;
    }
    final statusBaru = kirimJawabanSesi(
      statusSesiPada(
        tersimpan,
        kedaluwarsaPada: sesi.kedaluwarsaPada,
        sekarang: sekarang,
      ),
    );
    switch (statusBaru) {
      case Gagal(:final kode):
        await _simpanBilaKedaluwarsa(session, t, sesi, sekarang);
        return kode;
      case Berhasil(isi: final status):
        final idSoalSesi = {
          for (final (_, s) in await soalAsesmenUlang(
            session,
            t,
            sesi.idLevelDiuji,
          ))
            s.id!.uuid,
        };
        if (periksaJawabanSesi(
              [
                for (final j in jawaban)
                  (idSoal: j.idSoal.uuid, jawaban: j.jawaban),
              ],
              idSoalSesi: idSoalSesi,
            )
            case Gagal(:final kode)) {
          return kode;
        }
        await SesiAsesmenUlang.db.updateRow(
          session,
          sesi.copyWith(
            statusSesi: status.kode,
            jawaban: jawaban,
            waktuDikirim: sekarang,
          ),
          transaction: t,
        );
        return null;
    }
  });
  if (galat != null) throw galatDari(galat);
}

/// `asesmen.tinjauanSesi`: guru wali rombel membaca status sesi (untuk
/// polling Menunggu → Dikerjakan → Dikirim) dan skor per bab sementara
/// setelah jawaban dikirim. Sesi aktif yang lewat waktunya disimpan sebagai
/// `KEDALUWARSA`.
Future<TinjauanSesiAsesmen> tinjauanSesi(
  Session session, {
  required UuidValue idSesi,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final sesi = await SesiAsesmenUlang.db.findById(session, idSesi);
  if (sesi == null) throw galatDari(KodeGalat.tidakBerhak);
  await pastikanGuruRombel(session, guru, sesi.idRombel);

  return session.db.transaction((t) async {
    final status = await _simpanBilaKedaluwarsa(session, t, sesi, sekarang);
    final siswa = (await Siswa.db.findById(
      session,
      sesi.idSiswa,
      transaction: t,
    ))!;
    final jawaban = sesi.jawaban;
    final skorPerBab = <SkorBabSesi>[];
    if (jawaban != null && status.adaJawaban) {
      final soal = await soalAsesmenUlang(session, t, sesi.idLevelDiuji);
      for (final (bab, skor) in skorSesiPerBab(soal, jawaban)) {
        skorPerBab.add(
          SkorBabSesi(
            idBab: bab.id!,
            nomorUrutBab: bab.nomorUrutBab,
            kategoriKompetensi: bab.kategoriKompetensi,
            judulBab: bab.judulBab,
            skor: skor,
          ),
        );
      }
    }
    return TinjauanSesiAsesmen(
      idSesi: sesi.id!,
      idSiswa: sesi.idSiswa,
      namaPanggilan: siswa.namaPanggilan,
      idLevelDiuji: sesi.idLevelDiuji,
      statusSesi: status.kode,
      kedaluwarsaPada: sesi.kedaluwarsaPada,
      waktuDikirim: sesi.waktuDikirim,
      skorPerBab: skorPerBab,
    );
  });
}

/// Sesi di rombel perangkat ini yang tidak dibuka oleh perangkat lain.
bool _milikPerangkat(SesiAsesmenUlang sesi, IdentitasPengguna perangkat) =>
    sesi.idRombel == perangkat.idRombelPerangkat &&
    (sesi.idPerangkatPengguna == null ||
        sesi.idPerangkatPengguna == perangkat.idPengguna);

bool _jawabanSama(List<JawabanSesi>? tersimpan, List<JawabanSesi> dikirim) {
  if (tersimpan == null || tersimpan.length != dikirim.length) return false;
  final perSoal = {for (final j in tersimpan) j.idSoal: j.jawaban};
  return dikirim.every((j) => perSoal[j.idSoal] == j.jawaban);
}

Expression<dynamic> _aktif(SesiAsesmenUlangTable s) => s.statusSesi.inSet({
  for (final st in StatusSesi.values)
    if (st.aktif) st.kode,
});

Future<void> _kunciAdvisory(Session session, Transaction t, String kunci) =>
    session.db.unsafeExecute(
      'SELECT pg_advisory_xact_lock(hashtext(@kunci))',
      parameters: QueryParameters.named({'kunci': kunci}),
      transaction: t,
    );

/// Menandai `KEDALUWARSA` semua sesi aktif rombel yang menurut domain sudah
/// lewat waktunya, agar tokennya lepas dari `uq_token_aktif`.
Future<void> _tandaiKedaluwarsa(
  Session session,
  Transaction t,
  UuidValue idRombel,
  DateTime sekarang,
) async {
  final aktif = await SesiAsesmenUlang.db.find(
    session,
    where: (s) => s.idRombel.equals(idRombel) & _aktif(s),
    transaction: t,
  );
  for (final sesi in aktif) {
    await _simpanBilaKedaluwarsa(session, t, sesi, sekarang);
  }
}

/// Status sesi pada [sekarang]; bila domain menyatakannya `KEDALUWARSA`,
/// simpan perubahan itu.
Future<StatusSesi> _simpanBilaKedaluwarsa(
  Session session,
  Transaction t,
  SesiAsesmenUlang sesi,
  DateTime sekarang,
) async {
  final tersimpan = StatusSesi.dariKode(sesi.statusSesi);
  final status = statusSesiPada(
    tersimpan,
    kedaluwarsaPada: sesi.kedaluwarsaPada,
    sekarang: sekarang,
  );
  if (status != tersimpan) {
    await SesiAsesmenUlang.db.updateRow(
      session,
      sesi.copyWith(statusSesi: status.kode),
      transaction: t,
    );
  }
  return status;
}

/// Skor setiap bab yang punya soal di [soal] (hasil [soalAsesmenUlang]),
/// berurutan seperti [soal]. Soal tanpa jawaban dinilai salah.
List<(MateriBab, double)> skorSesiPerBab(
  List<(MateriBab, Soal)> soal,
  List<JawabanSesi> jawaban,
) {
  final jawabanPerSoal = {for (final j in jawaban) j.idSoal.uuid: j.jawaban};
  final babUrut = <UuidValue, MateriBab>{};
  final kunciPerBab = <UuidValue, Map<String, String>>{};
  for (final (bab, s) in soal) {
    babUrut[bab.id!] = bab;
    (kunciPerBab[bab.id!] ??= {})[s.id!.uuid] = s.kunciJawaban;
  }
  return [
    for (final bab in babUrut.values)
      (
        bab,
        skorAsesmenBab(jawaban: jawabanPerSoal, kunci: kunciPerBab[bab.id!]!),
      ),
  ];
}

/// Soal asesmen ulang semua bab di [idLevel], berurutan menurut kompetensi,
/// nomor urut bab, lalu id soal.
Future<List<(MateriBab, Soal)>> soalAsesmenUlang(
  Session session,
  Transaction t,
  String idLevel,
) async {
  final bab = await MateriBab.db.find(
    session,
    where: (b) => b.idLevel.equals(idLevel),
    orderByList: (b) => [
      b.kategoriKompetensi.asc(),
      b.nomorUrutBab.asc(),
    ],
    transaction: t,
  );
  final babById = {for (final b in bab) b.id!: b};
  final soal = await Soal.db.find(
    session,
    where: (s) =>
        s.idBab.inSet(babById.keys.toSet()) &
        s.peruntukanSoal.equals(_soalAsesmen),
    orderBy: (s) => s.id,
    transaction: t,
  );
  final urutanBab = {for (final (i, b) in bab.indexed) b.id!: i};
  soal.sort((a, b) => urutanBab[a.idBab]!.compareTo(urutanBab[b.idBab]!));
  return [for (final s in soal) (babById[s.idBab]!, s)];
}
