import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('periksaAksesPaket (PRD §5.2, §5.3)', () {
    void uji(
      String nama, {
      required StatusBelajar status,
      required Level? aktif,
      required Level diminta,
      KodeGalat? galat,
    }) => test(nama, () {
      final hasil = periksaAksesPaket(
        statusBelajar: status,
        levelAktif: aktif,
        levelDiminta: diminta,
      );
      expect(
        hasil,
        galat == null ? const Berhasil<void>(null) : Gagal(galat),
      );
    });

    uji(
      'belum asesmen awal → 422',
      status: StatusBelajar.belumAsesmenAwal,
      aktif: null,
      diminta: Level.level1,
      galat: KodeGalat.prerequisiteNotMet,
    );
    uji(
      'level aktif sendiri boleh',
      status: StatusBelajar.berlatih,
      aktif: Level.level1,
      diminta: Level.level1,
    );
    uji(
      'level di atas level aktif → 403',
      status: StatusBelajar.berlatih,
      aktif: Level.level1,
      diminta: Level.level2,
      galat: KodeGalat.tidakBerhak,
    );
    uji(
      'level di bawah level aktif boleh',
      status: StatusBelajar.remedialBab,
      aktif: Level.level3,
      diminta: Level.level2,
    );
  });
}
