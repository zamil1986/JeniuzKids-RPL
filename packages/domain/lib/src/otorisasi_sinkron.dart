/// Siswa Binaan dan otorisasi per item sinkronisasi (PRD §5.8 butir 1, §5.9,
/// ADR-0003).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'tipe_dasar.dart';

/// Keputusan "diterima" untuk satu item sinkronisasi.
const HasilDomain<void> diterima = Berhasil<void>(null);

/// Fakta server tentang satu siswa saat batch sinkron diproses.
final class KeadaanSiswaSinkron {
  const KeadaanSiswaSinkron({
    required this.statusKeanggotaan,
    required this.statusPersetujuan,
    required this.izinBerbagiTbm,
    required this.waktuIzinTbmDicabut,
  });

  final StatusKeanggotaan statusKeanggotaan;
  final StatusPersetujuan statusPersetujuan;
  final bool izinBerbagiTbm;

  /// Kolom `persetujuan_wali.waktu_izin_tbm_dicabut`; `null` bila izin TBM
  /// belum pernah dicabut.
  final DateTime? waktuIzinTbmDicabut;

  bool get isBinaan => isSiswaBinaan(
    statusPersetujuan: statusPersetujuan,
    izinBerbagiTbm: izinBerbagiTbm,
  );
}

/// Otorisasi satu percobaan latihan dalam batch sinkron (PRD §5.8 butir 1).
/// Penolakan berlaku per item dan tidak menggagalkan batch.
///
/// - Siswa yang tidak `AKTIF` selalu ditolak.
/// - Relawan TBM: siswa binaan, atau [waktuKerjaAsli] sebelum izin TBM dicabut
///   (ADR-0003).
HasilDomain<void> otorisasiItemSinkron({
  required Peran peranPengirim,
  required bool pengirimWaliSiswa,
  required KeadaanSiswaSinkron siswa,
  required DateTime waktuKerjaAsli,
}) {
  if (siswa.statusKeanggotaan != StatusKeanggotaan.aktif) {
    return const Gagal(KodeGalat.tidakBerhak);
  }
  final dicabut = siswa.waktuIzinTbmDicabut;
  final berhak = switch (peranPengirim) {
    Peran.wali => pengirimWaliSiswa,
    Peran.relawanTbm =>
      siswa.isBinaan || (dicabut != null && waktuKerjaAsli.isBefore(dicabut)),
    _ => false,
  };
  return berhak ? diterima : const Gagal(KodeGalat.tidakBerhak);
}

/// Apakah profil siswa harus dihapus dari HP pengirim (`profil_dicabut[]`,
/// PRD §5.8): pengirim tidak lagi berhak mengirim percobaan baru untuknya.
/// Siswa yang tidak `AKTIF` tidak bisa berlatih lagi (PRD §5.11), sehingga
/// profilnya juga dicabut, termasuk dari HP walinya sendiri.
bool isProfilDicabut({
  required Peran peranPengirim,
  required bool pengirimWaliSiswa,
  required KeadaanSiswaSinkron siswa,
}) {
  if (siswa.statusKeanggotaan != StatusKeanggotaan.aktif) return true;
  return switch (peranPengirim) {
    Peran.wali => !pengirimWaliSiswa,
    Peran.relawanTbm => !siswa.isBinaan,
    _ => true,
  };
}

/// Siswa Binaan: persetujuan wali `DISETUJUI` **dan** izin berbagi TBM aktif
/// (PRD §5.9). Selama `MENUNGGU`, hanya akses TBM yang terkunci.
bool isSiswaBinaan({
  required StatusPersetujuan statusPersetujuan,
  required bool izinBerbagiTbm,
}) => statusPersetujuan == StatusPersetujuan.disetujui && izinBerbagiTbm;
