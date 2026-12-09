/// Skor percobaan, Skor Bab, Bab Tuntas, dan penanda remedial
/// (PRD §5.3, §5.4, §5.7; ADR-0002, ADR-0003).
library;

import 'pembulatan.dart';
import 'tipe_dasar.dart';

/// Skor satu percobaan latihan: persentase jawaban benar, dibulatkan
/// 2 desimal half-up (PRD §5.3).
double skorPercobaan({required int jumlahBenar, required int jumlahSoal}) {
  if (jumlahSoal <= 0) {
    throw ArgumentError.value(jumlahSoal, 'jumlahSoal', 'harus > 0');
  }
  if (jumlahBenar < 0 || jumlahBenar > jumlahSoal) {
    throw ArgumentError.value(
      jumlahBenar,
      'jumlahBenar',
      'harus di antara 0 dan $jumlahSoal',
    );
  }
  return bulatkanDuaDesimal(jumlahBenar / jumlahSoal * 100);
}

/// Status satu bab untuk satu siswa, mencerminkan baris `status_bab_siswa`
/// (PRD §7, ADR-0002). Kolom `diperbarui_pada` diisi lapisan penyimpanan.
///
/// Invarian `chk_remedial`: [wajibUlangRemedial] dan [isTuntas] tidak pernah
/// benar bersamaan. Invarian `chk_remedial_waktu`: [waktuRemedialDitetapkan]
/// terisi tepat ketika [wajibUlangRemedial] benar.
final class StatusBab {
  StatusBab({
    required this.skorBab,
    required this.skorAsesmenTerakhir,
    required this.isTuntas,
    required this.sumberTuntas,
    required this.waktuRemedialDitetapkan,
  }) {
    _periksaRentang(skorBab, 'skorBab');
    _periksaRentang(skorAsesmenTerakhir, 'skorAsesmenTerakhir');
    if (wajibUlangRemedial && isTuntas) {
      throw ArgumentError('bab remedial tidak boleh tuntas (chk_remedial)');
    }
    if (isTuntas != (sumberTuntas != null)) {
      throw ArgumentError('sumberTuntas terisi tepat ketika bab tuntas');
    }
  }

  /// Bab yang belum pernah dilatih maupun diases.
  static final awal = StatusBab(
    skorBab: null,
    skorAsesmenTerakhir: null,
    isTuntas: false,
    sumberTuntas: null,
    waktuRemedialDitetapkan: null,
  );

  /// Skor tertinggi dari semua percobaan latihan; `null` bila belum dilatih.
  final double? skorBab;

  /// Skor bab ini di asesmen ulang terakhir; `null` bila belum pernah diases.
  final double? skorAsesmenTerakhir;

  final bool isTuntas;
  final SumberTuntas? sumberTuntas;

  /// Waktu penanda remedial dipasang; `null` bila bab tidak sedang remedial.
  final DateTime? waktuRemedialDitetapkan;

  bool get wajibUlangRemedial => waktuRemedialDitetapkan != null;

  @override
  bool operator ==(Object other) =>
      other is StatusBab &&
      other.skorBab == skorBab &&
      other.skorAsesmenTerakhir == skorAsesmenTerakhir &&
      other.isTuntas == isTuntas &&
      other.sumberTuntas == sumberTuntas &&
      other.waktuRemedialDitetapkan == waktuRemedialDitetapkan;

  @override
  int get hashCode => Object.hash(
    skorBab,
    skorAsesmenTerakhir,
    isTuntas,
    sumberTuntas,
    waktuRemedialDitetapkan,
  );

  @override
  String toString() =>
      'StatusBab(skorBab: $skorBab, skorAsesmenTerakhir: $skorAsesmenTerakhir, '
      'isTuntas: $isTuntas, sumberTuntas: ${sumberTuntas?.kode}, '
      'waktuRemedialDitetapkan: $waktuRemedialDitetapkan)';
}

/// Menerapkan satu percobaan latihan ke status bab (PRD §5.4, §5.7).
///
/// - Skor Bab naik bila [skor] lebih tinggi (high-water mark), apa pun
///   waktu percobaannya. Data yang terlambat sinkron hanya bisa menaikkan
///   progres (ADR-0003).
/// - Penanda remedial hanya hilang bila percobaan **ini** tuntas
///   (skornya ≥ [ambangLulusBab]) dan [waktuKerjaAsli]-nya **sesudah**
///   penanda dipasang. Skor Bab lama yang tinggi tidak menghapusnya.
/// - Ketuntasan lalu dihitung ulang dengan [sumberKetuntasan].
///
/// [skor] dan [ambangLulusBab] harus di antara 0 dan 100.
StatusBab terapkanPercobaanLatihan(
  StatusBab lama, {
  required double skor,
  required DateTime waktuKerjaAsli,
  required double ambangLulusBab,
}) {
  _periksaRentang(skor, 'skor');
  _periksaRentang(ambangLulusBab, 'ambangLulusBab');
  final skorBaru = bulatkanDuaDesimal(skor);
  final skorLama = lama.skorBab;
  final skorBab = skorLama == null || skorBaru > skorLama ? skorBaru : skorLama;

  final penanda = lama.waktuRemedialDitetapkan;
  final hapusRemedial =
      penanda != null &&
      _capai(skorBaru, ambangLulusBab) &&
      waktuKerjaAsli.isAfter(penanda);
  final waktuRemedial = hapusRemedial ? null : penanda;

  final sumber = sumberKetuntasan(
    skorBab: skorBab,
    skorAsesmenTerakhir: lama.skorAsesmenTerakhir,
    wajibUlangRemedial: waktuRemedial != null,
    ambangLulusBab: ambangLulusBab,
  );
  return StatusBab(
    skorBab: skorBab,
    skorAsesmenTerakhir: lama.skorAsesmenTerakhir,
    isTuntas: sumber != null,
    sumberTuntas: sumber,
    waktuRemedialDitetapkan: waktuRemedial,
  );
}

/// Apakah satu percobaan latihan tuntas: skornya ≥ ambang lulus bab
/// setelah dibulatkan 2 desimal (`riwayat_latihan.is_tuntas`, PRD §5.4).
bool percobaanTuntas({required double skor, required double ambangLulusBab}) =>
    _capai(skor, ambangLulusBab);

/// Skor asesmen ulang per bab yang membuat bab tuntas (PRD §5.4, §5.7).
const double ambangTuntasAsesmen = 80;

/// Menentukan apakah bab tuntas dan dari mana ketuntasannya (PRD §5.4);
/// `null` berarti belum tuntas.
///
/// Bab tuntas bila tidak sedang remedial **dan** Skor Bab ≥ [ambangLulusBab]
/// atau skor asesmen ulang terakhir ≥ 80. Bila keduanya terpenuhi, sumbernya
/// [SumberTuntas.asesmen] (PRD §5.7: skor asesmen ≥ 80 → tuntas, sumber
/// asesmen). Bab yang remedial selalu punya skor asesmen < 80, jadi
/// ketuntasan yang menghapus remedial bersumber [SumberTuntas.latihan].
SumberTuntas? sumberKetuntasan({
  required double? skorBab,
  required double? skorAsesmenTerakhir,
  required bool wajibUlangRemedial,
  required double ambangLulusBab,
}) {
  if (wajibUlangRemedial) return null;
  if (_capai(skorAsesmenTerakhir, ambangTuntasAsesmen)) {
    return SumberTuntas.asesmen;
  }
  if (_capai(skorBab, ambangLulusBab)) return SumberTuntas.latihan;
  return null;
}

bool _capai(double? skor, double ambang) =>
    skor != null && bulatkanDuaDesimal(skor) >= bulatkanDuaDesimal(ambang);

/// Cermin `CHECK (... BETWEEN 0 AND 100)` di PRD §7 (ADR-0008).
void _periksaRentang(double? nilai, String nama) {
  if (nilai != null && (nilai < 0 || nilai > 100)) {
    throw ArgumentError.value(nilai, nama, 'harus di antara 0 dan 100');
  }
}
