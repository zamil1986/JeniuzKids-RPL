import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

/// Status sesi asesmen ulang dan Token Sesi Asesmen (PRD §5.6 butir 1–3;
/// ADR-0005; tiket 40).
void main() {
  final dibuat = DateTime.utc(2026, 12, 9, 8);
  final kedaluwarsaPada = dibuat.add(masaBerlakuTokenSesi);
  const prasyarat = Gagal(KodeGalat.prerequisiteNotMet);

  test('token berlaku 60 menit', () {
    expect(masaBerlakuTokenSesi, const Duration(minutes: 60));
  });

  test('kode status sesi sama dengan CHECK status_sesi', () {
    expect(
      [for (final s in StatusSesi.values) s.kode],
      ['MENUNGGU', 'DIKERJAKAN', 'DIKIRIM', 'DISAHKAN', 'KEDALUWARSA'],
    );
    expect(StatusSesi.dariKode('DIKIRIM'), StatusSesi.dikirim);
  });

  group('statusSesiPada: sesi MENUNGGU yang lewat waktunya → KEDALUWARSA', () {
    test('MENUNGGU sebelum batas tetap MENUNGGU', () {
      expect(
        statusSesiPada(
          StatusSesi.menunggu,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: kedaluwarsaPada.subtract(const Duration(seconds: 1)),
        ),
        StatusSesi.menunggu,
      );
    });

    test('MENUNGGU tepat pada batas → KEDALUWARSA', () {
      expect(
        statusSesiPada(
          StatusSesi.menunggu,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: kedaluwarsaPada,
        ),
        StatusSesi.kedaluwarsa,
      );
    });

    test(
      'DIKERJAKAN lewat batas tetap DIKERJAKAN (jawaban telat diterima)',
      () {
        expect(
          statusSesiPada(
            StatusSesi.dikerjakan,
            kedaluwarsaPada: kedaluwarsaPada,
            sekarang: kedaluwarsaPada.add(const Duration(hours: 2)),
          ),
          StatusSesi.dikerjakan,
        );
      },
    );

    test('DIKIRIM tidak pernah kedaluwarsa', () {
      expect(
        statusSesiPada(
          StatusSesi.dikirim,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: kedaluwarsaPada.add(const Duration(days: 1)),
        ),
        StatusSesi.dikirim,
      );
    });
  });

  group('masukSesiAsesmen: token dipakai sekali dan berlaku 60 menit', () {
    test('MENUNGGU yang masih berlaku → DIKERJAKAN', () {
      expect(
        masukSesiAsesmen(
          StatusSesi.menunggu,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: dibuat.add(const Duration(minutes: 59)),
        ),
        const Berhasil(StatusSesi.dikerjakan),
      );
    });

    test('token kedaluwarsa → ERR_PREREQUISITE_NOT_MET', () {
      expect(
        masukSesiAsesmen(
          StatusSesi.menunggu,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: kedaluwarsaPada,
        ),
        prasyarat,
      );
    });

    test('token yang sudah terpakai → ERR_PREREQUISITE_NOT_MET', () {
      for (final s in [
        StatusSesi.dikerjakan,
        StatusSesi.dikirim,
        StatusSesi.disahkan,
        StatusSesi.kedaluwarsa,
      ]) {
        expect(
          masukSesiAsesmen(
            s,
            kedaluwarsaPada: kedaluwarsaPada,
            sekarang: dibuat,
          ),
          prasyarat,
          reason: s.kode,
        );
      }
    });
  });

  group('kirimJawabanSesi: batas token hanya untuk masuk', () {
    test('DIKERJAKAN → DIKIRIM', () {
      expect(
        kirimJawabanSesi(StatusSesi.dikerjakan),
        const Berhasil(StatusSesi.dikirim),
      );
    });

    test('belum masuk, sudah dikirim, disahkan, atau kedaluwarsa → 422', () {
      for (final st in [
        StatusSesi.menunggu,
        StatusSesi.dikirim,
        StatusSesi.disahkan,
        StatusSesi.kedaluwarsa,
      ]) {
        expect(kirimJawabanSesi(st), prasyarat, reason: st.kode);
      }
    });
  });

  group('sahkanSesiAsesmen: hanya jawaban yang sudah dikirim', () {
    test('DIKIRIM → DISAHKAN', () {
      expect(
        sahkanSesiAsesmen(StatusSesi.dikirim),
        const Berhasil(StatusSesi.disahkan),
      );
    });

    test('belum dikirim, sudah disahkan, atau kedaluwarsa → 422', () {
      for (final st in [
        StatusSesi.menunggu,
        StatusSesi.dikerjakan,
        StatusSesi.disahkan,
        StatusSesi.kedaluwarsa,
      ]) {
        expect(sahkanSesiAsesmen(st), prasyarat, reason: st.kode);
      }
    });
  });

  group('buatTokenSesi: hanya untuk siswa SIAP_ASESMEN_ULANG', () {
    test('SIAP_ASESMEN_ULANG → kedaluwarsa 60 menit dari sekarang', () {
      expect(
        periksaBuatTokenSesi(StatusBelajar.siapAsesmenUlang, sekarang: dibuat),
        Berhasil(kedaluwarsaPada),
      );
    });

    test('status lain → ERR_PREREQUISITE_NOT_MET', () {
      for (final s in StatusBelajar.values) {
        if (s == StatusBelajar.siapAsesmenUlang) continue;
        expect(
          periksaBuatTokenSesi(s, sekarang: dibuat),
          prasyarat,
          reason: s.kode,
        );
      }
    });
  });

  test('kode tak dikenal → ArgumentError', () {
    expect(() => StatusSesi.dariKode('SELESAI'), throwsArgumentError);
  });

  test('skor terlihat hanya setelah jawaban dikirim', () {
    expect(
      {
        for (final s in StatusSesi.values)
          if (s.adaJawaban) s,
      },
      {StatusSesi.dikirim, StatusSesi.disahkan},
    );
  });

  group('periksaJawabanSesi', () {
    const soalSesi = {'s1', 's2', 's3'};

    test('jawaban A/B/C untuk soal sesi, sebagian kosong → sah', () {
      expect(
        periksaJawabanSesi([
          (idSoal: 's1', jawaban: 'A'),
          (idSoal: 's3', jawaban: 'C'),
        ], idSoalSesi: soalSesi),
        const Berhasil<void>(null),
      );
    });

    test('soal di luar sesi → ERR_PREREQUISITE_NOT_MET', () {
      expect(
        periksaJawabanSesi([
          (idSoal: 's9', jawaban: 'A'),
        ], idSoalSesi: soalSesi),
        prasyarat,
      );
    });

    test('dua jawaban untuk satu soal → ERR_PREREQUISITE_NOT_MET', () {
      expect(
        periksaJawabanSesi([
          (idSoal: 's1', jawaban: 'A'),
          (idSoal: 's1', jawaban: 'B'),
        ], idSoalSesi: soalSesi),
        prasyarat,
      );
    });

    test('jawaban selain A, B, C → ERR_PREREQUISITE_NOT_MET', () {
      for (final j in ['D', 'a', '']) {
        expect(
          periksaJawabanSesi([
            (idSoal: 's1', jawaban: j),
          ], idSoalSesi: soalSesi),
          prasyarat,
          reason: j,
        );
      }
    });
  });
}
