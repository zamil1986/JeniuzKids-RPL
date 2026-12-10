import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final pengesahan = DateTime.utc(2026, 11, 3, 9);

  StatusBab tuntasLatihan(double skor) => StatusBab(
    skorBab: skor,
    skorAsesmenTerakhir: null,
    isTuntas: true,
    sumberTuntas: SumberTuntas.latihan,
    waktuRemedialDitetapkan: null,
  );

  Map<String, double> ambang80(Iterable<String> idBab) => {
    for (final id in idBab) id: 80,
  };

  HasilEvaluasiAsesmenUlang berhasil(
    HasilDomain<HasilEvaluasiAsesmenUlang> h,
  ) => switch (h) {
    Berhasil(:final isi) => isi,
    Gagal(:final kode) => fail('diharapkan berhasil, dapat ${kode.kode}'),
  };

  group('evaluasiAsesmenUlang (PRD §5.6, §5.7)', () {
    test(
      'AT-8 Level 2: 90 & 55 → 72,50, hanya Bab 2 remedial, progres turun',
      () {
        final hasil = berhasil(
          evaluasiAsesmenUlang(
            level: Level.level2,
            statusBelajar: StatusBelajar.siapAsesmenUlang,
            skorPerBab: {'bab1': 90, 'bab2': 55},
            ambangLulusBab: ambang80(['bab1', 'bab2']),
            statusBab: {'bab1': tuntasLatihan(90), 'bab2': tuntasLatihan(85)},
            gagalBeruntun: 0,
            waktuPengesahan: pengesahan,
          ),
        );

        expect(hasil.nilaiTotal, 72.5);
        expect(hasil.keputusan, KeputusanAsesmen.tetapPadaLevelRemedial);
        expect(hasil.levelAktif, Level.level2);
        expect(hasil.statusBelajar, StatusBelajar.remedialBab);
        expect(hasil.statusBab['bab2']!.wajibUlangRemedial, isTrue);
        expect(hasil.statusBab['bab2']!.waktuRemedialDitetapkan, pengesahan);
        expect(hasil.statusBab['bab1']!.wajibUlangRemedial, isFalse);
        expect(hasil.statusBab['bab1']!.isTuntas, isTrue);
        expect(hasil.statusBab['bab1']!.sumberTuntas, SumberTuntas.asesmen);
        expect(hasil.progresLevel, 50.0);
        expect(hasil.gagalBeruntun, 1);
        expect(hasil.perluPendampinganKhusus, isFalse);
      },
    );

    test('AT-8 Level 1: observasi 85/80/85, bab 90 & 55 → 76,83 → gagal', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 90, 'bab2': 55},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: {'bab1': tuntasLatihan(90), 'bab2': tuntasLatihan(85)},
          observasiLisan: [85, 80, 85],
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.nilaiTotal, 76.83);
      expect(hasil.keputusan, KeputusanAsesmen.tetapPadaLevelRemedial);
      expect(hasil.levelAktif, Level.level1);
    });

    test('Level 1 tanpa observasi → ERR_OBSERVASI_WAJIB', () {
      final hasil = evaluasiAsesmenUlang(
        level: Level.level1,
        statusBelajar: StatusBelajar.siapAsesmenUlang,
        skorPerBab: {'bab1': 90, 'bab2': 55},
        ambangLulusBab: ambang80(['bab1', 'bab2']),
        statusBab: const {},
        gagalBeruntun: 0,
        waktuPengesahan: pengesahan,
      );

      expect(hasil, const Gagal(KodeGalat.observasiWajib));
      expect(
        evaluasiAsesmenUlang(
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 90},
          ambangLulusBab: ambang80(['bab1']),
          statusBab: const {},
          observasiLisan: const [],
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
        const Gagal(KodeGalat.observasiWajib),
      );
      expect(
        evaluasiAsesmenUlang(
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 90},
          ambangLulusBab: ambang80(['bab1']),
          statusBab: const {},
          observasiLisan: const [70, 60],
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
        const Gagal(KodeGalat.observasiWajib),
      );
    });

    test('AT-7: 85,00 di Level 1 → Level 2, progres 0, gagal beruntun 0', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 85, 'bab2': 85},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: {'bab1': tuntasLatihan(90), 'bab2': tuntasLatihan(90)},
          observasiLisan: [85, 85, 85],
          gagalBeruntun: 4,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.nilaiTotal, 85.0);
      expect(hasil.keputusan, KeputusanAsesmen.naikLevel);
      expect(hasil.levelAktif, Level.level2);
      expect(hasil.statusBelajar, StatusBelajar.berlatih);
      expect(hasil.progresLevel, 0.0);
      expect(hasil.statusBab, isEmpty);
      expect(hasil.gagalBeruntun, 0);
      expect(hasil.perluPendampinganKhusus, isFalse);
    });

    test('AT-7: lulus di Level 3 → LULUS_FASE', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level3,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 80, 'bab2': 100},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: const {},
          gagalBeruntun: 1,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.keputusan, KeputusanAsesmen.lulusFase);
      expect(hasil.levelAktif, Level.level3);
      expect(hasil.statusBelajar, StatusBelajar.lulusFase);
      expect(hasil.gagalBeruntun, 0);
    });

    test('Nilai Total 79,995 dibulatkan 80,00 → lulus', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level2,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 79.99, 'bab2': 80},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: const {},
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.nilaiTotal, 80.0);
      expect(hasil.keputusan, KeputusanAsesmen.naikLevel);
    });

    test('siswa bukan SIAP_ASESMEN_ULANG → ERR_PREREQUISITE_NOT_MET', () {
      expect(
        evaluasiAsesmenUlang(
          level: Level.level2,
          statusBelajar: StatusBelajar.berlatih,
          skorPerBab: {'bab1': 90},
          ambangLulusBab: ambang80(['bab1']),
          statusBab: const {},
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
        const Gagal(KodeGalat.prerequisiteNotMet),
      );
    });

    test('AT-10: gagal ke-3 berturut → Perlu Pendampingan Khusus', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level2,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 90, 'bab2': 55},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: const {},
          gagalBeruntun: 2,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.gagalBeruntun, 3);
      expect(hasil.perluPendampinganKhusus, isTrue);
      expect(
        teksPerluPendampinganKhusus,
        'Perlu Pendampingan Khusus Guru & Orang Tua',
      );
      expect(
        periksaIstilahKlinis(teksPerluPendampinganKhusus),
        isA<Berhasil<void>>(),
      );
    });

    test(
      'AT-11: 9/10, Bab 10 belum dilatih, gagal, Bab 10 = 85 → tuntas ASESMEN',
      () {
        final idBab = [for (var i = 1; i <= 10; i++) 'bab$i'];
        final hasil = berhasil(
          evaluasiAsesmenUlang(
            level: Level.level2,
            statusBelajar: StatusBelajar.siapAsesmenUlang,
            skorPerBab: {for (final id in idBab) id: id == 'bab10' ? 85 : 60},
            ambangLulusBab: ambang80(idBab),
            statusBab: {for (final id in idBab.take(9)) id: tuntasLatihan(90)},
            gagalBeruntun: 0,
            waktuPengesahan: pengesahan,
          ),
        );

        final bab10 = hasil.statusBab['bab10']!;
        expect(hasil.keputusan, KeputusanAsesmen.tetapPadaLevelRemedial);
        expect(bab10.isTuntas, isTrue);
        expect(bab10.sumberTuntas, SumberTuntas.asesmen);
        expect(bab10.skorBab, isNull);
        expect(hasil.progresLevel, 10.0);
      },
    );

    test('Level 1 gagal karena observasi walau semua bab ≥ 80 → '
        'tanpa bab remedial, status dihitung ulang → SIAP_ASESMEN_ULANG', () {
      final hasil = berhasil(
        evaluasiAsesmenUlang(
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          skorPerBab: {'bab1': 80, 'bab2': 80},
          ambangLulusBab: ambang80(['bab1', 'bab2']),
          statusBab: const {},
          observasiLisan: [40, 50, 60],
          gagalBeruntun: 0,
          waktuPengesahan: pengesahan,
        ),
      );

      expect(hasil.nilaiTotal, 68.0);
      expect(hasil.keputusan, KeputusanAsesmen.tetapPadaLevelRemedial);
      expect(hasil.statusBab.values.any((b) => b.wajibUlangRemedial), isFalse);
      expect(hasil.statusBelajar, StatusBelajar.siapAsesmenUlang);
      expect(hasil.progresLevel, 100.0);
      expect(hasil.gagalBeruntun, 1);
    });
  });

  group('skorAsesmenBab (PRD §5.6 butir 4)', () {
    test('% jawaban benar soal bab itu; soal tak dijawab dihitung salah', () {
      final kunci = {'s1': 'A', 's2': 'B', 's3': 'C'};
      expect(
        skorAsesmenBab(
          jawaban: {'s1': 'A', 's2': 'B', 's3': 'C'},
          kunci: kunci,
        ),
        100.0,
      );
      expect(
        skorAsesmenBab(jawaban: {'s1': 'A', 's2': 'C'}, kunci: kunci),
        33.33,
      );
      expect(
        skorAsesmenBab(
          jawaban: {'s1': 'A', 's2': 'B'},
          kunci: {'s1': 'A', 's2': 'C'},
        ),
        50.0,
      );
    });

    test('jawaban untuk soal bab lain diabaikan', () {
      expect(
        skorAsesmenBab(
          jawaban: {'s1': 'A', 'lain': 'A'},
          kunci: {'s1': 'A', 's2': 'B'},
        ),
        50.0,
      );
    });
  });
}
