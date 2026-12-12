/// Pengesahan asesmen ulang oleh Guru Kelas (PRD §5.6 butir 4–6, §5.7,
/// §8.2; REQ-F08, REQ-D07). Skor per bab, Nilai Total, keputusan, Remedial
/// Bab, dan Perlu Pendampingan Khusus berasal dari `jeniuzkids_domain`; di
/// sini hanya otorisasi dan penyimpanan.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../status_bab.dart';
import 'sesi_asesmen.dart' show skorSesiPerBab, soalAsesmenUlang;

const _peranGuru = {Peran.guruKelas};

/// `riwayat_asesmen.jenis_asesmen`.
const _jenisAsesmen = 'ASESMEN_ULANG';

/// `asesmen.sahkanAsesmenUlang`: guru wali rombel mengesahkan sesi
/// `DIKIRIM` milik siswa `AKTIF` yang `SIAP_ASESMEN_ULANG` (selain itu 422).
/// [observasiLisan] wajib untuk Level 1 (`ERR_OBSERVASI_WAJIB`) dan
/// diabaikan di Level 2/3; [catatanPedagogis] boleh kosong, tetapi tanpa
/// istilah klinis.
///
/// Dalam satu transaksi, dengan baris siswa dan sesi terkunci: riwayat
/// asesmen, status bab (gagal: skor asesmen dan penanda remedial; naik
/// level: status awal semua bab level baru), baris siswa, lalu sesi
/// `DISAHKAN`.
Future<HasilAsesmenUlang> sahkan(
  Session session, {
  required UuidValue idSesi,
  required Map<String, double>? observasiLisan,
  required String? catatanPedagogis,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final sesiAwal = await SesiAsesmenUlang.db.findById(session, idSesi);
  if (sesiAwal == null) throw galatDari(KodeGalat.tidakBerhak);
  await pastikanGuruRombel(session, guru, sesiAwal.idRombel);
  final catatan = catatanPedagogis?.trim() ?? '';
  isiAtauLempar(periksaIstilahKlinis(catatan));

  return session.db.transaction((t) async {
    final siswa = (await Siswa.db.findById(
      session,
      sesiAwal.idSiswa,
      transaction: t,
      lockMode: LockMode.forUpdate,
    ))!;
    final sesi = (await SesiAsesmenUlang.db.findById(
      session,
      idSesi,
      transaction: t,
      lockMode: LockMode.forUpdate,
    ))!;
    final statusSesi = isiAtauLempar(
      sahkanSesiAsesmen(StatusSesi.dariKode(sesi.statusSesi)),
    );
    isiAtauLempar(
      periksaSiswaAktif(StatusKeanggotaan.dariKode(siswa.statusKeanggotaan)),
    );
    if (siswa.idLevelAktif != sesi.idLevelDiuji) {
      throw galatDari(
        KodeGalat.prerequisiteNotMet,
        pesan: 'Level siswa sudah berubah sejak token dibuat. Buat token baru.',
      );
    }
    final level = Level.dariKode(sesi.idLevelDiuji);

    final babLevel = await MateriBab.db.find(
      session,
      where: (b) => b.idLevel.equals(level.kode),
      transaction: t,
    );
    final skor = skorSesiPerBab(
      await soalAsesmenUlang(session, t, level.kode),
      sesi.jawaban ?? const [],
    );
    if (skor.length != babLevel.length) {
      throw galatDari(
        KodeGalat.prerequisiteNotMet,
        pesan: 'Ada bab di level ini yang belum punya soal asesmen ulang.',
      );
    }
    final skorPerBab = {for (final (b, s) in skor) b.id!.uuid: s};

    final List<double>? observasi;
    if (level == Level.level1) {
      observasi = isiAtauLempar(skorObservasiLisan(observasiLisan ?? const {}));
    } else {
      observasi = null;
    }

    final statusBab = {
      for (final s in await StatusBabSiswa.db.find(
        session,
        where: (s) =>
            s.idSiswa.equals(siswa.id!) &
            s.idBab.inSet({for (final b in babLevel) b.id!}),
        transaction: t,
      ))
        s.idBab.uuid: s.keDomain(),
    };
    final hasil = isiAtauLempar(
      evaluasiAsesmenUlang(
        level: level,
        statusBelajar: StatusBelajar.dariKode(siswa.statusBelajar),
        skorPerBab: skorPerBab,
        ambangLulusBab: {
          for (final b in babLevel) b.id!.uuid: b.ambangLulusBab,
        },
        statusBab: statusBab,
        gagalBeruntun: siswa.jumlahGagalAsesmenBeruntun,
        waktuPengesahan: sekarang,
        observasiLisan: observasi,
      ),
    );

    await RiwayatAsesmen.db.insertRow(
      session,
      RiwayatAsesmen(
        idSiswa: siswa.id!,
        jenisAsesmen: _jenisAsesmen,
        idSesi: sesi.id,
        idLevelDiuji: level.kode,
        // PRD §7: NULL bila LULUS_FASE.
        idLevelHasil: hasil.keputusan == KeputusanAsesmen.lulusFase
            ? null
            : hasil.levelAktif.kode,
        idGuruPenguji: guru.idPengguna,
        skorObservasiLisan: observasi == null ? null : observasiLisan,
        rincianSkorPerBab: skorPerBab,
        nilaiTotal: hasil.nilaiTotal,
        keputusanAsesmen: hasil.keputusan.kode,
        catatanPedagogisGuru: catatan.isEmpty ? null : catatan,
        waktuMulai: sesi.waktuMulai ?? sekarang,
        waktuPengesahan: sekarang,
      ),
      transaction: t,
    );
    final statusBabBaru = {
      for (final MapEntry(key: idBab, value: s) in hasil.statusBab.entries)
        UuidValue.fromString(idBab): s,
      // Lulus: status bab level lama tetap; level baru mulai dari awal.
      if (hasil.keputusan == KeputusanAsesmen.naikLevel)
        for (final b in await MateriBab.db.find(
          session,
          where: (b) => b.idLevel.equals(hasil.levelAktif.kode),
          transaction: t,
        ))
          b.id!: StatusBab.awal,
    };
    if (statusBabBaru.isNotEmpty) {
      await simpanStatusBab(
        session,
        t,
        idSiswa: siswa.id!,
        statusBab: statusBabBaru,
        sekarang: sekarang,
      );
    }
    await Siswa.db.updateRow(
      session,
      siswa.copyWith(
        idLevelAktif: hasil.levelAktif.kode,
        statusBelajar: hasil.statusBelajar.kode,
        persentaseProgres: hasil.progresLevel,
        jumlahGagalAsesmenBeruntun: hasil.gagalBeruntun,
        perluPendampinganKhusus: hasil.perluPendampinganKhusus,
      ),
      columns: (s) => [
        s.idLevelAktif,
        s.statusBelajar,
        s.persentaseProgres,
        s.jumlahGagalAsesmenBeruntun,
        s.perluPendampinganKhusus,
      ],
      transaction: t,
    );
    await SesiAsesmenUlang.db.updateRow(
      session,
      sesi.copyWith(statusSesi: statusSesi.kode),
      columns: (s) => [s.statusSesi],
      transaction: t,
    );

    return HasilAsesmenUlang(
      nilaiTotal: hasil.nilaiTotal,
      keputusanAsesmen: hasil.keputusan.kode,
      idLevelAktifBaru: hasil.levelAktif.kode,
      statusBelajarBaru: hasil.statusBelajar.kode,
      rincianSkorPerBab: skorPerBab,
      daftarBabRemedial: [
        for (final (b, _) in skor)
          if (hasil.statusBab[b.id!.uuid]?.wajibUlangRemedial ?? false) b.id!,
      ],
      perluPendampinganKhusus: hasil.perluPendampinganKhusus,
    );
  });
}
