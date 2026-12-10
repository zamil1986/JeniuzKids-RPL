/// Asesmen awal: skor awal, rekomendasi level, dan pengesahan level oleh guru
/// (PRD §5.2, REQ-F02).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'pembulatan.dart';
import 'tipe_dasar.dart';
import 'validasi.dart';

/// Jumlah indikator Observasi Lisan.
const jumlahIndikatorObservasiLisan = 3;

/// `skor_awal = 0,4 × rata-rata 3 indikator Observasi Lisan + 0,6 × skor
/// diagnostik`, dibulatkan 2 desimal half-up. Semua skor harus 0–100.
/// Observasi Lisan yang tidak berisi tepat 3 indikator →
/// `ERR_OBSERVASI_WAJIB` (422).
HasilDomain<double> hitungSkorAwal({
  required List<double> observasiLisan,
  required double skorDiagnostik,
}) {
  if (observasiLisan.length != jumlahIndikatorObservasiLisan) {
    return const Gagal(KodeGalat.observasiWajib);
  }
  for (final skor in [...observasiLisan, skorDiagnostik]) {
    if (skor < 0 || skor > 100) {
      throw ArgumentError.value(skor, 'skor', 'harus di antara 0 dan 100');
    }
  }
  final rataObservasi =
      observasiLisan.reduce((a, b) => a + b) / observasiLisan.length;
  return Berhasil(
    bulatkanDuaDesimal(0.4 * rataObservasi + 0.6 * skorDiagnostik),
  );
}

/// Skor awal minimal untuk rekomendasi Level 2 dan Level 3.
const double ambangRekomendasiLevel2 = 55;
const double ambangRekomendasiLevel3 = 80;

/// Rekomendasi level dari [skorAwal]: < 55 → Level 1; 55–79,99 → Level 2;
/// ≥ 80 → Level 3. Ambang dibandingkan setelah [skorAwal] dibulatkan 2
/// desimal half-up, jadi 79,995 → 80,00 → Level 3.
Level rekomendasiLevel(double skorAwal) {
  if (skorAwal < 0 || skorAwal > 100) {
    throw ArgumentError.value(
      skorAwal,
      'skorAwal',
      'harus di antara 0 dan 100',
    );
  }
  final skor = bulatkanDuaDesimal(skorAwal);
  if (skor >= ambangRekomendasiLevel3) return Level.level3;
  if (skor >= ambangRekomendasiLevel2) return Level.level2;
  return Level.level1;
}

/// Pengesahan level asesmen awal oleh guru kelas. Guru boleh memilih level
/// selain [levelRekomendasi] asalkan mengisi [catatanPedagogis]; catatan yang
/// hanya berisi spasi dihitung kosong (422 `ERR_CATATAN_PEDAGOGIS_WAJIB`).
/// Catatan yang diisi, baik wajib maupun tidak, juga melewati
/// [periksaIstilahKlinis] (422 `ERR_CLINICAL_TERM_FORBIDDEN`).
HasilDomain<void> periksaPengesahanAsesmenAwal({
  required Level levelRekomendasi,
  required Level levelDipilih,
  String? catatanPedagogis,
}) {
  final catatan = catatanPedagogis?.trim() ?? '';
  if (catatan.isEmpty) {
    return levelDipilih == levelRekomendasi
        ? const Berhasil(null)
        : const Gagal(KodeGalat.catatanPedagogisWajib);
  }
  return periksaIstilahKlinis(catatan);
}
