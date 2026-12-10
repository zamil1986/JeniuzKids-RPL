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

  group('statusSesiPada: sesi aktif yang lewat waktunya → KEDALUWARSA', () {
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

    test('MENUNGGU dan DIKERJAKAN tepat pada batas → KEDALUWARSA', () {
      for (final s in [StatusSesi.menunggu, StatusSesi.dikerjakan]) {
        expect(
          statusSesiPada(
            s,
            kedaluwarsaPada: kedaluwarsaPada,
            sekarang: kedaluwarsaPada,
          ),
          StatusSesi.kedaluwarsa,
        );
      }
    });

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

  group('kirimJawabanSesi', () {
    test('DIKERJAKAN yang masih berlaku → DIKIRIM', () {
      expect(
        kirimJawabanSesi(
          StatusSesi.dikerjakan,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: dibuat.add(const Duration(minutes: 30)),
        ),
        const Berhasil(StatusSesi.dikirim),
      );
    });

    test('belum masuk, sudah dikirim, atau kedaluwarsa → 422', () {
      expect(
        kirimJawabanSesi(
          StatusSesi.menunggu,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: dibuat,
        ),
        prasyarat,
      );
      expect(
        kirimJawabanSesi(
          StatusSesi.dikirim,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: dibuat,
        ),
        prasyarat,
      );
      expect(
        kirimJawabanSesi(
          StatusSesi.dikerjakan,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: kedaluwarsaPada,
        ),
        prasyarat,
      );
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

  group('skorPerBabSesi: % benar soal asesmen ulang per bab', () {
    test(
      '2 dari 3 benar di bab 1, 0 dari 2 di bab 2, jawaban kosong salah',
      () {
        final skor = skorPerBabSesi(
          soal: const [
            (idSoal: 's1', idBab: 'b1', kunci: 'A'),
            (idSoal: 's2', idBab: 'b1', kunci: 'B'),
            (idSoal: 's3', idBab: 'b1', kunci: 'C'),
            (idSoal: 's4', idBab: 'b2', kunci: 'A'),
            (idSoal: 's5', idBab: 'b2', kunci: 'A'),
          ],
          jawaban: const {'s1': 'A', 's2': 'B', 's3': 'A', 's4': 'C'},
        );
        expect(skor, {'b1': 66.67, 'b2': 0.0});
      },
    );
  });
}
