import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

/// Tiga indikator Observasi Lisan (PRD §5.2, §8.2) dan syarat siswa aktif.
void main() {
  const lengkap = {
    'pemahaman_makna_lisan': 65.0,
    'ketepatan_bunyi_huruf_suku_kata': 70.0,
    'kelancaran_dekode_kata': 60.0,
  };

  test('ketiga indikator menjadi daftar skor berurutan', () {
    final hasil = skorObservasiLisan(lengkap);
    expect((hasil as Berhasil<List<double>>).isi, [70, 60, 65]);
  });

  test('indikator kurang atau tidak dikenal → ERR_OBSERVASI_WAJIB', () {
    const ditolak = Gagal(KodeGalat.observasiWajib);
    expect(skorObservasiLisan({}), ditolak);
    expect(
      skorObservasiLisan({...lengkap}..remove('pemahaman_makna_lisan')),
      ditolak,
    );
    expect(skorObservasiLisan({...lengkap, 'lain': 50}), ditolak);
  });

  test('skor di luar 0–100 → ERR_MASUKAN_TIDAK_SAH', () {
    for (final skor in [-1.0, 100.5, double.nan]) {
      expect(
        skorObservasiLisan({...lengkap, 'kelancaran_dekode_kata': skor}),
        const Gagal(KodeGalat.masukanTidakSah),
      );
    }
    for (final skor in [0.0, 100.0]) {
      expect(
        skorObservasiLisan({...lengkap, 'kelancaran_dekode_kata': skor}),
        isA<Berhasil<List<double>>>(),
      );
    }
  });

  test('hanya siswa AKTIF yang boleh diases', () {
    expect(
      periksaSiswaAktif(StatusKeanggotaan.aktif),
      const Berhasil<void>(null),
    );
    for (final status in [StatusKeanggotaan.lulus, StatusKeanggotaan.pindah]) {
      expect(
        periksaSiswaAktif(status),
        const Gagal(KodeGalat.prerequisiteNotMet),
      );
    }
  });
}
