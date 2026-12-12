/// Observasi Lisan: tiga indikator membaca lisan yang dinilai guru pada
/// asesmen awal dan asesmen ulang Level 1 (PRD §5.2, §5.6, §8.2).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';

/// Indikator Observasi Lisan; `kode` adalah kunci JSON `skor_observasi_lisan`.
enum IndikatorObservasiLisan {
  ketepatanBunyi('ketepatan_bunyi_huruf_suku_kata'),
  kelancaranDekode('kelancaran_dekode_kata'),
  pemahamanMakna('pemahaman_makna_lisan');

  const IndikatorObservasiLisan(this.kode);
  final String kode;
}

/// Skor tertinggi satu indikator, dan jarak antarpilihan di formulir guru.
/// Server menerima skor berapa pun di antara 0 dan [skorObservasiMaks].
const double skorObservasiMaks = 100;
const langkahSkorObservasi = 5;

/// Skor ketiga indikator dari [skor] (kode indikator → skor), berurutan
/// menurut [IndikatorObservasiLisan]. Indikator yang kurang atau tidak
/// dikenal → `ERR_OBSERVASI_WAJIB`; skor di luar 0–100 →
/// `ERR_MASUKAN_TIDAK_SAH`.
HasilDomain<List<double>> skorObservasiLisan(Map<String, double> skor) {
  const indikator = IndikatorObservasiLisan.values;
  if (skor.length != indikator.length ||
      indikator.any((i) => !skor.containsKey(i.kode))) {
    return const Gagal(KodeGalat.observasiWajib);
  }
  final daftar = [for (final i in indikator) skor[i.kode]!];
  return daftar.every((s) => s >= 0 && s <= skorObservasiMaks)
      ? Berhasil(daftar)
      : const Gagal(KodeGalat.masukanTidakSah);
}
