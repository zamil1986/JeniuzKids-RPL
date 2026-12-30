import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

/// Decision table hasil asesmen ulang, dokumen G3 Tabel 7.4 (TC-001–TC-008).
/// Nilai harapan berasal dari PRD §5.6 butir 6, §5.7, dan §13 no. 7.
///
/// Semua baris memakai Level 1 dengan dua bab, karena hanya di Level 1
/// (lewat Observasi Lisan) siswa bisa gagal walau semua bab ≥ 80.
void main() {
  final pengesahan = DateTime.utc(2026, 12, 30, 9);
  final tuntas = StatusBab(
    skorBab: 90,
    skorAsesmenTerakhir: null,
    isTuntas: true,
    sumberTuntas: SumberTuntas.latihan,
    waktuRemedialDitetapkan: null,
  );

  HasilEvaluasiAsesmenUlang nilai({
    required double bab1,
    required double bab2,
    required double observasi,
    required int gagalBeruntun,
  }) {
    final hasil = evaluasiAsesmenUlang(
      level: Level.level1,
      statusBelajar: StatusBelajar.siapAsesmenUlang,
      skorPerBab: {'bab1': bab1, 'bab2': bab2},
      ambangLulusBab: const {'bab1': 80, 'bab2': 80},
      statusBab: {'bab1': tuntas, 'bab2': tuntas},
      observasiLisan: [observasi, observasi, observasi],
      gagalBeruntun: gagalBeruntun,
      waktuPengesahan: pengesahan,
    );
    return switch (hasil) {
      Berhasil(:final isi) => isi,
      Gagal(:final kode) => fail('diharapkan berhasil, dapat ${kode.kode}'),
    };
  }

  List<String> remedial(HasilEvaluasiAsesmenUlang h) => [
    for (final MapEntry(:key, :value) in h.statusBab.entries)
      if (value.wajibUlangRemedial) key,
  ];

  void harapkanNaik(HasilEvaluasiAsesmenUlang h, double nilaiTotal) {
    expect(h.nilaiTotal, nilaiTotal);
    expect(h.keputusan, KeputusanAsesmen.naikLevel);
    expect(h.levelAktif, Level.level2);
    expect(h.statusBelajar, StatusBelajar.berlatih);
    expect(h.progresLevel, 0);
    expect(remedial(h), isEmpty);
    expect(h.gagalBeruntun, 0);
    expect(h.perluPendampinganKhusus, isFalse);
  }

  void harapkanTetap(
    HasilEvaluasiAsesmenUlang h, {
    required double nilaiTotal,
    required StatusBelajar status,
    required List<String> babRemedial,
    required int gagalBeruntun,
    required bool pendampingan,
  }) {
    expect(h.nilaiTotal, nilaiTotal);
    expect(h.keputusan, KeputusanAsesmen.tetapPadaLevelRemedial);
    expect(h.levelAktif, Level.level1);
    expect(h.statusBelajar, status);
    expect(remedial(h), babRemedial);
    expect(h.gagalBeruntun, gagalBeruntun);
    expect(h.perluPendampinganKhusus, pendampingan);
  }

  group('Decision table asesmen ulang (G3 Tabel 7.4)', () {
    test('TC-001 lulus, ada bab < 80, sudah gagal 2 kali', () {
      harapkanNaik(
        nilai(bab1: 100, bab2: 70, observasi: 90, gagalBeruntun: 2),
        87,
      );
    });

    test('TC-002 lulus, ada bab < 80, belum pernah gagal', () {
      harapkanNaik(
        nilai(bab1: 100, bab2: 70, observasi: 90, gagalBeruntun: 0),
        87,
      );
    });

    test('TC-003 lulus, semua bab ≥ 80, sudah gagal 2 kali', () {
      harapkanNaik(
        nilai(bab1: 90, bab2: 80, observasi: 85, gagalBeruntun: 2),
        85,
      );
    });

    test('TC-004 lulus, semua bab ≥ 80, belum pernah gagal', () {
      harapkanNaik(
        nilai(bab1: 90, bab2: 80, observasi: 85, gagalBeruntun: 0),
        85,
      );
    });

    test('TC-005 gagal, ada bab < 80, sudah gagal 2 kali', () {
      harapkanTetap(
        nilai(bab1: 90, bab2: 50, observasi: 80, gagalBeruntun: 2),
        nilaiTotal: 74,
        status: StatusBelajar.remedialBab,
        babRemedial: ['bab2'],
        gagalBeruntun: 3,
        pendampingan: true,
      );
    });

    test('TC-006 gagal, ada bab < 80, belum pernah gagal', () {
      harapkanTetap(
        nilai(bab1: 90, bab2: 50, observasi: 80, gagalBeruntun: 0),
        nilaiTotal: 74,
        status: StatusBelajar.remedialBab,
        babRemedial: ['bab2'],
        gagalBeruntun: 1,
        pendampingan: false,
      );
    });

    test('TC-007 gagal, semua bab ≥ 80, sudah gagal 2 kali', () {
      harapkanTetap(
        nilai(bab1: 90, bab2: 80, observasi: 50, gagalBeruntun: 2),
        nilaiTotal: 71,
        status: StatusBelajar.siapAsesmenUlang,
        babRemedial: [],
        gagalBeruntun: 3,
        pendampingan: true,
      );
    });

    test('TC-008 gagal, semua bab ≥ 80, belum pernah gagal', () {
      harapkanTetap(
        nilai(bab1: 90, bab2: 80, observasi: 50, gagalBeruntun: 0),
        nilaiTotal: 71,
        status: StatusBelajar.siapAsesmenUlang,
        babRemedial: [],
        gagalBeruntun: 1,
        pendampingan: false,
      );
    });
  });
}
