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

/// Keabsahan isi satu percobaan dalam batch sinkron, diperiksa setelah
/// [otorisasiItemSinkron]. Seperti otorisasi, penolakannya per item.
///
/// - [levelAktif] `null` berarti asesmen awal belum disahkan, jadi siswa belum
///   boleh berlatih (PRD §5.2) → `ERR_PREREQUISITE_NOT_MET`.
/// - Bab di atas level aktif → `ERR_TIDAK_BERHAK` (PRD §5.3). Bab level yang
///   sudah dilewati tetap diterima: latihannya bisa terlambat sinkron.
/// - [skor] di luar 0–100 → `ERR_MASUKAN_TIDAK_SAH`.
HasilDomain<void> periksaPercobaanSinkron({
  required Level? levelAktif,
  required Level levelBab,
  required double skor,
}) {
  if (levelAktif == null) return const Gagal(KodeGalat.prerequisiteNotMet);
  if (levelBab.urutan > levelAktif.urutan) {
    return const Gagal(KodeGalat.tidakBerhak);
  }
  // Bentuk ini juga menolak NaN.
  final skorSah = skor >= 0 && skor <= 100;
  return skorSah ? diterima : const Gagal(KodeGalat.masukanTidakSah);
}

/// Panjang maksimal `riwayat_latihan.id_perangkat` (PRD §7).
const int panjangMaksimalIdPerangkat = 64;

/// `id_perangkat` pengirim batch wajib terisi dan paling panjang
/// [panjangMaksimalIdPerangkat] karakter → selain itu `ERR_MASUKAN_TIDAK_SAH`.
HasilDomain<void> periksaIdPerangkat(String idPerangkat) =>
    idPerangkat.trim().isEmpty ||
        idPerangkat.length > panjangMaksimalIdPerangkat
    ? const Gagal(KodeGalat.masukanTidakSah)
    : diterima;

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
