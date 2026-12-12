import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final lalu = DateTime.utc(2026, 8, 1);
  final sekarang = DateTime.utc(2026, 11, 3, 10);

  final binaan = KeadaanPersetujuan(
    status: StatusPersetujuan.disetujui,
    izinBerbagiTbm: true,
    metode: MetodePersetujuan.consentDigitalWali,
    waktuPersetujuan: lalu,
  );

  KeadaanPersetujuan ubah(
    KeadaanPersetujuan lama,
    StatusPersetujuan status,
    bool izin,
  ) => switch (ubahPersetujuanWali(
    lama: lama,
    status: status,
    izinBerbagiTbm: izin,
    sekarang: sekarang,
  )) {
    Berhasil(:final isi) => isi,
    Gagal(:final kode) => fail('ditolak $kode'),
  };

  group('Memberi persetujuan', () {
    test('MENUNGGU -> DISETUJUI dengan izin TBM: menjadi Siswa Binaan', () {
      final baru = ubah(
        KeadaanPersetujuan.awal,
        StatusPersetujuan.disetujui,
        true,
      );
      expect(
        baru,
        KeadaanPersetujuan(
          status: StatusPersetujuan.disetujui,
          izinBerbagiTbm: true,
          metode: MetodePersetujuan.consentDigitalWali,
          waktuPersetujuan: sekarang,
        ),
      );
      expect(baru.isBinaan, isTrue);
    });

    test('DISETUJUI tanpa izin TBM: bukan Siswa Binaan', () {
      final baru = ubah(
        KeadaanPersetujuan.awal,
        StatusPersetujuan.disetujui,
        false,
      );
      expect(baru.isBinaan, isFalse);
      expect(baru.waktuIzinTbmDicabut, isNull);
    });

    test('menyalakan izin TBM tidak mengubah waktu persetujuan', () {
      final tanpaIzin = KeadaanPersetujuan(
        status: StatusPersetujuan.disetujui,
        izinBerbagiTbm: false,
        metode: MetodePersetujuan.unggahanFormFisik,
        waktuPersetujuan: lalu,
      );
      final baru = ubah(tanpaIzin, StatusPersetujuan.disetujui, true);
      expect(baru.waktuPersetujuan, lalu);
      expect(baru.metode, MetodePersetujuan.unggahanFormFisik);
      expect(baru.isBinaan, isTrue);
    });
  });

  group('waktu_izin_tbm_dicabut: diisi setiap kali binaan menjadi tidak', () {
    test('izin TBM dimatikan', () {
      final baru = ubah(binaan, StatusPersetujuan.disetujui, false);
      expect(baru.isBinaan, isFalse);
      expect(baru.waktuIzinTbmDicabut, sekarang);
      expect(baru.waktuPersetujuan, lalu);
    });

    test('persetujuan dicabut: izin ikut mati dan waktunya tercatat', () {
      final baru = ubah(binaan, StatusPersetujuan.dicabut, false);
      expect(baru.status, StatusPersetujuan.dicabut);
      expect(baru.izinBerbagiTbm, isFalse);
      expect(baru.waktuIzinTbmDicabut, sekarang);
      expect(baru.waktuPersetujuan, sekarang);
    });

    test('dicabut lagi setelah diizinkan ulang: waktu diganti', () {
      final pernahDicabut = KeadaanPersetujuan(
        status: StatusPersetujuan.disetujui,
        izinBerbagiTbm: true,
        metode: MetodePersetujuan.consentDigitalWali,
        waktuPersetujuan: lalu,
        waktuIzinTbmDicabut: lalu,
      );
      final baru = ubah(pernahDicabut, StatusPersetujuan.disetujui, false);
      expect(baru.waktuIzinTbmDicabut, sekarang);
    });

    test('mengizinkan ulang tidak menghapus waktu pencabutan lama', () {
      final dicabut = KeadaanPersetujuan(
        status: StatusPersetujuan.disetujui,
        izinBerbagiTbm: false,
        metode: MetodePersetujuan.consentDigitalWali,
        waktuPersetujuan: lalu,
        waktuIzinTbmDicabut: lalu,
      );
      final baru = ubah(dicabut, StatusPersetujuan.disetujui, true);
      expect(baru.isBinaan, isTrue);
      expect(baru.waktuIzinTbmDicabut, lalu);
    });

    test('bukan binaan sebelumnya: waktu pencabutan tidak diisi', () {
      final tanpaIzin = KeadaanPersetujuan(
        status: StatusPersetujuan.disetujui,
        izinBerbagiTbm: false,
        metode: MetodePersetujuan.consentDigitalWali,
        waktuPersetujuan: lalu,
      );
      final baru = ubah(tanpaIzin, StatusPersetujuan.dicabut, false);
      expect(baru.waktuIzinTbmDicabut, isNull);
    });

    test('isian sama: tidak ada yang berubah', () {
      expect(ubah(binaan, StatusPersetujuan.disetujui, true), binaan);
    });
  });

  group('Ditolak ERR_MASUKAN_TIDAK_SAH', () {
    HasilDomain<KeadaanPersetujuan> coba(StatusPersetujuan s, bool izin) =>
        ubahPersetujuanWali(
          lama: binaan,
          status: s,
          izinBerbagiTbm: izin,
          sekarang: sekarang,
        );

    test('wali tidak bisa kembali ke MENUNGGU', () {
      expect(
        coba(StatusPersetujuan.menunggu, false),
        const Gagal(KodeGalat.masukanTidakSah),
      );
    });

    test('izin TBM tanpa persetujuan', () {
      expect(
        coba(StatusPersetujuan.dicabut, true),
        const Gagal(KodeGalat.masukanTidakSah),
      );
    });
  });
}
