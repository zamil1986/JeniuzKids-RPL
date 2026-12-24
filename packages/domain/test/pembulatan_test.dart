import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('bulatkanDuaDesimal (half-up, PRD §5)', () {
    const contoh = <(double, double)>[
      (79.995, 80.00), // AT-16: tetap lulus ambang 80
      (79.994, 79.99),
      (72.5, 72.50), // AT-8: nilai total remedial
      (76.8333, 76.83),
      // Nilai ",5" yang di double tersimpan sedikit di bawahnya.
      (1.005, 1.01),
      (0.145, 0.15),
    ];

    for (final (masukan, harapan) in contoh) {
      test('$masukan → $harapan', () {
        expect(bulatkanDuaDesimal(masukan), harapan);
      });
    }
  });

  group('tulisSkor: koma desimal, paling banyak 2 desimal, tanpa nol '
      'berlebih', () {
    for (final (masukan, harapan) in [
      (80.0, '80'),
      (0.0, '0'),
      (42.5, '42,5'),
      (56.666, '56,67'),
      (79.995, '80'),
      (12.10, '12,1'),
      (100.0, '100'),
    ]) {
      test('$masukan → $harapan', () {
        expect(tulisSkor(masukan), harapan);
      });
    }
  });
}
