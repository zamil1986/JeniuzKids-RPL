@Tags(['integration'])
library;

import 'dart:typed_data';

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_materi.dart';
import 'bantuan_seed.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Kelola Bab & Soal (PRD §5.13, tiket 32) di luar AT-3. Memakai seed: Level 1
/// Bab 1 sudah dikerjakan Budi dan Citra, bab Level 2 belum dikerjakan siapa
/// pun.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Kelola Bab & Soal', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder guru;

    Future<BabLengkap> babSeed(String level, int nomor) async {
      final bab = (await endpoints.materiPaket.daftarBab(guru)).singleWhere(
        (b) => b.idLevel == level && b.nomorUrutBab == nomor,
      );
      return endpoints.materiPaket.detailBab(guru, bab.id);
    }

    Matcher ditolak(String pesan) => throwsA(
      isA<GalatJeniuzKids>()
          .having((g) => g.kode, 'kode', 'ERR_MASUKAN_TIDAK_SAH')
          .having((g) => g.kategori, 'kategori', 422)
          .having((g) => g.pesan, 'pesan', contains(pesan)),
    );

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      guru = await bantuan.guru();
    });

    test('daftar urut level lalu nomor; menyimpan bab seed tanpa perubahan '
        'mempertahankan id soal dan ukuran paketnya', () async {
      final daftar = await endpoints.materiPaket.daftarBab(guru);
      expect(daftar, hasLength(30));
      expect(
        daftar.take(10).map((b) => (b.idLevel, b.nomorUrutBab)),
        [for (var i = 1; i <= 10; i++) ('LEVEL_1', i)],
      );

      final lama = await babSeed('LEVEL_1', 1);
      expect(lama.soal, hasLength(13));
      final baru = await endpoints.materiPaket.simpanBab(
        guru,
        lama.bab,
        lama.soal,
      );
      expect(baru.ukuranPaketKb, lama.ukuranPaketKb);
      expect(baru.ukuranPaketKb, greaterThan(50));
      expect(baru.soal.map((s) => s.id), lama.soal.map((s) => s.id));
    });

    test(
      'simpanBab mengganti isi: soal diubah, ditambah, dan dihapus',
      () async {
        final bab = await endpoints.materiPaket.simpanBab(
          guru,
          babUji(),
          soalBabUji(),
        );
        expect(bab.soal.map((s) => s.pertanyaanTeks).first, 'Pertanyaan 1');

        final baru = await endpoints.materiPaket.simpanBab(
          guru,
          bab.bab.copyWith(judulBab: '  Budi di Pasar ', teksBacaan: ' '),
          [
            bab.soal.first.copyWith(pertanyaanTeks: 'Pertanyaan baru'),
            ...bab.soal.sublist(1, 11),
            soalUji(peruntukan: 'ASESMEN_ULANG', pertanyaan: 'Asesmen baru'),
          ],
        );

        final tersimpan = await endpoints.materiPaket.detailBab(
          guru,
          bab.bab.id!,
        );
        expect(tersimpan.bab.judulBab, 'Budi di Pasar');
        expect(tersimpan.bab.teksBacaan, isNull);
        expect(
          tersimpan.soal.map((s) => s.id).toSet(),
          baru.soal.map((s) => s.id).toSet(),
        );
        final teks = tersimpan.soal.map((s) => s.pertanyaanTeks);
        expect(teks, hasLength(12));
        expect(teks, containsAll(['Pertanyaan baru', 'Asesmen baru']));
        expect(teks, isNot(contains('Asesmen 2')));
      },
    );

    test('simpanSoal memeriksa ulang seluruh bab dan menghitung ulang ukuran '
        'paket', () async {
      final bab = await endpoints.materiPaket.simpanBab(
        guru,
        babUji(),
        soalBabUji(),
      );
      final soal = bab.soal.first;

      await expectLater(
        endpoints.materiPaket.simpanSoal(
          guru,
          soal.copyWith(jenisKompetensiSoal: 'DEKODE_KATA'),
        ),
        melemparGalat('ERR_PEMAHAMAN_ISI_KURANG', 422),
      );

      final audio = await endpoints.materiPaket.unggahBerkasSoal(
        guru,
        'AUDIO',
        audioUji(ukuran: 40 * 1024),
      );
      final baru = await endpoints.materiPaket.simpanSoal(
        guru,
        soal.copyWith(kunciAudio: audio, pertanyaanTeks: 'Ke mana Budi?'),
      );
      expect(baru.ukuranPaketKb - bab.ukuranPaketKb, inInclusiveRange(39, 41));
      final tersimpan = await endpoints.materiPaket.detailBab(
        guru,
        bab.bab.id!,
      );
      expect(tersimpan.ukuranPaketKb, baru.ukuranPaketKb);
      expect(
        tersimpan.soal.singleWhere((s) => s.id == soal.id).pertanyaanTeks,
        'Ke mana Budi?',
      );
      expect(
        Uint8List.sublistView(
          await endpoints.materiPaket.berkasSoal(guru, audio),
        ),
        Uint8List.sublistView(audioUji(ukuran: 40 * 1024)),
      );
    });

    test('simpanSoal menolak soal Level 1 yang audionya dilepas, soal baru, '
        'dan soal asesmen awal', () async {
      final bab = await babSeed('LEVEL_1', 1);
      await expectLater(
        endpoints.materiPaket.simpanSoal(
          guru,
          bab.soal.first.copyWith(kunciAudio: null),
        ),
        melemparGalat('ERR_AUDIO_WAJIB', 422),
      );
      await expectLater(
        endpoints.materiPaket.simpanSoal(guru, soalUji()),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
      final diagnostik = (await Soal.db.findFirstRow(
        db,
        where: (s) => s.peruntukanSoal.equals('ASESMEN_AWAL'),
      ))!;
      await expectLater(
        endpoints.materiPaket.simpanSoal(
          guru,
          soalUji().copyWith(id: diagnostik.id),
        ),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
    });

    test('soal milik bab lain tidak bisa diambil lewat simpanBab', () async {
      final lain = await babSeed('LEVEL_2', 1);
      await expectLater(
        endpoints.materiPaket.simpanBab(guru, babUji(), [
          lain.soal.first.copyWith(peruntukanSoal: 'LATIHAN_BAB'),
          // Urutan soal seed acak, jadi jenis soal pertamanya tidak pasti:
          // sisanya harus sudah memenuhi 40% PEMAHAMAN_ISI sendiri.
          ...soalBabUji(pemahamanIsi: 5).skip(1),
        ]),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
      expect((await babSeed('LEVEL_2', 1)).soal, hasLength(13));
    });

    test('jumlah soal, isian kosong, pilihan kembar, istilah klinis, dan '
        'nomor ganda ditolak', () async {
      Future<BabLengkap> simpan(IsianBab bab, List<IsianSoal> soal) =>
          endpoints.materiPaket.simpanBab(guru, bab, soal);
      final soal = soalBabUji();
      List<IsianSoal> soalPertama(IsianSoal s) => [s, ...soal.skip(1)];

      await expectLater(
        simpan(babUji(), soal.sublist(0, 11)),
        melemparGalat('ERR_JUMLAH_SOAL_TIDAK_SAH', 422),
      );
      await expectLater(
        simpan(babUji().copyWith(judulBab: ' '), soal),
        ditolak('Judul bab'),
      );
      await expectLater(
        simpan(babUji().copyWith(idLevel: 'LEVEL_9'), soal),
        ditolak('level'),
      );
      await expectLater(
        simpan(babUji(), soalPertama(soal.first.copyWith(opsiB: 'Sawah '))),
        ditolak('Soal latihan nomor 1: ketiga pilihan'),
      );
      await expectLater(
        simpan(babUji(), soalPertama(soal.first.copyWith(kunciJawaban: 'D'))),
        ditolak('Soal latihan nomor 1: pilih jawaban'),
      );
      await expectLater(
        simpan(babUji(teksBacaan: 'Anak Autisme'), soal),
        melemparGalat('ERR_CLINICAL_TERM_FORBIDDEN', 422),
      );
      await expectLater(
        simpan(babUji(nomor: 1), soal),
        ditolak('Nomor bab ini sudah dipakai'),
      );
    });

    test('kunci berkas di luar folder materi, tidak ada, atau salah jenis '
        'ditolak', () async {
      await db.storage.storeFile(
        storageId: storageAudio,
        path: 'rahasia/form.mp3',
        byteData: audioUji(),
      );
      final gambar = await endpoints.materiPaket.unggahBerkasSoal(
        guru,
        'ILUSTRASI',
        gambarUji(),
      );
      for (final kunci in [
        'rahasia/form.mp3',
        'materi/tidak-ada.mp3',
        gambar,
      ]) {
        await expectLater(
          endpoints.materiPaket.simpanBab(
            guru,
            babUji(),
            soalBabUji(audio: kunci),
          ),
          ditolak('rekaman suara tidak ditemukan'),
          reason: kunci,
        );
      }
      for (final kunci in ['rahasia/form.mp3', 'materi/tidak-ada.mp3']) {
        await expectLater(
          endpoints.materiPaket.berkasSoal(guru, kunci),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
          reason: kunci,
        );
      }
    });

    test('unggahan salah jenis atau terlalu besar ditolak; berkas yang sama '
        'mendapat kunci yang sama', () async {
      Future<String> unggah(String jenis, ByteData isi) =>
          endpoints.materiPaket.unggahBerkasSoal(guru, jenis, isi);

      await expectLater(unggah('AUDIO', gambarUji()), ditolak('MP3'));
      await expectLater(unggah('ILUSTRASI', audioUji()), ditolak('WebP'));
      await expectLater(unggah('VIDEO', audioUji()), ditolak('Jenis berkas'));
      await expectLater(
        unggah('AUDIO', audioUji(ukuran: 51201)),
        melemparGalat('ERR_BERKAS_TERLALU_BESAR', 422),
      );
      await expectLater(
        unggah('ILUSTRASI', gambarUji(ukuran: 30721)),
        melemparGalat('ERR_BERKAS_TERLALU_BESAR', 422),
      );

      final kunci = await unggah('AUDIO', audioUji());
      expect(await unggah('AUDIO', audioUji()), kunci);
      expect(await unggah('AUDIO', audioUji(tanda: 1)), isNot(kunci));
    });

    test('level bab yang sudah dikerjakan siswa tidak bisa diganti; bab lain '
        'bisa', () async {
      final dikerjakan = await babSeed('LEVEL_1', 1);
      await expectLater(
        endpoints.materiPaket.simpanBab(
          guru,
          dikerjakan.bab.copyWith(idLevel: 'LEVEL_2', nomorUrutBab: 11),
          dikerjakan.soal,
        ),
        ditolak('sudah dikerjakan siswa'),
      );

      final belum = await babSeed('LEVEL_2', 1);
      final pindah = await endpoints.materiPaket.simpanBab(
        guru,
        belum.bab.copyWith(idLevel: 'LEVEL_3', nomorUrutBab: 11),
        belum.soal,
      );
      expect(pindah.bab.idLevel, 'LEVEL_3');
    });

    test('bab yang tidak ada → 403', () async {
      final acak = const Uuid().v4obj();
      await expectLater(
        endpoints.materiPaket.detailBab(guru, acak),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
      await expectLater(
        endpoints.materiPaket.simpanBab(
          guru,
          babUji().copyWith(id: acak),
          soalBabUji(),
        ),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
    });
  });
}
