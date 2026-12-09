import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  const lolos = Berhasil<void>(null);

  group('istilah klinis (PRD §5.12, AT-10)', () {
    test('"Anak ini mungkin DISLEKSIA" → ditolak', () {
      expect(
        periksaIstilahKlinis('Anak ini mungkin DISLEKSIA'),
        const Gagal(KodeGalat.clinicalTermForbidden),
      );
    });

    test('menyebut setiap istilah yang ditemukan, termasuk di dalam kata', () {
      expect(istilahKlinisDalam('Bukan Autisme, bukan cacat mentalnya'), [
        'autisme',
        'cacat mental',
      ]);
    });

    test('catatan pedagogis biasa lolos', () {
      expect(periksaIstilahKlinis('Perlu latihan suku kata KA dan GA'), lolos);
      expect(istilahKlinisDalam('Perlu latihan suku kata'), isEmpty);
    });
  });

  group('soal bab (PRD §5.13, AT-3)', () {
    List<JenisKompetensiSoal> latihan(int pemahaman) => [
      for (var i = 0; i < 10; i++)
        i < pemahaman
            ? JenisKompetensiSoal.pemahamanIsi
            : JenisKompetensiSoal.dekodeKata,
    ];

    test('bab Literasi 3/10 PEMAHAMAN_ISI ditolak, 4/10 lolos', () {
      expect(
        periksaSoalBab(
          kompetensi: Kompetensi.literasi,
          jenisSoalLatihan: latihan(3),
          jumlahSoalAsesmenUlang: 2,
        ),
        const Gagal(KodeGalat.pemahamanIsiKurang),
      );
      expect(
        periksaSoalBab(
          kompetensi: Kompetensi.literasi,
          jenisSoalLatihan: latihan(4),
          jumlahSoalAsesmenUlang: 2,
        ),
        lolos,
      );
    });

    test('bab Numerasi tidak butuh PEMAHAMAN_ISI', () {
      expect(
        periksaSoalBab(
          kompetensi: Kompetensi.numerasi,
          jenisSoalLatihan: List.filled(10, JenisKompetensiSoal.hitungDasar),
          jumlahSoalAsesmenUlang: 3,
        ),
        lolos,
      );
    });

    test('harus tepat 10 soal latihan dan 2–3 soal asesmen ulang', () {
      HasilDomain<void> numerasi(int latihan, int ulang) => periksaSoalBab(
        kompetensi: Kompetensi.numerasi,
        jenisSoalLatihan: List.filled(latihan, JenisKompetensiSoal.hitungDasar),
        jumlahSoalAsesmenUlang: ulang,
      );
      const salah = Gagal(KodeGalat.jumlahSoalTidakSah);
      expect(numerasi(9, 2), salah);
      expect(numerasi(11, 2), salah);
      expect(numerasi(10, 1), salah);
      expect(numerasi(10, 4), salah);
    });
  });

  group('media soal (PRD §5.13)', () {
    test('soal Level 1 tanpa audio ditolak', () {
      expect(
        periksaMediaSoal(level: Level.level1, ukuranAudioByte: null),
        const Gagal(KodeGalat.audioWajib),
      );
    });

    test('soal Level 2 tanpa audio lolos', () {
      expect(
        periksaMediaSoal(level: Level.level2, ukuranAudioByte: null),
        lolos,
      );
    });

    test('audio ≤ 50 KB dan gambar ≤ 30 KB', () {
      const besar = Gagal(KodeGalat.berkasTerlaluBesar);
      expect(
        periksaMediaSoal(level: Level.level1, ukuranAudioByte: 51200),
        lolos,
      );
      expect(
        periksaMediaSoal(level: Level.level1, ukuranAudioByte: 51201),
        besar,
      );
      expect(
        periksaMediaSoal(
          level: Level.level2,
          ukuranAudioByte: null,
          ukuranGambarByte: 30720,
        ),
        lolos,
      );
      expect(
        periksaMediaSoal(
          level: Level.level2,
          ukuranAudioByte: null,
          ukuranGambarByte: 30721,
        ),
        besar,
      );
    });
  });

  group('ukuran paket bab ≤ 1.536 KB (PRD §5.13, AT-3)', () {
    test('1.537 KB ditolak, 1.536 KB lolos', () {
      // JSON 36 KB + 10 gambar 30 KB + 24 audio 50 KB = 1.536 KB.
      HasilDomain<void> paket(int tambahanJsonKb) => periksaUkuranPaket(
        ukuranJsonByte: (36 + tambahanJsonKb) * 1024,
        ukuranGambarByte: List.filled(10, 30 * 1024),
        ukuranAudioByte: List.filled(24, 50 * 1024),
      );
      expect(paket(0), lolos);
      expect(paket(1), const Gagal(KodeGalat.paketTerlaluBesar));
    });
  });

  List<StatusKeanggotaan> rombel({
    int aktif = 0,
    int lulus = 0,
    int pindah = 0,
  }) => [
    ...List.filled(aktif, StatusKeanggotaan.aktif),
    ...List.filled(lulus, StatusKeanggotaan.lulus),
    ...List.filled(pindah, StatusKeanggotaan.pindah),
  ];
  const kuotaPenuh = Gagal(KodeGalat.kuotaRombelPenuh);

  group('kuota rombel 28 siswa aktif (PRD §5.1, AT-1)', () {
    test('28 aktif + 1 lulus → pendaftaran ke-29 aktif ditolak', () {
      expect(periksaKuotaRombel(rombel(aktif: 28, lulus: 1)), kuotaPenuh);
    });

    test('27 aktif + 5 lulus → lolos', () {
      expect(periksaKuotaRombel(rombel(aktif: 27, lulus: 5)), lolos);
    });

    test('kuota maksimal rombel yang lebih kecil dihormati', () {
      expect(
        periksaKuotaRombel(rombel(aktif: 20), kuotaMaksimal: 20),
        kuotaPenuh,
      );
    });
  });

  group('perubahan status keanggotaan (PRD §5.11, ADR-0011)', () {
    HasilDomain<void> ubah({
      Peran pelaku = Peran.guruKelas,
      JenisPerubahan jenis = JenisPerubahan.aktif,
      StatusKeanggotaan statusSekarang = StatusKeanggotaan.pindah,
      bool sudahDianonimkan = false,
      required List<StatusKeanggotaan> statusSiswaRombel,
    }) => periksaUbahStatusKeanggotaan(
      pelaku: pelaku,
      jenis: jenis,
      statusSekarang: statusSekarang,
      sudahDianonimkan: sudahDianonimkan,
      statusSiswaRombel: statusSiswaRombel,
    );

    test('28 aktif → mengembalikan siswa PINDAH ke AKTIF ditolak', () {
      expect(ubah(statusSiswaRombel: rombel(aktif: 28, pindah: 1)), kuotaPenuh);
    });

    test('27 aktif → mengembalikan siswa PINDAH ke AKTIF lolos', () {
      expect(ubah(statusSiswaRombel: rombel(aktif: 27, pindah: 1)), lolos);
    });

    test('menandai LULUS tidak tunduk pada kuota', () {
      expect(
        ubah(
          jenis: JenisPerubahan.lulus,
          statusSekarang: StatusKeanggotaan.aktif,
          statusSiswaRombel: rombel(aktif: 28),
        ),
        lolos,
      );
    });

    test('siswa yang sudah dianonimkan → ditolak', () {
      expect(
        ubah(
          jenis: JenisPerubahan.aktif,
          sudahDianonimkan: true,
          statusSiswaRombel: rombel(aktif: 1, pindah: 1),
        ),
        const Gagal(KodeGalat.siswaDianonimkan),
      );
    });

    test('ANONIMISASI hanya Kepala Sekolah, jenis lain hanya Guru Kelas', () {
      const bukanPeran = Gagal(KodeGalat.unauthorizedRole);
      final lulus = rombel(aktif: 3, lulus: 1);
      expect(
        ubah(
          pelaku: Peran.guruKelas,
          jenis: JenisPerubahan.anonimisasi,
          statusSekarang: StatusKeanggotaan.lulus,
          statusSiswaRombel: lulus,
        ),
        bukanPeran,
      );
      expect(
        ubah(
          pelaku: Peran.kepalaSekolah,
          jenis: JenisPerubahan.anonimisasi,
          statusSekarang: StatusKeanggotaan.lulus,
          statusSiswaRombel: lulus,
        ),
        lolos,
      );
      expect(
        ubah(
          pelaku: Peran.kepalaSekolah,
          jenis: JenisPerubahan.lulus,
          statusSekarang: StatusKeanggotaan.aktif,
          statusSiswaRombel: lulus,
        ),
        bukanPeran,
      );
    });

    test('anonimisasi siswa AKTIF → ditolak (AT-15)', () {
      expect(
        ubah(
          pelaku: Peran.kepalaSekolah,
          jenis: JenisPerubahan.anonimisasi,
          statusSekarang: StatusKeanggotaan.aktif,
          statusSiswaRombel: rombel(aktif: 3),
        ),
        const Gagal(KodeGalat.prerequisiteNotMet),
      );
    });
  });

  group('kata sandi minimal 8 karakter (PRD §5.14)', () {
    test('7 karakter ditolak, 8 karakter lolos', () {
      expect(
        periksaKataSandi('rahasia'),
        const Gagal(KodeGalat.kataSandiTerlaluPendek),
      );
      expect(periksaKataSandi('rahasia1'), lolos);
    });

    test('panjang dihitung per karakter, bukan per unit UTF-16', () {
      // 4 emoji = 8 unit UTF-16 tetapi hanya 4 karakter.
      expect(
        periksaKataSandi('😀😀😀😀'),
        const Gagal(KodeGalat.kataSandiTerlaluPendek),
      );
    });
  });
}
