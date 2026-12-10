import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

/// Isian formulir pendaftaran siswa, rombel, dan akun (PRD §5.1, §7;
/// batas panjang menurut ADR-0013).
void main() {
  const tidakSah = Gagal(KodeGalat.masukanTidakSah);
  final lolos = isA<Berhasil<void>>();
  Berhasil<String> berisi(String isi) => Berhasil(isi);

  group('rapikanTeksWajib', () {
    test('spasi tepi dibuang', () {
      expect(
        rapikanTeksWajib('  Budi Raharjo ', panjangMaks: 100),
        berisi('Budi Raharjo'),
      );
    });

    test('kosong atau hanya spasi ditolak', () {
      expect(rapikanTeksWajib('', panjangMaks: 30), tidakSah);
      expect(rapikanTeksWajib('   ', panjangMaks: 30), tidakSah);
    });

    test('tepat di batas lolos, lewat satu ditolak', () {
      expect(rapikanTeksWajib('a' * 30, panjangMaks: 30), berisi('a' * 30));
      expect(rapikanTeksWajib('a' * 31, panjangMaks: 30), tidakSah);
    });
  });

  test('username: tanpa spasi di tengah, paling panjang 30', () {
    expect(rapikanUsername(' 081234567890 '), berisi('081234567890'));
    expect(rapikanUsername('wali slamet'), tidakSah);
    expect(rapikanUsername('a' * 31), tidakSah);
    expect(rapikanUsername(''), tidakSah);
  });

  test('PIN Profil harus tepat 4 angka', () {
    expect(periksaPinProfil('0420'), lolos);
    for (final pin in ['123', '12345', '12a4', '', ' 1234', '1234\n']) {
      expect(periksaPinProfil(pin), tidakSah, reason: '"$pin"');
    }
  });

  test('tanggal lahir tidak boleh sesudah hari ini', () {
    final sekarang = DateTime.utc(2026, 12, 10, 3);
    expect(
      periksaTanggalLahir(DateTime.utc(2019, 5, 17), sekarang: sekarang),
      lolos,
    );
    expect(
      periksaTanggalLahir(DateTime.utc(2026, 12, 11), sekarang: sekarang),
      tidakSah,
    );
  });

  test('tingkat kelas 1 sampai 6', () {
    expect(periksaTingkatKelas(1), lolos);
    expect(periksaTingkatKelas(6), lolos);
    expect(periksaTingkatKelas(0), tidakSah);
    expect(periksaTingkatKelas(7), tidakSah);
  });

  test('tahun ajaran berupa dua tahun berurutan', () {
    expect(periksaTahunAjaran('2026/2027'), lolos);
    for (final t in ['2026/2028', '2026-2027', '2026', '26/27', '']) {
      expect(periksaTahunAjaran(t), tidakSah, reason: '"$t"');
    }
  });
}
