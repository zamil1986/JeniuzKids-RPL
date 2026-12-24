import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:jeniuzkids_web/src/layar/dasbor_guru.dart';
import 'package:jeniuzkids_web/src/rombel/tanggal.dart';

import 'layanan_rombel_palsu.dart';

/// Layar 3 dasar (PRD §9, tiket 30).
void main() {
  final iA = rombelUji(1, 'Kelas I-A');
  final iiiA = rombelUji(2, 'Kelas III-A', tingkatKelas: 3);

  LayananRombelPalsu layananSeed() => LayananRombelPalsu(
    rombel: [iA, iiiA],
    siswa: [
      siswaUji(11, 'Andi Kurniawan', rombel: iA),
      siswaUji(
        12,
        'Budi Raharjo',
        rombel: iA,
        level: Level.level1,
        progres: 80,
      ),
      siswaUji(13, 'Dewi Lestari', rombel: iA, level: Level.level2),
      siswaUji(
        14,
        'Rina Kartika',
        rombel: iA,
        level: Level.level3,
        keanggotaan: StatusKeanggotaan.pindah,
      ),
      siswaUji(21, 'Citra Lestari', rombel: iiiA, level: Level.level1),
    ],
  );

  Future<void> buka(
    WidgetTester tester,
    LayananRombelPalsu layanan, {
    Size ukuran = const Size(1200, 2000),
  }) async {
    tester.view.physicalSize = ukuran;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [layananRombelProvider.overrideWithValue(layanan)],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const DasborGuru(
            sesi: Sesi(peran: Peran.guruKelas, namaLengkap: 'Ibu Siti Aminah'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> ketuk(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> isi(WidgetTester tester, String label, String teks) =>
      tester.enterText(find.widgetWithText(TextFormField, label), teks);

  /// Baris siswa = kolom/kartu yang memuat nama; tombolnya dicari lewat label
  /// pembaca layar yang menyebut nama siswa.
  Finder tombolSiswa(String label) => find.bySemanticsLabel(label);

  testWidgets('header menghitung hanya siswa aktif', (tester) async {
    await buka(tester, layananSeed());

    expect(find.text('3 / 28 siswa aktif'), findsOneWidget);
    expect(find.text('Andi Kurniawan'), findsOneWidget);
    expect(find.text('Level 1, Progres Level 80%'), findsOneWidget);
    expect(find.text('Citra Lestari'), findsNothing);
    expect(
      find.widgetWithText(OutlinedButton, 'Kelola Bab & Soal'),
      findsOneWidget,
    );
  });

  testWidgets('tab filter menyaring menurut level', (tester) async {
    await buka(tester, layananSeed());

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Belum Asesmen Awal'));
    expect(find.text('Andi Kurniawan'), findsOneWidget);
    expect(find.text('Budi Raharjo'), findsNothing);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Level 2'));
    expect(find.text('Dewi Lestari'), findsOneWidget);
    expect(find.text('Andi Kurniawan'), findsNothing);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Semua'));
    expect(find.text('Budi Raharjo'), findsOneWidget);
    expect(find.text('Dewi Lestari'), findsOneWidget);
  });

  testWidgets('guru dengan beberapa rombel bisa berpindah rombel', (
    tester,
  ) async {
    await buka(tester, layananSeed());

    await ketuk(tester, find.byType(DropdownButtonFormField<UuidValue>));
    await ketuk(tester, find.text('Kelas III-A (2026/2027)').last);

    expect(find.text('1 / 28 siswa aktif'), findsOneWidget);
    expect(find.text('Citra Lestari'), findsOneWidget);
    expect(find.text('Andi Kurniawan'), findsNothing);
  });

  testWidgets(
    'menandai Pindah mengurangi siswa aktif, lalu bisa dikembalikan',
    (tester) async {
      final layanan = layananSeed();
      await buka(tester, layanan);

      await ketuk(tester, tombolSiswa('Ubah status Andi Kurniawan'));
      await ketuk(tester, find.widgetWithText(OutlinedButton, 'Tandai Pindah'));
      expect(find.text('2 / 28 siswa aktif'), findsOneWidget);

      await ketuk(tester, tombolSiswa('Kembalikan Andi Kurniawan ke Aktif'));
      expect(find.text('3 / 28 siswa aktif'), findsOneWidget);
    },
  );

  testWidgets('penolakan server saat ubah status tampil sebagai kabar', (
    tester,
  ) async {
    final layanan = layananSeed();
    await buka(tester, layanan);
    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_KUOTA_ROMBEL_PENUH',
      kategori: 422,
      pesan: 'Rombel sudah penuh.',
    );

    await ketuk(tester, tombolSiswa('Kembalikan Rina Kartika ke Aktif'));

    expect(find.text('Rombel sudah penuh.'), findsOneWidget);
    expect(find.text('3 / 28 siswa aktif'), findsOneWidget);
  });

  testWidgets('siswa yang dianonimkan tidak punya tombol status', (
    tester,
  ) async {
    await buka(
      tester,
      LayananRombelPalsu(
        rombel: [iA],
        siswa: [
          siswaUji(
            14,
            'Siswa-7F3A',
            rombel: iA,
            level: Level.level3,
            keanggotaan: StatusKeanggotaan.lulus,
            dianonimkan: true,
          ),
        ],
      ),
    );

    expect(find.text('Siswa-7F3A'), findsOneWidget);
    expect(find.text('Kembalikan ke Aktif'), findsNothing);
  });

  testWidgets('rombel penuh mematikan tombol Daftarkan Siswa', (tester) async {
    await buka(
      tester,
      LayananRombelPalsu(
        rombel: [iA],
        siswa: [
          for (var i = 0; i < 28; i++)
            siswaUji(100 + i, 'Siswa $i', rombel: iA),
        ],
      ),
    );

    expect(find.text('28 / 28 siswa aktif'), findsOneWidget);
    final tombol = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Daftarkan Siswa'),
        matching: find.bySubtype<FilledButton>(),
      ),
    );
    expect(tombol.onPressed, isNull);
  });

  group('Daftarkan Siswa', () {
    Future<void> isiSiswa(WidgetTester tester) async {
      await isi(tester, 'Nama lengkap', 'Joko Susilo');
      await isi(tester, 'Nama panggilan', 'Joko');
      await isi(tester, 'NISN', '0123456789');
      await isi(tester, 'Tanggal lahir', '17-05-2019');
      await isi(tester, 'PIN Profil', '4321');
      await isi(tester, 'Username atau no. HP wali', '081234567890');
    }

    testWidgets('siswa dan akun wali baru terkirim, daftar diperbarui', (
      tester,
    ) async {
      final layanan = layananSeed();
      await buka(tester, layanan);
      await ketuk(tester, find.text('Daftarkan Siswa'));
      // UU PDP: tidak ada isian email siswa.
      expect(find.textContaining('mail'), findsNothing);

      await isiSiswa(tester);
      await isi(tester, 'Nama wali', 'Bu Wati');
      await isi(tester, 'Kata sandi awal wali', 'BuWati12');
      await ketuk(tester, find.widgetWithText(FilledButton, 'Daftarkan'));

      final data = layanan.dataTerkirim!;
      expect(data.namaLengkap, 'Joko Susilo');
      expect(data.tanggalLahir, DateTime.utc(2019, 5, 17));
      expect(data.pin, '4321');
      expect(data.usernameWali, '081234567890');
      expect(data.kataSandiWali, 'BuWati12');
      expect(find.textContaining('Akun untuk Bu Wati'), findsOneWidget);
      await ketuk(tester, find.text('Mengerti'));
      expect(find.text('4 / 28 siswa aktif'), findsOneWidget);
      expect(find.text('Joko Susilo'), findsOneWidget);
    });

    testWidgets('wali yang sudah punya akun tidak diminta kata sandi', (
      tester,
    ) async {
      final layanan = layananSeed();
      await buka(tester, layanan);
      await ketuk(tester, find.text('Daftarkan Siswa'));
      await isiSiswa(tester);
      await ketuk(tester, find.text('Wali sudah punya akun'));
      expect(find.text('Kata sandi awal wali'), findsNothing);

      await ketuk(tester, find.widgetWithText(FilledButton, 'Daftarkan'));

      expect(layanan.dataTerkirim!.kataSandiWali, isNull);
      expect(find.textContaining('ditautkan ke akun Pak Slamet'), findsOne);
    });

    testWidgets('isian salah ditahan di formulir tanpa memanggil server', (
      tester,
    ) async {
      final layanan = layananSeed();
      await buka(tester, layanan);
      await ketuk(tester, find.text('Daftarkan Siswa'));
      await isi(tester, 'Tanggal lahir', '31-02-2019');
      await isi(tester, 'PIN Profil', '12');

      await ketuk(tester, find.widgetWithText(FilledButton, 'Daftarkan'));

      expect(layanan.dataTerkirim, isNull);
      expect(find.text('Tulis seperti 17-05-2019.'), findsOneWidget);
      expect(find.text('PIN Profil harus 4 angka.'), findsOneWidget);
    });

    testWidgets('penolakan server tampil di formulir, isian tidak hilang', (
      tester,
    ) async {
      final layanan = layananSeed();
      await buka(tester, layanan);
      await ketuk(tester, find.text('Daftarkan Siswa'));
      await isiSiswa(tester);
      await ketuk(tester, find.text('Wali sudah punya akun'));
      layanan.galat = GalatJeniuzKids(
        kode: 'ERR_NISN_GANDA',
        kategori: 422,
        pesan: 'NISN ini sudah dipakai siswa lain.',
      );

      await ketuk(tester, find.widgetWithText(FilledButton, 'Daftarkan'));

      expect(find.text('NISN ini sudah dipakai siswa lain.'), findsOneWidget);
      expect(find.text('Joko Susilo'), findsOneWidget);
    });
  });

  testWidgets('Perangkat Kelas: akun dibuat untuk rombel yang tampil', (
    tester,
  ) async {
    final layanan = layananSeed();
    await buka(tester, layanan);

    await ketuk(tester, find.text('Perangkat Kelas'));
    await isi(tester, 'Username', 'Perangkat_1A');
    await isi(tester, 'Kata sandi', 'Kelas1A!x');
    await ketuk(tester, find.widgetWithText(FilledButton, 'Buat Akun'));

    expect(layanan.perangkat, [(iA.id, 'Perangkat_1A', 'Kelas1A!x')]);
    expect(find.textContaining('"perangkat_1a"'), findsOneWidget);
  });

  testWidgets('guru tanpa rombel membuat rombel pertamanya', (tester) async {
    await buka(tester, LayananRombelPalsu());
    expect(find.textContaining('belum punya rombel'), findsOneWidget);

    await ketuk(tester, find.text('Buat Rombel'));
    await isi(tester, 'Nama rombel', 'Kelas II-A');
    await isi(tester, 'Tahun ajaran', '2026/2027');
    await ketuk(tester, find.byType(DropdownButtonFormField<int>));
    await ketuk(tester, find.text('Kelas 2').last);
    await ketuk(tester, find.widgetWithText(FilledButton, 'Buat Rombel'));

    expect(find.text('Kelas II-A'), findsOneWidget);
    expect(find.text('0 / 28 siswa aktif'), findsOneWidget);
  });

  testWidgets('gagal memuat → pesan dan Coba lagi', (tester) async {
    final layanan = layananSeed()..galat = StateError('soket tertutup');
    await buka(tester, layanan);
    expect(find.textContaining('Tidak bisa tersambung'), findsOneWidget);

    await ketuk(tester, find.text('Coba lagi'));

    expect(find.text('3 / 28 siswa aktif'), findsOneWidget);
  });

  testWidgets('dasbor dan formulir muat di HP guru (360 x 640)', (
    tester,
  ) async {
    await buka(tester, layananSeed(), ukuran: const Size(360, 640));
    expect(tester.takeException(), isNull);

    await ketuk(tester, tombolSiswa('Ubah status Andi Kurniawan'));
    expect(tester.takeException(), isNull);
    await ketuk(tester, find.text('Batal'));

    await ketuk(tester, find.text('Daftarkan Siswa'));
    expect(tester.takeException(), isNull);
  });

  test('bacaTanggal menerima hari-bulan-tahun yang benar-benar ada', () {
    expect(bacaTanggal(' 7/5/2019 '), DateTime.utc(2019, 5, 7));
    expect(bacaTanggal('29-02-2020'), DateTime.utc(2020, 2, 29));
    for (final salah in ['29-02-2019', '17-13-2019', '2019-05-17', 'besok']) {
      expect(bacaTanggal(salah), isNull, reason: salah);
    }
  });
}
