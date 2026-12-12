import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final senin = DateTime.utc(2026, 12, 7, 8, 15);
  const kunci = ['A', 'B', 'C', 'A', 'B', 'C', 'A', 'B', 'C', 'A'];
  const idV4 = '3f1b2c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d';

  group('AT-4: nilaiPercobaanLatihan (PRD §5.3, REQ-F04)', () {
    test('8 dari 10 benar → skor 80, UUID v4 dan waktu kerja asli ikut', () {
      final p = nilaiPercobaanLatihan(
        idPercobaanLokal: idV4,
        idBab: 'bab-9',
        jawaban: const ['A', 'B', 'C', 'A', 'B', 'C', 'A', 'B', 'A', 'B'],
        kunci: kunci,
        waktuKerjaAsli: senin,
      );
      expect(p.idPercobaanLokal, idV4);
      expect(p.idBab, 'bab-9');
      expect(p.jumlahBenar, 8);
      expect(p.skor, 80.00);
      expect(p.waktuKerjaAsli, senin);
      expect(p.tertunda.skor, 80.00);
      expect(p.tertunda.waktuKerjaAsli, senin);
    });

    test('soal yang belum dijawab dihitung salah: 2 dari 3 → 66,67', () {
      final p = nilaiPercobaanLatihan(
        idPercobaanLokal: idV4,
        idBab: 'bab-1',
        jawaban: const ['A', null, 'C'],
        kunci: const ['A', 'B', 'C'],
        waktuKerjaAsli: senin,
      );
      expect(p.jumlahBenar, 2);
      expect(p.skor, 66.67);
    });

    test('id bukan UUID v4 ditolak', () {
      for (final id in [
        'bukan-uuid',
        // UUID v1: digit versi 1.
        '3f1b2c4d-5e6f-1a7b-8c9d-0e1f2a3b4c5d',
        // Varian salah: digit pertama blok keempat harus 8, 9, a, atau b.
        '3f1b2c4d-5e6f-4a7b-1c9d-0e1f2a3b4c5d',
      ]) {
        expect(
          () => nilaiPercobaanLatihan(
            idPercobaanLokal: id,
            idBab: 'bab-1',
            jawaban: const ['A'],
            kunci: const ['A'],
            waktuKerjaAsli: senin,
          ),
          throwsArgumentError,
          reason: id,
        );
      }
    });

    test('waktu kerja asli harus UTC', () {
      expect(
        () => nilaiPercobaanLatihan(
          idPercobaanLokal: idV4,
          idBab: 'bab-1',
          jawaban: const ['A'],
          kunci: const ['A'],
          waktuKerjaAsli: DateTime(2026, 12, 7, 8),
        ),
        throwsArgumentError,
      );
    });

    test('jumlah jawaban harus sama dengan jumlah soal', () {
      expect(
        () => nilaiPercobaanLatihan(
          idPercobaanLokal: idV4,
          idBab: 'bab-1',
          jawaban: const ['A'],
          kunci: const ['A', 'B'],
          waktuKerjaAsli: senin,
        ),
        throwsArgumentError,
      );
    });

    test('isUuidV4', () {
      expect(isUuidV4(idV4), isTrue);
      expect(isUuidV4(idV4.toUpperCase()), isTrue);
      expect(isUuidV4('3f1b2c4d5e6f4a7b8c9d0e1f2a3b4c5d'), isFalse);
    });
  });

  group('petaBab Layar 1 (PRD §5.3, §5.4, §9)', () {
    final selasa = DateTime.utc(2026, 12, 8, 8);
    final babLevel1 = [
      for (var i = 10; i >= 1; i--)
        BabLevelAktif(idBab: 'bab-$i', nomorUrutBab: i, ambangLulusBab: 80),
    ];
    final tuntas = StatusBab(
      skorBab: 90,
      skorAsesmenTerakhir: null,
      isTuntas: true,
      sumberTuntas: SumberTuntas.latihan,
      waktuRemedialDitetapkan: null,
    );
    final remedial = StatusBab(
      skorBab: 85,
      skorAsesmenTerakhir: 60,
      isTuntas: false,
      sumberTuntas: null,
      waktuRemedialDitetapkan: DateTime.utc(2026, 12, 1),
    );

    test('Budi: Bab 1–8 tuntas → urut nomor, Bab 9 disarankan, '
        '1 bab lagi menuju Siap Asesmen Ulang', () {
      final peta = petaBab(
        babLevelAktif: babLevel1,
        statusBabServer: {for (var i = 1; i <= 8; i++) 'bab-$i': tuntas},
        antreanTertunda: const [],
      );
      expect(
        [for (final b in peta.bab) b.nomorUrutBab],
        [for (var i = 1; i <= 10; i++) i],
      );
      expect(peta.bab.first.keadaan, KeadaanBab.tuntas);
      expect(peta.bab.first.skorBab, 90);
      expect(peta.bab[8].keadaan, KeadaanBab.siapDikerjakan);
      expect(peta.babDisarankan?.idBab, 'bab-9');
      expect([for (final b in peta.bab) b.disarankan].where((d) => d), [true]);
      expect(peta.jumlahBabTuntas, 8);
      expect(peta.jumlahBab, 10);
      expect(peta.progres, 80.00);
      expect(peta.babLagiMenujuSiapAsesmenUlang, 1);
    });

    test('percobaan tuntas di antrean menaikkan progres tanpa server', () {
      final peta = petaBab(
        babLevelAktif: babLevel1,
        statusBabServer: {for (var i = 1; i <= 8; i++) 'bab-$i': tuntas},
        antreanTertunda: [
          PercobaanTertunda(idBab: 'bab-9', skor: 90, waktuKerjaAsli: selasa),
        ],
      );
      expect(peta.bab[8].keadaan, KeadaanBab.tuntas);
      expect(peta.babDisarankan?.idBab, 'bab-10');
      expect(peta.progres, 90.00);
      expect(peta.babLagiMenujuSiapAsesmenUlang, 0);
    });

    test('Citra: Bab 4 remedial → Wajib Ulang, disarankan bila nomor '
        'terendah yang belum tuntas', () {
      final peta = petaBab(
        babLevelAktif: babLevel1,
        statusBabServer: {
          for (var i = 1; i <= 10; i++) 'bab-$i': tuntas,
          'bab-4': remedial,
          'bab-10': remedial,
        },
        antreanTertunda: const [],
      );
      expect(peta.bab[3].keadaan, KeadaanBab.wajibUlang);
      expect(peta.bab[9].keadaan, KeadaanBab.wajibUlang);
      expect(peta.babDisarankan?.idBab, 'bab-4');
      expect(peta.progres, 80.00);
    });

    test('semua tuntas → tidak ada bab disarankan', () {
      final peta = petaBab(
        babLevelAktif: babLevel1,
        statusBabServer: {for (var i = 1; i <= 10; i++) 'bab-$i': tuntas},
        antreanTertunda: const [],
      );
      expect(peta.babDisarankan, isNull);
      expect(peta.progres, 100.00);
    });

    test('belum ada bab tuntas dari 10 → 9 bab lagi (90,00 ≥ 85)', () {
      final peta = petaBab(
        babLevelAktif: babLevel1,
        statusBabServer: const {},
        antreanTertunda: const [],
      );
      expect(peta.babLagiMenujuSiapAsesmenUlang, 9);
      expect(peta.babDisarankan?.idBab, 'bab-1');
    });
  });

  group('jumlahBintang', () {
    for (final (skor, bintang) in [
      (100.0, 3),
      (80.0, 3),
      (79.99, 2),
      (50.0, 2),
      (49.99, 1),
      (0.0, 1),
    ]) {
      test('skor $skor (ambang 80) → $bintang bintang', () {
        expect(jumlahBintang(skor: skor, ambangLulusBab: 80), bintang);
      });
    }
  });
}
