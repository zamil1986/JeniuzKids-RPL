import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final selasa = DateTime.utc(2026, 11, 3, 9);
  final tuntasLatihan = StatusBab(
    skorBab: 90,
    skorAsesmenTerakhir: null,
    isTuntas: true,
    sumberTuntas: SumberTuntas.latihan,
    waktuRemedialDitetapkan: null,
  );

  group('terapkanSkorAsesmenUlangGagal (PRD §5.7)', () {
    test('skor bab < 80 → remedial bertanggal pengesahan, tidak tuntas', () {
      final baru = terapkanSkorAsesmenUlangGagal(
        tuntasLatihan,
        skor: 55,
        waktuPengesahan: selasa,
        ambangLulusBab: 80,
      );

      expect(baru.wajibUlangRemedial, isTrue);
      expect(baru.waktuRemedialDitetapkan, selasa);
      expect(baru.isTuntas, isFalse);
      expect(baru.skorAsesmenTerakhir, 55);
      expect(baru.skorBab, 90);
    });

    test('skor bab ≥ 80 → tuntas dengan sumber ASESMEN', () {
      final baru = terapkanSkorAsesmenUlangGagal(
        StatusBab.awal,
        skor: 85,
        waktuPengesahan: selasa,
        ambangLulusBab: 80,
      );

      expect(baru.isTuntas, isTrue);
      expect(baru.sumberTuntas, SumberTuntas.asesmen);
      expect(baru.wajibUlangRemedial, isFalse);
    });

    test('79,995 dibulatkan 80,00 → tuntas', () {
      final baru = terapkanSkorAsesmenUlangGagal(
        StatusBab.awal,
        skor: 79.995,
        waktuPengesahan: selasa,
        ambangLulusBab: 80,
      );

      expect(baru.isTuntas, isTrue);
      expect(baru.skorAsesmenTerakhir, 80.0);
    });

    test('bab remedial lama yang kini ≥ 80 → penanda dilepas, tuntas', () {
      final remedial = StatusBab(
        skorBab: 70,
        skorAsesmenTerakhir: 60,
        isTuntas: false,
        sumberTuntas: null,
        waktuRemedialDitetapkan: selasa,
      );

      final baru = terapkanSkorAsesmenUlangGagal(
        remedial,
        skor: 90,
        waktuPengesahan: selasa.add(const Duration(days: 30)),
        ambangLulusBab: 80,
      );

      expect(baru.wajibUlangRemedial, isFalse);
      expect(baru.sumberTuntas, SumberTuntas.asesmen);
    });
  });

  group('perluPendampinganKhusus (PRD §5.7)', () {
    test('gagal beruntun 2 → tidak; 3 atau lebih → ya', () {
      expect(perluPendampinganKhusus(gagalBeruntun: 2), isFalse);
      expect(perluPendampinganKhusus(gagalBeruntun: 3), isTrue);
      expect(perluPendampinganKhusus(gagalBeruntun: 4), isTrue);
    });
  });
}
