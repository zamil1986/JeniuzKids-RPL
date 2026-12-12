/// Progres Level dan state machine status belajar siswa (PRD §5.4, §5.5).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'pembulatan.dart';
import 'status_bab.dart';
import 'tipe_dasar.dart';

/// Progres Level: jumlah Bab Tuntas ÷ jumlah bab di level aktif × 100,
/// dibulatkan 2 desimal half-up (PRD §5.4).
double progresLevel({required int jumlahBabTuntas, required int jumlahBab}) {
  if (jumlahBab <= 0) {
    throw ArgumentError.value(jumlahBab, 'jumlahBab', 'harus > 0');
  }
  if (jumlahBabTuntas < 0 || jumlahBabTuntas > jumlahBab) {
    throw ArgumentError.value(
      jumlahBabTuntas,
      'jumlahBabTuntas',
      'harus di antara 0 dan $jumlahBab',
    );
  }
  return bulatkanDuaDesimal(jumlahBabTuntas / jumlahBab * 100);
}

/// Progres Level minimal agar siswa Siap Asesmen Ulang (PRD §5.5).
const double ambangSiapAsesmenUlang = 85;

/// Menghitung ulang status belajar setiap kali status bab berubah (PRD §5.5).
///
/// [statusBab] berisi status bab level aktif yang sudah ada (misalnya baris
/// `status_bab_siswa`); bab tanpa baris dianggap belum tuntas dan tidak
/// remedial. Penyebut Progres Level selalu [jumlahBabLevelAktif], bukan
/// banyaknya [statusBab].
///
/// - ada bab remedial → [StatusBelajar.remedialBab];
/// - Progres Level ≥ 85,00 → [StatusBelajar.siapAsesmenUlang];
/// - selain itu → [StatusBelajar.berlatih].
///
/// [StatusBelajar.belumAsesmenAwal] dan [StatusBelajar.lulusFase] hanya
/// berubah lewat transisi eksplisit, jadi dikembalikan apa adanya.
StatusBelajar hitungUlangStatusBelajar(
  StatusBelajar sekarang,
  Iterable<StatusBab> statusBab, {
  required int jumlahBabLevelAktif,
}) {
  if (sekarang == StatusBelajar.belumAsesmenAwal ||
      sekarang == StatusBelajar.lulusFase) {
    return sekarang;
  }
  if (statusBab.any((b) => b.wajibUlangRemedial)) {
    return StatusBelajar.remedialBab;
  }
  return _progresDari(statusBab, jumlahBabLevelAktif) >= ambangSiapAsesmenUlang
      ? StatusBelajar.siapAsesmenUlang
      : StatusBelajar.berlatih;
}

double _progresDari(Iterable<StatusBab> statusBab, int jumlahBab) =>
    progresLevel(
      jumlahBabTuntas: statusBab.where((b) => b.isTuntas).length,
      jumlahBab: jumlahBab,
    );

const _prasyaratBelumTerpenuhi = Gagal(KodeGalat.prerequisiteNotMet);

/// Pengesahan asesmen awal: `BELUM_ASESMEN_AWAL` → `BERLATIH` (PRD §5.2).
/// Dari status lain → `ERR_PREREQUISITE_NOT_MET`.
HasilDomain<StatusBelajar> sahkanAsesmenAwal(StatusBelajar sekarang) =>
    sekarang == StatusBelajar.belumAsesmenAwal
    ? const Berhasil(StatusBelajar.berlatih)
    : _prasyaratBelumTerpenuhi;

/// Level aktif dan status belajar sesudah asesmen ulang lulus.
typedef HasilAsesmenUlangLulus = ({Level levelAktif, StatusBelajar status});

/// Asesmen ulang lulus dari `SIAP_ASESMEN_ULANG` (PRD §5.5, §5.6):
/// Level 1/2 → level berikutnya dengan status `BERLATIH`; Level 3 →
/// `LULUS_FASE` (level aktif tetap Level 3). Progres level baru 0 karena
/// belum ada bab tuntas di level itu. Dari status lain →
/// `ERR_PREREQUISITE_NOT_MET`.
HasilDomain<HasilAsesmenUlangLulus> asesmenUlangLulus(
  StatusBelajar sekarang, {
  required Level levelAktif,
}) {
  if (sekarang != StatusBelajar.siapAsesmenUlang) {
    return _prasyaratBelumTerpenuhi;
  }
  final berikutnya = levelAktif.berikutnya;
  return Berhasil(
    berikutnya == null
        ? (levelAktif: levelAktif, status: StatusBelajar.lulusFase)
        : (levelAktif: berikutnya, status: StatusBelajar.berlatih),
  );
}

/// Asesmen ulang gagal: `SIAP_ASESMEN_ULANG` → `REMEDIAL_BAB` (PRD §5.5,
/// §5.7). Dari status lain → `ERR_PREREQUISITE_NOT_MET`.
HasilDomain<StatusBelajar> asesmenUlangGagal(StatusBelajar sekarang) =>
    sekarang == StatusBelajar.siapAsesmenUlang
    ? const Berhasil(StatusBelajar.remedialBab)
    : _prasyaratBelumTerpenuhi;

/// Satu percobaan latihan di antrean tertunda HP yang belum di-ack server.
final class PercobaanTertunda {
  const PercobaanTertunda({
    required this.idBab,
    required this.skor,
    required this.waktuKerjaAsli,
  });

  final String idBab;
  final double skor;
  final DateTime waktuKerjaAsli;
}

/// Progres Level perkiraan di HP: status bab terakhir dari server, ditambah
/// antrean tertunda yang diterapkan dengan [terapkanPercobaanLatihan]
/// (PRD §5.8, ADR-0003). Server tetap menjadi sumber kebenaran.
///
/// [ambangLulusBabLevelAktif] memetakan id **setiap** bab di level aktif ke
/// ambang lulusnya; bab yang tidak ada di [statusBabServer] dianggap
/// [StatusBab.awal]. Percobaan untuk bab di luar level aktif diabaikan.
/// Urutan antrean tidak berpengaruh karena Skor Bab memakai high-water mark
/// dan penghapusan remedial bergantung pada waktu kerja tiap percobaan.
double progresPerkiraan({
  required Map<String, double> ambangLulusBabLevelAktif,
  required Map<String, StatusBab> statusBabServer,
  required Iterable<PercobaanTertunda> antreanTertunda,
}) {
  final statusBab = statusBabPerkiraan(
    ambangLulusBabLevelAktif: ambangLulusBabLevelAktif,
    statusBabServer: statusBabServer,
    antreanTertunda: antreanTertunda,
  );
  return _progresDari(statusBab.values, statusBab.length);
}

/// Status bab perkiraan di HP per id bab level aktif, dengan aturan yang sama
/// seperti [progresPerkiraan]. Dipakai peta bab Layar 1.
Map<String, StatusBab> statusBabPerkiraan({
  required Map<String, double> ambangLulusBabLevelAktif,
  required Map<String, StatusBab> statusBabServer,
  required Iterable<PercobaanTertunda> antreanTertunda,
}) {
  final statusBab = {
    for (final idBab in ambangLulusBabLevelAktif.keys)
      idBab: statusBabServer[idBab] ?? StatusBab.awal,
  };
  for (final p in antreanTertunda) {
    final lama = statusBab[p.idBab];
    if (lama == null) continue;
    statusBab[p.idBab] = terapkanPercobaanLatihan(
      lama,
      skor: p.skor,
      waktuKerjaAsli: p.waktuKerjaAsli,
      ambangLulusBab: ambangLulusBabLevelAktif[p.idBab]!,
    );
  }
  return statusBab;
}
