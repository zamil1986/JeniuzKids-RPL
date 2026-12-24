/// Persetujuan Wali dan izin berbagi TBM (PRD §5.9, ADR-0003).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'otorisasi_sinkron.dart';
import 'tipe_dasar.dart';

/// Cara persetujuan diberikan (PRD §7 `metode_persetujuan`).
enum MetodePersetujuan {
  consentDigitalWali('CONSENT_DIGITAL_WALI'),
  unggahanFormFisik('UNGGAHAN_FORM_FISIK');

  const MetodePersetujuan(this.kode);
  final String kode;

  static MetodePersetujuan dariKode(String kode) => values.firstWhere(
    (e) => e.kode == kode,
    orElse: () =>
        throw ArgumentError.value(kode, 'kode', 'bukan kode MetodePersetujuan'),
  );
}

/// Isi satu baris `persetujuan_wali`, tanpa id dan berkas form fisik.
final class KeadaanPersetujuan {
  const KeadaanPersetujuan({
    required this.status,
    required this.izinBerbagiTbm,
    this.metode,
    this.waktuPersetujuan,
    this.waktuIzinTbmDicabut,
  });

  /// Siswa baru: `MENUNGGU`, izin TBM mati (PRD §5.1).
  static const awal = KeadaanPersetujuan(
    status: StatusPersetujuan.menunggu,
    izinBerbagiTbm: false,
  );

  final StatusPersetujuan status;
  final bool izinBerbagiTbm;

  /// `null` selama `MENUNGGU`.
  final MetodePersetujuan? metode;

  /// Waktu status persetujuan terakhir diubah.
  final DateTime? waktuPersetujuan;

  /// Waktu terakhir siswa berhenti menjadi Siswa Binaan. Percobaan TBM yang
  /// dikerjakan sebelum waktu ini tetap diterima (PRD §5.8).
  final DateTime? waktuIzinTbmDicabut;

  bool get isBinaan =>
      isSiswaBinaan(statusPersetujuan: status, izinBerbagiTbm: izinBerbagiTbm);

  @override
  bool operator ==(Object other) =>
      other is KeadaanPersetujuan &&
      other.status == status &&
      other.izinBerbagiTbm == izinBerbagiTbm &&
      other.metode == metode &&
      other.waktuPersetujuan == waktuPersetujuan &&
      other.waktuIzinTbmDicabut == waktuIzinTbmDicabut;

  @override
  int get hashCode => Object.hash(
    status,
    izinBerbagiTbm,
    metode,
    waktuPersetujuan,
    waktuIzinTbmDicabut,
  );

  @override
  String toString() =>
      'KeadaanPersetujuan(${status.kode}, izinTbm: $izinBerbagiTbm, '
      'metode: ${metode?.kode}, waktu: $waktuPersetujuan, '
      'dicabut: $waktuIzinTbmDicabut)';
}

/// Wali mengubah persetujuan dan izin TBM anaknya.
///
/// - Wali tidak bisa kembali ke `MENUNGGU`, dan izin TBM butuh `DISETUJUI`
///   (`ERR_MASUKAN_TIDAK_SAH`).
/// - Status yang berubah mencatat [sekarang] sebagai waktu persetujuan dengan
///   metode consent digital wali; mengubah izin saja tidak.
/// - Setiap kali siswa berhenti menjadi Siswa Binaan (izin dimatikan, atau
///   persetujuan dicabut), `waktuIzinTbmDicabut` diisi [sekarang].
HasilDomain<KeadaanPersetujuan> ubahPersetujuanWali({
  required KeadaanPersetujuan lama,
  required StatusPersetujuan status,
  required bool izinBerbagiTbm,
  required DateTime sekarang,
}) {
  if (status == StatusPersetujuan.menunggu) {
    return const Gagal(KodeGalat.masukanTidakSah);
  }
  if (izinBerbagiTbm && status != StatusPersetujuan.disetujui) {
    return const Gagal(KodeGalat.masukanTidakSah);
  }
  final statusBerubah = status != lama.status;
  final berhentiBinaan =
      lama.isBinaan &&
      !isSiswaBinaan(statusPersetujuan: status, izinBerbagiTbm: izinBerbagiTbm);
  return Berhasil(
    KeadaanPersetujuan(
      status: status,
      izinBerbagiTbm: izinBerbagiTbm,
      metode: statusBerubah
          ? MetodePersetujuan.consentDigitalWali
          : lama.metode,
      waktuPersetujuan: statusBerubah ? sekarang : lama.waktuPersetujuan,
      waktuIzinTbmDicabut: berhentiBinaan ? sekarang : lama.waktuIzinTbmDicabut,
    ),
  );
}
