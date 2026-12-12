import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('periksaAnonimisasi (PRD §5.11, AT-15)', () {
    HasilDomain<void> periksa({
      Peran pelaku = Peran.kepalaSekolah,
      StatusKeanggotaan status = StatusKeanggotaan.lulus,
      bool sudahDianonimkan = false,
      String konfirmasi = 'Rina Kartika',
    }) => periksaAnonimisasi(
      pelaku: pelaku,
      statusSekarang: status,
      sudahDianonimkan: sudahDianonimkan,
      namaLengkap: 'Rina Kartika',
      konfirmasiNama: konfirmasi,
    );

    test('kepala sekolah, siswa Lulus atau Pindah, nama cocok → lolos', () {
      expect(periksa(), const Berhasil<void>(null));
      expect(
        periksa(status: StatusKeanggotaan.pindah),
        const Berhasil<void>(null),
      );
    });

    test('nama dicocokkan tanpa beda huruf besar dan spasi berlebih', () {
      expect(
        periksa(konfirmasi: '  rina   KARTIKA '),
        const Berhasil<void>(null),
      );
    });

    test('urutan galat: peran 403, sudah dianonimkan, AKTIF, lalu nama', () {
      expect(
        periksa(pelaku: Peran.guruKelas, status: StatusKeanggotaan.aktif),
        const Gagal(KodeGalat.unauthorizedRole),
      );
      expect(
        periksa(sudahDianonimkan: true, konfirmasi: 'salah'),
        const Gagal(KodeGalat.siswaDianonimkan),
      );
      expect(
        periksa(status: StatusKeanggotaan.aktif, konfirmasi: 'salah'),
        const Gagal(KodeGalat.prerequisiteNotMet),
      );
      expect(
        periksa(konfirmasi: 'Rina'),
        const Gagal(KodeGalat.konfirmasiNamaTidakCocok),
      );
    });
  });

  group('cocokKonfirmasiNama', () {
    test('nama sama persis atau beda huruf besar/spasi → cocok', () {
      expect(cocokKonfirmasiNama('Rina Kartika', 'Rina Kartika'), isTrue);
      expect(cocokKonfirmasiNama('Rina Kartika', ' RINA  kartika'), isTrue);
    });

    test('sebagian nama atau kosong → tidak cocok', () {
      expect(cocokKonfirmasiNama('Rina Kartika', 'Rina'), isFalse);
      expect(cocokKonfirmasiNama('Rina Kartika', ''), isFalse);
    });
  });

  group('buatPseudonim', () {
    test('nama Siswa-XXXX dari 16 bit acak, huruf besar', () {
      final p = buatPseudonim(
        acak: 0x7f3a,
        idSiswa: '0b4c5d6e-1f2a-4b3c-8d9e-0f1a2b3c4d5e',
      );
      expect(p.nama, 'Siswa-7F3A');
    });

    test('acak kecil tetap empat angka; bit di atas 16 dibuang', () {
      expect(buatPseudonim(acak: 0x2a, idSiswa: 'a').nama, 'Siswa-002A');
      expect(buatPseudonim(acak: 0x1abcd, idSiswa: 'a').nama, 'Siswa-ABCD');
    });

    test('NISN pengganti unik per siswa dan muat di VARCHAR(20)', () {
      final p = buatPseudonim(
        acak: 1,
        idSiswa: '0b4c5d6e-1f2a-4b3c-8d9e-0f1a2b3c4d5e',
      );
      expect(p.nisn, 'ANON-0B4C5D6E1F2A4B3');
      expect(p.nisn.length, lessThanOrEqualTo(panjangMaksNisn));
    });
  });
}
