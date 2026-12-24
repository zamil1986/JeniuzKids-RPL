/// Satu Percobaan Latihan di HP dan peta bab Layar 1 (PRD §5.3, §5.4, §9;
/// REQ-F04, ADR-0003).
library;

import 'status_bab.dart';
import 'status_belajar.dart';

final _uuidV4 = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  caseSensitive: false,
);

/// Apakah [id] berbentuk UUID v4 (RFC 9562): kunci idempoten sinkronisasi
/// yang dibuat HP (ADR-0003).
bool isUuidV4(String id) => _uuidV4.hasMatch(id);

/// Satu Percobaan Latihan yang sudah dinilai di HP, siap masuk Antrean
/// Tertunda.
final class PercobaanLatihan {
  const PercobaanLatihan._({
    required this.idPercobaanLokal,
    required this.idBab,
    required this.jumlahBenar,
    required this.jumlahSoal,
    required this.skor,
    required this.waktuKerjaAsli,
  });

  /// UUID v4 buatan HP.
  final String idPercobaanLokal;
  final String idBab;
  final int jumlahBenar;
  final int jumlahSoal;
  final double skor;

  /// Jam HP (UTC) saat percobaan selesai, bukan waktu sinkron.
  final DateTime waktuKerjaAsli;

  /// Bentuk yang dipakai [progresPerkiraan] dan [statusBabPerkiraan].
  PercobaanTertunda get tertunda => PercobaanTertunda(
    idBab: idBab,
    skor: skor,
    waktuKerjaAsli: waktuKerjaAsli,
  );
}

/// Menilai satu percobaan latihan offline (PRD §5.3): skor = % jawaban benar.
/// [jawaban] berurutan sama dengan [kunci]; `null` berarti belum dijawab dan
/// dihitung salah.
///
/// [idPercobaanLokal] harus UUID v4 dan [waktuKerjaAsli] harus UTC; acak dan
/// jam dioper pemanggil (REQ-F04, ADR-0003). Selain itu [ArgumentError].
PercobaanLatihan nilaiPercobaanLatihan({
  required String idPercobaanLokal,
  required String idBab,
  required List<String?> jawaban,
  required List<String> kunci,
  required DateTime waktuKerjaAsli,
}) {
  if (!isUuidV4(idPercobaanLokal)) {
    throw ArgumentError.value(
      idPercobaanLokal,
      'idPercobaanLokal',
      'harus UUID v4',
    );
  }
  if (!waktuKerjaAsli.isUtc) {
    throw ArgumentError.value(waktuKerjaAsli, 'waktuKerjaAsli', 'harus UTC');
  }
  if (jawaban.length != kunci.length) {
    throw ArgumentError.value(
      jawaban.length,
      'jawaban',
      'harus berjumlah ${kunci.length}',
    );
  }
  var benar = 0;
  for (var i = 0; i < kunci.length; i++) {
    if (jawaban[i] == kunci[i]) benar++;
  }
  return PercobaanLatihan._(
    idPercobaanLokal: idPercobaanLokal,
    idBab: idBab,
    jumlahBenar: benar,
    jumlahSoal: kunci.length,
    skor: skorPercobaan(jumlahBenar: benar, jumlahSoal: kunci.length),
    waktuKerjaAsli: waktuKerjaAsli,
  );
}

/// Satu bab di level aktif, dari Paket Offline.
final class BabLevelAktif {
  const BabLevelAktif({
    required this.idBab,
    required this.nomorUrutBab,
    required this.ambangLulusBab,
  });

  final String idBab;
  final int nomorUrutBab;
  final double ambangLulusBab;
}

/// Keadaan bab di peta bab Layar 1 (PRD §9).
enum KeadaanBab {
  tuntas,

  /// Bab Remedial: penanda remedial dari asesmen ulang belum hilang.
  wajibUlang,
  siapDikerjakan,
}

KeadaanBab keadaanBab(StatusBab status) => status.isTuntas
    ? KeadaanBab.tuntas
    : status.wajibUlangRemedial
    ? KeadaanBab.wajibUlang
    : KeadaanBab.siapDikerjakan;

/// Satu kotak di peta bab.
final class BabPeta {
  const BabPeta({
    required this.idBab,
    required this.nomorUrutBab,
    required this.keadaan,
    required this.skorBab,
    required this.disarankan,
  });

  final String idBab;
  final int nomorUrutBab;
  final KeadaanBab keadaan;

  /// Skor terbaik perkiraan; `null` bila belum pernah dilatih.
  final double? skorBab;

  /// Bab belum tuntas dengan nomor terendah (PRD §5.3).
  final bool disarankan;
}

/// Peta bab dan Progres Level perkiraan untuk Layar 1.
final class PetaBab {
  const PetaBab({
    required this.bab,
    required this.jumlahBabTuntas,
    required this.progres,
    required this.babLagiMenujuSiapAsesmenUlang,
  });

  /// Urut menurut nomor bab.
  final List<BabPeta> bab;
  final int jumlahBabTuntas;
  int get jumlahBab => bab.length;

  /// Progres Level perkiraan, sama dengan [progresPerkiraan].
  final double progres;

  /// Banyak bab yang masih harus tuntas agar Progres Level ≥ 85,00; 0 bila
  /// sudah tercapai.
  final int babLagiMenujuSiapAsesmenUlang;

  BabPeta? get babDisarankan => bab.where((b) => b.disarankan).firstOrNull;
}

/// Menyusun peta bab Layar 1 dari status bab server dan Antrean Tertunda
/// (PRD §5.3, §5.4, §9; ADR-0003). Semua bab terbuka tanpa urutan wajib;
/// bab belum tuntas dengan nomor terendah disarankan.
PetaBab petaBab({
  required List<BabLevelAktif> babLevelAktif,
  required Map<String, StatusBab> statusBabServer,
  required Iterable<PercobaanTertunda> antreanTertunda,
}) {
  if (babLevelAktif.isEmpty) {
    throw ArgumentError.value(babLevelAktif, 'babLevelAktif', 'kosong');
  }
  final urut = [...babLevelAktif]
    ..sort((a, b) => a.nomorUrutBab.compareTo(b.nomorUrutBab));
  final status = statusBabPerkiraan(
    ambangLulusBabLevelAktif: {for (final b in urut) b.idBab: b.ambangLulusBab},
    statusBabServer: statusBabServer,
    antreanTertunda: antreanTertunda,
  );
  final disarankan = urut
      .where((b) => !status[b.idBab]!.isTuntas)
      .firstOrNull
      ?.idBab;
  final tuntas = status.values.where((s) => s.isTuntas).length;
  var lagi = 0;
  while (progresLevel(jumlahBabTuntas: tuntas + lagi, jumlahBab: urut.length) <
      ambangSiapAsesmenUlang) {
    lagi++;
  }
  return PetaBab(
    bab: [
      for (final b in urut)
        BabPeta(
          idBab: b.idBab,
          nomorUrutBab: b.nomorUrutBab,
          keadaan: keadaanBab(status[b.idBab]!),
          skorBab: status[b.idBab]!.skorBab,
          disarankan: b.idBab == disarankan,
        ),
    ],
    jumlahBabTuntas: tuntas,
    progres: progresLevel(jumlahBabTuntas: tuntas, jumlahBab: urut.length),
    babLagiMenujuSiapAsesmenUlang: lagi,
  );
}

/// Bintang yang ditampilkan setelah satu percobaan: 3 bila tuntas (skor ≥
/// ambang lulus bab), 2 bila skor ≥ 50, selain itu 1 sebagai tanda usaha.
/// Hanya tampilan untuk anak; tidak mengubah skor maupun status bab.
int jumlahBintang({required double skor, required double ambangLulusBab}) {
  if (percobaanTuntas(skor: skor, ambangLulusBab: ambangLulusBab)) return 3;
  return skor >= 50 ? 2 : 1;
}
