import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('progresLevel (PRD §5.4)', () {
    // (jumlahBabTuntas, jumlahBab, harapan)
    const contoh = <(int, int, double)>[
      (8, 10, 80.00),
      (9, 10, 90.00),
      (0, 10, 0.00),
      (10, 10, 100.00),
      (2, 3, 66.67), // dibulatkan half-up
      (1, 2, 50.00),
    ];

    for (final (tuntas, bab, harapan) in contoh) {
      test('$tuntas/$bab → $harapan', () {
        expect(progresLevel(jumlahBabTuntas: tuntas, jumlahBab: bab), harapan);
      });
    }

    test('jumlah bab nol atau tuntas melebihi jumlah bab ditolak', () {
      expect(
        () => progresLevel(jumlahBabTuntas: 0, jumlahBab: 0),
        throwsArgumentError,
      );
      expect(
        () => progresLevel(jumlahBabTuntas: 11, jumlahBab: 10),
        throwsArgumentError,
      );
    });
  });

  group('hitungUlangStatusBelajar (PRD §5.5, AT-6)', () {
    final selasa = DateTime.utc(2026, 12, 8, 8);
    final tuntas = StatusBab(
      skorBab: 90,
      skorAsesmenTerakhir: null,
      isTuntas: true,
      sumberTuntas: SumberTuntas.latihan,
      waktuRemedialDitetapkan: null,
    );
    final belumTuntas = StatusBab(
      skorBab: 60,
      skorAsesmenTerakhir: null,
      isTuntas: false,
      sumberTuntas: null,
      waktuRemedialDitetapkan: null,
    );
    final remedial = StatusBab(
      skorBab: 60,
      skorAsesmenTerakhir: 55,
      isTuntas: false,
      sumberTuntas: null,
      waktuRemedialDitetapkan: selasa,
    );

    // Semua bab level aktif hadir di daftar.
    StatusBelajar hitung(StatusBelajar sekarang, List<StatusBab> daftar) =>
        hitungUlangStatusBelajar(
          sekarang,
          daftar,
          jumlahBabLevelAktif: daftar.length,
        );

    List<StatusBab> daftar(int jumlahTuntas, {StatusBab? sisa}) => [
      for (var i = 0; i < 10; i++)
        i < jumlahTuntas ? tuntas : (sisa ?? belumTuntas),
    ];

    test('8/10 tuntas (80,00) → BERLATIH', () {
      expect(hitung(StatusBelajar.berlatih, daftar(8)), StatusBelajar.berlatih);
    });

    test('penyebut tetap jumlah bab level aktif walau baris status bab '
        'hanya ada untuk 8 bab tuntas → BERLATIH', () {
      expect(
        hitungUlangStatusBelajar(StatusBelajar.berlatih, [
          for (var i = 0; i < 8; i++) tuntas,
        ], jumlahBabLevelAktif: 10),
        StatusBelajar.berlatih,
      );
    });

    test('9/10 tuntas (90,00) → SIAP_ASESMEN_ULANG', () {
      expect(
        hitung(StatusBelajar.berlatih, daftar(9)),
        StatusBelajar.siapAsesmenUlang,
      );
    });

    test('1 remedial dan 9 tuntas → REMEDIAL_BAB', () {
      expect(
        hitung(StatusBelajar.remedialBab, daftar(9, sisa: remedial)),
        StatusBelajar.remedialBab,
      );
    });

    test('remedial hilang dan progres ≥ 85 → SIAP_ASESMEN_ULANG', () {
      expect(
        hitung(StatusBelajar.remedialBab, daftar(10)),
        StatusBelajar.siapAsesmenUlang,
      );
    });

    test('progres turun di bawah 85 dari SIAP_ASESMEN_ULANG → BERLATIH', () {
      expect(
        hitung(StatusBelajar.siapAsesmenUlang, daftar(8)),
        StatusBelajar.berlatih,
      );
    });

    test('ambang 85,00 inklusif: 17/20 → SIAP_ASESMEN_ULANG', () {
      final duaPuluh = [...daftar(10), ...daftar(7)];
      expect(
        hitung(StatusBelajar.berlatih, duaPuluh),
        StatusBelajar.siapAsesmenUlang,
      );
    });

    for (final tetap in [
      StatusBelajar.belumAsesmenAwal,
      StatusBelajar.lulusFase,
    ]) {
      test('${tetap.kode} tidak pernah dihitung ulang', () {
        expect(hitung(tetap, daftar(10)), tetap);
        expect(hitung(tetap, daftar(0, sisa: remedial)), tetap);
      });
    }
  });

  group('transisi eksplisit (PRD §5.5)', () {
    test('pengesahan asesmen awal: BELUM_ASESMEN_AWAL → BERLATIH', () {
      expect(
        sahkanAsesmenAwal(StatusBelajar.belumAsesmenAwal),
        const Berhasil(StatusBelajar.berlatih),
      );
    });

    test('asesmen ulang lulus di Level 1 → Level 2, BERLATIH', () {
      expect(
        asesmenUlangLulus(
          StatusBelajar.siapAsesmenUlang,
          levelAktif: Level.level1,
        ),
        const Berhasil((
          levelAktif: Level.level2,
          status: StatusBelajar.berlatih,
        )),
      );
    });

    test('asesmen ulang lulus di Level 2 → Level 3, BERLATIH', () {
      expect(
        asesmenUlangLulus(
          StatusBelajar.siapAsesmenUlang,
          levelAktif: Level.level2,
        ),
        const Berhasil((
          levelAktif: Level.level3,
          status: StatusBelajar.berlatih,
        )),
      );
    });

    test('asesmen ulang lulus di Level 3 → LULUS_FASE', () {
      expect(
        asesmenUlangLulus(
          StatusBelajar.siapAsesmenUlang,
          levelAktif: Level.level3,
        ),
        const Berhasil((
          levelAktif: Level.level3,
          status: StatusBelajar.lulusFase,
        )),
      );
    });

    test('asesmen ulang gagal: SIAP_ASESMEN_ULANG → REMEDIAL_BAB', () {
      expect(
        asesmenUlangGagal(StatusBelajar.siapAsesmenUlang),
        const Berhasil(StatusBelajar.remedialBab),
      );
    });

    group('transisi terlarang → ERR_PREREQUISITE_NOT_MET', () {
      const galat = Gagal(KodeGalat.prerequisiteNotMet);

      test('asesmen ulang (lulus maupun gagal) dari BERLATIH', () {
        expect(
          asesmenUlangLulus(StatusBelajar.berlatih, levelAktif: Level.level1),
          galat,
        );
        expect(asesmenUlangGagal(StatusBelajar.berlatih), galat);
      });

      for (final status in StatusBelajar.values.where(
        (s) => s != StatusBelajar.siapAsesmenUlang,
      )) {
        test('asesmen ulang dari ${status.kode}', () {
          expect(asesmenUlangLulus(status, levelAktif: Level.level2), galat);
          expect(asesmenUlangGagal(status), galat);
        });
      }

      for (final status in StatusBelajar.values.where(
        (s) => s != StatusBelajar.belumAsesmenAwal,
      )) {
        test('pengesahan asesmen awal dari ${status.kode}', () {
          expect(sahkanAsesmenAwal(status), galat);
        });
      }
    });
  });

  group('progresPerkiraan di HP (PRD §5.8)', () {
    final senin = DateTime.utc(2026, 12, 7, 8);
    final selasa = DateTime.utc(2026, 12, 8, 8);
    final rabu = DateTime.utc(2026, 12, 9, 8);
    final babLevelAktif = {for (var i = 1; i <= 10; i++) 'bab-$i': 80.0};
    final tuntas = StatusBab(
      skorBab: 90,
      skorAsesmenTerakhir: null,
      isTuntas: true,
      sumberTuntas: SumberTuntas.latihan,
      waktuRemedialDitetapkan: null,
    );
    // Budi: Bab 1–8 tuntas di server, Bab 9–10 belum pernah dilatih.
    final statusBabBudi = {for (var i = 1; i <= 8; i++) 'bab-$i': tuntas};

    double perkiraan(
      Iterable<PercobaanTertunda> antrean, {
      Map<String, StatusBab>? server,
    }) => progresPerkiraan(
      ambangLulusBabLevelAktif: babLevelAktif,
      statusBabServer: server ?? statusBabBudi,
      antreanTertunda: antrean,
    );

    test('tanpa antrean → progres dari server (80,00)', () {
      expect(perkiraan([]), 80.00);
    });

    test('8 tuntas + antrean Bab 9 skor 90 → 90,00', () {
      expect(
        perkiraan([
          PercobaanTertunda(idBab: 'bab-9', skor: 90, waktuKerjaAsli: senin),
        ]),
        90.00,
      );
    });

    test('antrean yang belum tuntas tidak menaikkan progres', () {
      expect(
        perkiraan([
          PercobaanTertunda(idBab: 'bab-9', skor: 70, waktuKerjaAsli: senin),
          PercobaanTertunda(
            idBab: 'bab-10',
            skor: 79.99,
            waktuKerjaAsli: senin,
          ),
        ]),
        80.00,
      );
    });

    test('antrean ke bab di luar level aktif diabaikan', () {
      expect(
        perkiraan([
          PercobaanTertunda(
            idBab: 'bab-lain',
            skor: 100,
            waktuKerjaAsli: senin,
          ),
        ]),
        80.00,
      );
    });

    test('remedial hanya hilang oleh percobaan tertunda sesudah penanda', () {
      final remedialSelasa = StatusBab(
        skorBab: 60,
        skorAsesmenTerakhir: 55,
        isTuntas: false,
        sumberTuntas: null,
        waktuRemedialDitetapkan: selasa,
      );
      final server = {...statusBabBudi, 'bab-9': remedialSelasa};
      expect(
        perkiraan([
          PercobaanTertunda(idBab: 'bab-9', skor: 90, waktuKerjaAsli: senin),
        ], server: server),
        80.00,
      );
      expect(
        perkiraan([
          PercobaanTertunda(idBab: 'bab-9', skor: 90, waktuKerjaAsli: rabu),
        ], server: server),
        90.00,
      );
    });
  });
}
