import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('percobaanTuntas (PRD §5.4)', () {
    test('skor ≥ ambang (setelah pembulatan) → tuntas', () {
      expect(percobaanTuntas(skor: 80, ambangLulusBab: 80), isTrue);
      expect(percobaanTuntas(skor: 79.995, ambangLulusBab: 80), isTrue);
      expect(percobaanTuntas(skor: 79.99, ambangLulusBab: 80), isFalse);
    });
  });

  group('skorPercobaan (PRD §5.3)', () {
    const contoh = <(int, int, double)>[
      (8, 10, 80.00),
      (10, 10, 100.00),
      (0, 10, 0.00),
      (2, 3, 66.67), // dibulatkan half-up
    ];

    for (final (benar, soal, harapan) in contoh) {
      test('$benar/$soal → $harapan', () {
        expect(skorPercobaan(jumlahBenar: benar, jumlahSoal: soal), harapan);
      });
    }

    test('jumlah soal nol atau benar melebihi soal ditolak', () {
      expect(
        () => skorPercobaan(jumlahBenar: 0, jumlahSoal: 0),
        throwsArgumentError,
      );
      expect(
        () => skorPercobaan(jumlahBenar: 11, jumlahSoal: 10),
        throwsArgumentError,
      );
    });
  });

  group('terapkanPercobaanLatihan: Skor Bab high-water mark (AT-5)', () {
    final senin = DateTime.utc(2026, 12, 7, 8);

    StatusBab terapkanBerurutan(List<double> skor) {
      var status = StatusBab.awal;
      for (final s in skor) {
        status = terapkanPercobaanLatihan(
          status,
          skor: s,
          waktuKerjaAsli: senin,
          ambangLulusBab: 80,
        );
      }
      return status;
    }

    test('80 lalu 90 → 90', () {
      expect(terapkanBerurutan([80, 90]).skorBab, 90);
    });

    test('90 lalu 80 → 90', () {
      expect(terapkanBerurutan([90, 80]).skorBab, 90);
    });
  });

  group('sumberKetuntasan: Bab Tuntas (PRD §5.4)', () {
    // (skorBab, skorAsesmenTerakhir, remedial, harapan)
    const contoh = <(double?, double?, bool, SumberTuntas?)>[
      (null, 85, false, SumberTuntas.asesmen), // AT-11: belum pernah dilatih
      (80, null, false, SumberTuntas.latihan),
      (79.99, null, false, null),
      (79.99, 79.99, false, null),
      (null, 80, false, SumberTuntas.asesmen),
      (90, 85, false, SumberTuntas.asesmen), // §5.7: asesmen ≥ 80 → ASESMEN
      (60, 90, false, SumberTuntas.asesmen),
      (95, null, true, null), // remedial menahan ketuntasan
      (95, 95, true, null),
      (null, null, false, null),
    ];

    for (final (skorBab, skorAsesmen, remedial, harapan) in contoh) {
      test('skor bab $skorBab, asesmen $skorAsesmen, remedial $remedial '
          '→ ${harapan?.kode ?? 'belum tuntas'}', () {
        expect(
          sumberKetuntasan(
            skorBab: skorBab,
            skorAsesmenTerakhir: skorAsesmen,
            wajibUlangRemedial: remedial,
            ambangLulusBab: 80,
          ),
          harapan,
        );
      });
    }

    test('ambang lulus bab mengikuti materi_bab, bukan selalu 80', () {
      expect(
        sumberKetuntasan(
          skorBab: 80,
          skorAsesmenTerakhir: null,
          wajibUlangRemedial: false,
          ambangLulusBab: 90,
        ),
        isNull,
      );
    });

    test('ambang dibandingkan setelah dibulatkan (79,995 → 80,00)', () {
      expect(
        sumberKetuntasan(
          skorBab: 79.995,
          skorAsesmenTerakhir: null,
          wajibUlangRemedial: false,
          ambangLulusBab: 80,
        ),
        SumberTuntas.latihan,
      );
    });
  });

  group('terapkanPercobaanLatihan: ketuntasan dan remedial', () {
    final senin = DateTime.utc(2026, 12, 7, 8);
    final selasa = DateTime.utc(2026, 12, 8, 8);
    final rabu = DateTime.utc(2026, 12, 9, 8);

    const ambangLulusBab = 80.0;

    StatusBab terapkan(StatusBab lama, double skor, DateTime waktu) =>
        terapkanPercobaanLatihan(
          lama,
          skor: skor,
          waktuKerjaAsli: waktu,
          ambangLulusBab: ambangLulusBab,
        );

    test('percobaan pertama 85 → tuntas (sumber LATIHAN)', () {
      final baru = terapkan(StatusBab.awal, 85, senin);
      expect(baru.isTuntas, isTrue);
      expect(baru.sumberTuntas, SumberTuntas.latihan);
    });

    test('percobaan 70 → belum tuntas', () {
      expect(terapkan(StatusBab.awal, 70, senin).isTuntas, isFalse);
    });

    test('tuntas dari asesmen tetap tuntas (sumber ASESMEN) apa pun skor '
        'latihannya', () {
      final dariAsesmen = StatusBab(
        skorBab: null,
        skorAsesmenTerakhir: 85,
        isTuntas: true,
        sumberTuntas: SumberTuntas.asesmen,
        waktuRemedialDitetapkan: null,
      );
      for (final skor in <double>[60, 90]) {
        final baru = terapkan(dariAsesmen, skor, senin);
        expect(baru.isTuntas, isTrue);
        expect(baru.sumberTuntas, SumberTuntas.asesmen);
      }
    });

    group('AT-12: remedial dipasang Selasa (D28, ADR-0003)', () {
      final remedialSelasa = StatusBab(
        skorBab: 60,
        skorAsesmenTerakhir: 55,
        isTuntas: false,
        sumberTuntas: null,
        waktuRemedialDitetapkan: selasa,
      );

      test('percobaan skor 90 dari Senin → Skor Bab naik, remedial tetap', () {
        final baru = terapkan(remedialSelasa, 90, senin);
        expect(baru.skorBab, 90);
        expect(baru.wajibUlangRemedial, isTrue);
        expect(baru.waktuRemedialDitetapkan, selasa);
        expect(baru.isTuntas, isFalse);
      });

      test('percobaan skor 90 dari Rabu → remedial hilang, tuntas LATIHAN', () {
        final baru = terapkan(remedialSelasa, 90, rabu);
        expect(baru.wajibUlangRemedial, isFalse);
        expect(baru.waktuRemedialDitetapkan, isNull);
        expect(baru.isTuntas, isTrue);
        expect(baru.sumberTuntas, SumberTuntas.latihan);
      });

      test('percobaan Rabu yang belum tuntas → remedial tetap', () {
        expect(terapkan(remedialSelasa, 70, rabu).wajibUlangRemedial, isTrue);
      });

      test('percobaan Rabu skor 70 tidak tuntas walau Skor Bab lama 90', () {
        // Skor Bab 90 berasal dari latihan Senin; yang menghapus remedial
        // harus percobaan tuntas sesudah penanda, bukan Skor Bab.
        final skorBabTinggi = terapkan(remedialSelasa, 90, senin);
        expect(terapkan(skorBabTinggi, 70, rabu).wajibUlangRemedial, isTrue);
      });

      test('percobaan tepat pada waktu penanda → remedial tetap', () {
        expect(terapkan(remedialSelasa, 90, selasa).wajibUlangRemedial, isTrue);
      });
    });

    test('invarian: remedial dan tuntas tidak pernah benar bersamaan', () {
      final waktu = [senin, selasa, rabu];
      final skor = <double>[0, 55, 79.99, 80, 90, 100];
      final awal = [
        StatusBab.awal,
        StatusBab(
          skorBab: 95,
          skorAsesmenTerakhir: 40,
          isTuntas: false,
          sumberTuntas: null,
          waktuRemedialDitetapkan: selasa,
        ),
        StatusBab(
          skorBab: null,
          skorAsesmenTerakhir: 85,
          isTuntas: true,
          sumberTuntas: SumberTuntas.asesmen,
          waktuRemedialDitetapkan: null,
        ),
      ];
      for (final mula in awal) {
        for (final s1 in skor) {
          for (final w1 in waktu) {
            for (final s2 in skor) {
              for (final w2 in waktu) {
                final akhir = terapkan(terapkan(mula, s1, w1), s2, w2);
                expect(
                  akhir.wajibUlangRemedial && akhir.isTuntas,
                  isFalse,
                  reason: '$mula → $s1@$w1 → $s2@$w2',
                );
                expect(
                  akhir.isTuntas,
                  !akhir.wajibUlangRemedial &&
                      (akhir.skorBab! >= ambangLulusBab ||
                          (akhir.skorAsesmenTerakhir ?? 0) >=
                              ambangTuntasAsesmen),
                  reason: 'ketuntasan harus mengikuti §5.4: $akhir',
                );
              }
            }
          }
        }
      }
    });
  });
  group('rentang 0–100 (CHECK PRD §7, ADR-0008)', () {
    final senin = DateTime.utc(2026, 12, 7, 8);

    for (final skor in [-0.01, 100.01]) {
      test('skor percobaan $skor ditolak', () {
        expect(
          () => terapkanPercobaanLatihan(
            StatusBab.awal,
            skor: skor,
            waktuKerjaAsli: senin,
            ambangLulusBab: 80,
          ),
          throwsArgumentError,
        );
      });
    }

    test('ambang lulus bab di luar 0–100 ditolak', () {
      expect(
        () => terapkanPercobaanLatihan(
          StatusBab.awal,
          skor: 90,
          waktuKerjaAsli: senin,
          ambangLulusBab: 101,
        ),
        throwsArgumentError,
      );
    });

    test(
      'StatusBab dengan skor bab atau skor asesmen di luar 0–100 ditolak',
      () {
        expect(
          () => StatusBab(
            skorBab: 120,
            skorAsesmenTerakhir: null,
            isTuntas: false,
            sumberTuntas: null,
            waktuRemedialDitetapkan: null,
          ),
          throwsArgumentError,
        );
        expect(
          () => StatusBab(
            skorBab: null,
            skorAsesmenTerakhir: -1,
            isTuntas: false,
            sumberTuntas: null,
            waktuRemedialDitetapkan: null,
          ),
          throwsArgumentError,
        );
      },
    );
  });
}
