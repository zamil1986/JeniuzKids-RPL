import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('agregatRombel (PRD §9 Layar 5)', () {
    FaktaSiswaSekolah aktif(Level? level, [StatusPersetujuan? persetujuan]) =>
        FaktaSiswaSekolah(
          keanggotaan: StatusKeanggotaan.aktif,
          levelAktif: level,
          persetujuan: persetujuan,
        );

    test('hanya siswa aktif yang dihitung; persetujuan dari siswa aktif', () {
      final hasil = agregatRombel([
        aktif(null),
        aktif(Level.level1, StatusPersetujuan.disetujui),
        aktif(Level.level1, StatusPersetujuan.dicabut),
        aktif(Level.level3, StatusPersetujuan.disetujui),
        const FaktaSiswaSekolah(
          keanggotaan: StatusKeanggotaan.lulus,
          levelAktif: Level.level2,
          persetujuan: StatusPersetujuan.disetujui,
        ),
      ], kuotaMaksimal: 28);

      expect(hasil.jumlahAktif, 4);
      expect(hasil.kuotaDipatuhi, isTrue);
      expect(hasil.jumlahDisetujui, 2);
      expect(hasil.persentasePersetujuan, 50.0);
      expect(hasil.belumAsesmenAwal, 1);
      expect(hasil.jumlahPerLevel, {
        Level.level1: 2,
        Level.level2: 0,
        Level.level3: 1,
      });
    });

    test('persentase dibulatkan dua desimal: 1 dari 3 → 33,33', () {
      final hasil = agregatRombel([
        aktif(Level.level1, StatusPersetujuan.disetujui),
        aktif(Level.level1),
        aktif(Level.level1, StatusPersetujuan.menunggu),
      ], kuotaMaksimal: 28);
      expect(hasil.persentasePersetujuan, 33.33);
    });

    test('rombel tanpa siswa aktif: persentase 0, kuota dipatuhi', () {
      final hasil = agregatRombel(const [], kuotaMaksimal: 28);
      expect(hasil.jumlahAktif, 0);
      expect(hasil.persentasePersetujuan, 0.0);
      expect(hasil.kuotaDipatuhi, isTrue);
    });

    test('siswa aktif melebihi kuota → kuota tidak dipatuhi', () {
      final hasil = agregatRombel([
        aktif(Level.level1),
        aktif(Level.level1),
      ], kuotaMaksimal: 1);
      expect(hasil.kuotaDipatuhi, isFalse);
    });
  });
}
