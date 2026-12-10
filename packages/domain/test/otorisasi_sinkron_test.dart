import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final pukul10 = DateTime.utc(2026, 11, 3, 10);
  final pukul0930 = DateTime.utc(2026, 11, 3, 9, 30);
  final pukul1030 = DateTime.utc(2026, 11, 3, 10, 30);

  final izinTbmDicabutPukul10 = KeadaanSiswaSinkron(
    statusKeanggotaan: StatusKeanggotaan.aktif,
    statusPersetujuan: StatusPersetujuan.disetujui,
    izinBerbagiTbm: false,
    waktuIzinTbmDicabut: pukul10,
  );

  group('Revokasi TBM offline (AT-13, ADR-0003)', () {
    test('izin dicabut 10.00: percobaan 09.30 diterima', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: izinTbmDicabutPukul10,
          waktuKerjaAsli: pukul0930,
        ),
        diterima,
      );
    });

    test('izin dicabut 10.00: percobaan 10.30 ditolak ERR_TIDAK_BERHAK', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: izinTbmDicabutPukul10,
          waktuKerjaAsli: pukul1030,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });

    test('percobaan tepat pukul 10.00 → ditolak (sebelum = ketat)', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: izinTbmDicabutPukul10,
          waktuKerjaAsli: pukul10,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });

    test('izin dicabut → siswa masuk profil_dicabut di HP relawan', () {
      expect(
        isProfilDicabut(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: izinTbmDicabutPukul10,
        ),
        isTrue,
      );
    });
  });

  const menungguPersetujuan = KeadaanSiswaSinkron(
    statusKeanggotaan: StatusKeanggotaan.aktif,
    statusPersetujuan: StatusPersetujuan.menunggu,
    izinBerbagiTbm: false,
    waktuIzinTbmDicabut: null,
  );

  group('Wali (PRD §5.8, §5.9)', () {
    test('wali mengirim percobaan anak lain → ditolak per item', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.wali,
          pengirimWaliSiswa: false,
          siswa: menungguPersetujuan,
          waktuKerjaAsli: pukul0930,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });

    test('persetujuan MENUNGGU → bukan binaan, tetapi wali tetap boleh '
        'mengirim', () {
      expect(menungguPersetujuan.isBinaan, isFalse);
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.wali,
          pengirimWaliSiswa: true,
          siswa: menungguPersetujuan,
          waktuKerjaAsli: pukul0930,
        ),
        diterima,
      );
      expect(
        isProfilDicabut(
          peranPengirim: Peran.wali,
          pengirimWaliSiswa: true,
          siswa: menungguPersetujuan,
        ),
        isFalse,
      );
    });

    test('persetujuan MENUNGGU → relawan TBM ditolak', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: menungguPersetujuan,
          waktuKerjaAsli: pukul0930,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });
  });

  group('Siswa tidak AKTIF (PRD §5.11)', () {
    const binaanLulus = KeadaanSiswaSinkron(
      statusKeanggotaan: StatusKeanggotaan.lulus,
      statusPersetujuan: StatusPersetujuan.disetujui,
      izinBerbagiTbm: true,
      waktuIzinTbmDicabut: null,
    );

    test('wali sendiri pun ditolak, dan profil dicabut', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.wali,
          pengirimWaliSiswa: true,
          siswa: binaanLulus,
          waktuKerjaAsli: pukul0930,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
      expect(
        isProfilDicabut(
          peranPengirim: Peran.wali,
          pengirimWaliSiswa: true,
          siswa: binaanLulus,
        ),
        isTrue,
      );
    });

    test('relawan TBM atas siswa binaan yang PINDAH ditolak', () {
      expect(
        otorisasiItemSinkron(
          peranPengirim: Peran.relawanTbm,
          pengirimWaliSiswa: false,
          siswa: const KeadaanSiswaSinkron(
            statusKeanggotaan: StatusKeanggotaan.pindah,
            statusPersetujuan: StatusPersetujuan.disetujui,
            izinBerbagiTbm: true,
            waktuIzinTbmDicabut: null,
          ),
          waktuKerjaAsli: pukul0930,
        ),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });
  });

  test('peran selain wali dan relawan TBM → ditolak per item', () {
    expect(
      otorisasiItemSinkron(
        peranPengirim: Peran.guruKelas,
        pengirimWaliSiswa: false,
        siswa: menungguPersetujuan,
        waktuKerjaAsli: pukul0930,
      ),
      const Gagal(KodeGalat.tidakBerhak),
    );
  });

  group('periksaPercobaanSinkron (PRD §5.2, §5.3)', () {
    HasilDomain<void> periksa({
      Level? levelAktif = Level.level2,
      Level levelBab = Level.level2,
      double skor = 80,
    }) => periksaPercobaanSinkron(
      levelAktif: levelAktif,
      levelBab: levelBab,
      skor: skor,
    );

    test('bab di level aktif dan level di bawahnya → diterima', () {
      expect(periksa(), diterima);
      expect(periksa(levelBab: Level.level1), diterima);
    });

    test('bab di atas level aktif → ERR_TIDAK_BERHAK', () {
      expect(
        periksa(levelBab: Level.level3),
        const Gagal(KodeGalat.tidakBerhak),
      );
    });

    test('belum asesmen awal (tanpa level aktif) → '
        'ERR_PREREQUISITE_NOT_MET', () {
      expect(
        periksa(levelAktif: null, levelBab: Level.level1),
        const Gagal(KodeGalat.prerequisiteNotMet),
      );
    });

    test('skor 0 dan 100 diterima', () {
      expect(periksa(skor: 0), diterima);
      expect(periksa(skor: 100), diterima);
    });

    for (final skor in [-0.01, 100.01, double.nan, double.infinity]) {
      test('skor $skor → ERR_MASUKAN_TIDAK_SAH', () {
        expect(periksa(skor: skor), const Gagal(KodeGalat.masukanTidakSah));
      });
    }
  });

  test('periksaIdPerangkat: 1–64 karakter (PRD §7)', () {
    const ditolak = Gagal(KodeGalat.masukanTidakSah);
    expect(periksaIdPerangkat('android-family-device-01'), diterima);
    expect(periksaIdPerangkat('a' * 64), diterima);
    expect(periksaIdPerangkat('a' * 65), ditolak);
    expect(periksaIdPerangkat('  '), ditolak);
  });

  group('isSiswaBinaan (PRD §5.9)', () {
    test('DISETUJUI dan izin TBM aktif → binaan', () {
      expect(
        isSiswaBinaan(
          statusPersetujuan: StatusPersetujuan.disetujui,
          izinBerbagiTbm: true,
        ),
        isTrue,
      );
    });

    test('MENUNGGU walau izin TBM aktif → bukan binaan', () {
      expect(
        isSiswaBinaan(
          statusPersetujuan: StatusPersetujuan.menunggu,
          izinBerbagiTbm: true,
        ),
        isFalse,
      );
    });

    test('DISETUJUI tetapi izin TBM mati → bukan binaan', () {
      expect(
        isSiswaBinaan(
          statusPersetujuan: StatusPersetujuan.disetujui,
          izinBerbagiTbm: false,
        ),
        isFalse,
      );
    });
  });
}
