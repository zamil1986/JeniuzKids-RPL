/// Agregat per rombel untuk Dasbor Kepala Sekolah (PRD §9 Layar 5,
/// REQ-F10). Tidak ada data per siswa di hasilnya, jadi tidak ada peringkat.
library;

import 'pembulatan.dart';
import 'tipe_dasar.dart';

/// Satu siswa rombel sebagai masukan [agregatRombel].
final class FaktaSiswaSekolah {
  const FaktaSiswaSekolah({
    required this.keanggotaan,
    required this.levelAktif,
    required this.persetujuan,
  });

  final StatusKeanggotaan keanggotaan;

  /// `null` selama belum asesmen awal.
  final Level? levelAktif;

  /// `null` bila belum ada baris persetujuan (dianggap Menunggu).
  final StatusPersetujuan? persetujuan;
}

/// Ringkasan satu rombel. Semua hitungan hanya untuk siswa `AKTIF`.
final class AgregatRombel {
  const AgregatRombel({
    required this.jumlahAktif,
    required this.kuotaMaksimal,
    required this.jumlahDisetujui,
    required this.persentasePersetujuan,
    required this.belumAsesmenAwal,
    required this.jumlahPerLevel,
  });

  final int jumlahAktif;
  final int kuotaMaksimal;

  /// Siswa aktif yang persetujuan walinya `DISETUJUI`.
  final int jumlahDisetujui;

  /// [jumlahDisetujui] dibagi [jumlahAktif], dalam persen dua desimal; 0 bila
  /// rombel tanpa siswa aktif.
  final double persentasePersetujuan;

  final int belumAsesmenAwal;

  /// Sebaran level; setiap level selalu ada, walau 0.
  final Map<Level, int> jumlahPerLevel;

  bool get kuotaDipatuhi => jumlahAktif <= kuotaMaksimal;
}

AgregatRombel agregatRombel(
  List<FaktaSiswaSekolah> siswa, {
  required int kuotaMaksimal,
}) {
  final aktif = [
    for (final s in siswa)
      if (s.keanggotaan == StatusKeanggotaan.aktif) s,
  ];
  final disetujui = aktif
      .where((s) => s.persetujuan == StatusPersetujuan.disetujui)
      .length;
  return AgregatRombel(
    jumlahAktif: aktif.length,
    kuotaMaksimal: kuotaMaksimal,
    jumlahDisetujui: disetujui,
    persentasePersetujuan: aktif.isEmpty
        ? 0
        : bulatkanDuaDesimal(disetujui * 100 / aktif.length),
    belumAsesmenAwal: aktif.where((s) => s.levelAktif == null).length,
    jumlahPerLevel: {
      for (final level in Level.values)
        level: aktif.where((s) => s.levelAktif == level).length,
    },
  );
}
