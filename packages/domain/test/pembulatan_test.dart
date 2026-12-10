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
}
