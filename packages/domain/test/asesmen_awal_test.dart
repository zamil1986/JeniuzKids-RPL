import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('hitungSkorAwal (PRD §5.2)', () {
    test('observasi 70/60/65 dan diagnostik 50 → 56,00', () {
      expect(
        hitungSkorAwal(observasiLisan: [70, 60, 65], skorDiagnostik: 50),
        const Berhasil(56.0),
      );
    });

    test('Observasi Lisan kurang dari 3 indikator → ERR_OBSERVASI_WAJIB', () {
      for (final observasi in <List<double>>[
        [],
        [70],
        [70, 60],
        [70, 60, 65, 80],
      ]) {
        expect(
          hitungSkorAwal(observasiLisan: observasi, skorDiagnostik: 50),
          const Gagal(KodeGalat.observasiWajib),
          reason: '$observasi',
        );
      }
    });
  });

  group('rekomendasiLevel (PRD §5.2)', () {
    test('contoh PRD: skor awal 56,00 → Level 2', () {
      expect(rekomendasiLevel(56), Level.level2);
    });

    test('batas: 54,99 → Level 1; 55,00 → Level 2', () {
      expect(rekomendasiLevel(54.99), Level.level1);
      expect(rekomendasiLevel(55), Level.level2);
    });

    test('batas: 79,99 → Level 2; 79,995 dibulatkan 80,00 → Level 3', () {
      expect(rekomendasiLevel(79.99), Level.level2);
      expect(rekomendasiLevel(79.995), Level.level3);
      expect(rekomendasiLevel(80), Level.level3);
    });
  });

  group('periksaPengesahanAsesmenAwal (PRD §5.2, AT-2)', () {
    test('level sama dengan rekomendasi, tanpa catatan → sah', () {
      expect(
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: Level.level2,
          levelDipilih: Level.level2,
        ),
        const Berhasil<void>(null),
      );
    });

    test('memilih Level 1 (rekomendasi Level 2) tanpa catatan → 422', () {
      final hasil = periksaPengesahanAsesmenAwal(
        levelRekomendasi: Level.level2,
        levelDipilih: Level.level1,
      );
      expect(hasil, const Gagal(KodeGalat.catatanPedagogisWajib));
      expect(KodeGalat.catatanPedagogisWajib.kategori.angka, 422);
    });

    test('catatan berisi spasi saja dihitung kosong → 422', () {
      expect(
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: Level.level2,
          levelDipilih: Level.level1,
          catatanPedagogis: '   ',
        ),
        const Gagal(KodeGalat.catatanPedagogisWajib),
      );
    });

    test('memilih Level 1 dengan catatan → sah', () {
      expect(
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: Level.level2,
          levelDipilih: Level.level1,
          catatanPedagogis: 'Belum lancar mengeja suku kata tertutup.',
        ),
        const Berhasil<void>(null),
      );
    });

    test('catatan berisi istilah klinis → ERR_CLINICAL_TERM_FORBIDDEN', () {
      expect(
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: Level.level2,
          levelDipilih: Level.level1,
          catatanPedagogis: 'Kemungkinan Disleksia.',
        ),
        const Gagal(KodeGalat.clinicalTermForbidden),
      );
      expect(
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: Level.level2,
          levelDipilih: Level.level2,
          catatanPedagogis: 'gejala autisme',
        ),
        const Gagal(KodeGalat.clinicalTermForbidden),
      );
    });
  });
}
