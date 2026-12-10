import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/galat.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  group('galatDari', () {
    for (final kode in KodeGalat.values) {
      test('${kode.kode} membawa kode, kategori, dan pesan', () {
        final galat = galatDari(kode);

        expect(galat.kode, kode.kode);
        expect(galat.kategori, kode.kategori.angka);
        expect(galat.pesan, isNotEmpty);
      });
    }

    test('pesan khusus menggantikan pesan bawaan', () {
      final galat = galatDari(
        KodeGalat.prerequisiteNotMet,
        pesan: 'Siswa belum siap asesmen ulang.',
      );

      expect(galat.pesan, 'Siswa belum siap asesmen ulang.');
      expect(galat.kategori, 422);
    });

    test('kategori mengikuti PRD §8', () {
      expect(galatDari(KodeGalat.unauthorizedRole).kategori, 403);
      expect(galatDari(KodeGalat.clinicalTermForbidden).kategori, 422);
      expect(galatDari(KodeGalat.terlaluBanyakPercobaan).kategori, 429);
    });
  });

  group('galatTerlaluBanyakPercobaan: pesan mengikuti pembatas', () {
    for (final (pembatas, pesan) in [
      (
        PembatasPercobaan.loginServer,
        'Terlalu banyak percobaan masuk. Tunggu 15 menit, lalu coba lagi.',
      ),
      (
        PembatasPercobaan.tokenPerangkatKelas,
        'Terlalu banyak token yang salah. Tunggu 1 menit, lalu coba lagi.',
      ),
      (
        PembatasPercobaan.pinProfil,
        'Terlalu banyak PIN yang salah. Tunggu 30 detik, lalu coba lagi.',
      ),
    ]) {
      test(pesan, () {
        final galat = galatTerlaluBanyakPercobaan(pembatas);

        expect(galat.kode, 'ERR_TERLALU_BANYAK_PERCOBAAN');
        expect(galat.kategori, 429);
        expect(galat.pesan, pesan);
      });
    }
  });

  test('Gagal dari packages/domain menjadi GalatJeniuzKids', () {
    const HasilDomain<int> hasil = Gagal(KodeGalat.observasiWajib);

    expect(
      () => isiAtauLempar(hasil),
      throwsA(
        isA<GalatJeniuzKids>()
            .having((g) => g.kode, 'kode', 'ERR_OBSERVASI_WAJIB')
            .having((g) => g.kategori, 'kategori', 422),
      ),
    );
    expect(isiAtauLempar(const Berhasil(7)), 7);
  });

  test('GalatJeniuzKids selamat melewati serialisasi protokol', () {
    final galat = galatDari(KodeGalat.tidakBerhak);

    final pulang = Protocol().deserialize<GalatJeniuzKids>(
      galat.toJson(),
    );

    expect(
      (pulang.kode, pulang.kategori, pulang.pesan),
      (galat.kode, galat.kategori, galat.pesan),
    );
  });
}
