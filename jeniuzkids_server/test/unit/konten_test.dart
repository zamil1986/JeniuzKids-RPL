import 'dart:io';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/konten/konten.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// Satu soal dalam YAML. [jenis] memakai kode `JenisKompetensiSoal`.
String _soal(String jenis, {String pertanyaan = 'Pilih jawaban yang benar.'}) =>
    '''
  - jenis: $jenis
    pertanyaan: "$pertanyaan"
    teks_audio_prompt: "Dengarkan. $pertanyaan"
    opsi: {a: satu, b: dua, c: tiga}
    kunci: B
''';

String _soalDengan(String jenis, String? pertanyaan) =>
    pertanyaan == null ? _soal(jenis) : _soal(jenis, pertanyaan: pertanyaan);

String _bab({
  String level = 'LEVEL_1',
  String kompetensi = 'LITERASI',
  int nomor = 1,
  String draf = 'draf: true',
  List<String>? jenisLatihan,
  int jumlahAsesmen = 3,
  String judul = 'Bab contoh',
  String? pertanyaan,
}) {
  final latihan =
      jenisLatihan ??
      (kompetensi == 'LITERASI'
          ? [
              ...List.filled(5, 'DEKODE_KATA'),
              ...List.filled(5, 'PEMAHAMAN_ISI'),
            ]
          : List.filled(10, 'HITUNG_DASAR'));
  final jenisAsesmen = kompetensi == 'LITERASI'
      ? 'PEMAHAMAN_ISI'
      : 'HITUNG_DASAR';
  return '''
$draf
level: $level
kompetensi: $kompetensi
nomor_urut: $nomor
judul: "$judul"
ambang_lulus: 80
teks_bacaan: |
  Tono pergi ke sawah.
soal_latihan:
${latihan.map((j) => _soalDengan(j, pertanyaan)).join()}
soal_asesmen_ulang:
${List.filled(jumlahAsesmen, jenisAsesmen).map((j) => _soalDengan(j, pertanyaan)).join()}
''';
}

String _diagnostik({int jumlah = 15}) =>
    '''
draf: true
soal:
${List.filled(jumlah, 'HITUNG_DASAR').map(_soal).join()}
''';

/// Folder konten sah: Level 1 berisi 5 bab Literasi (1–5) dan 5 bab
/// Numerasi (6–10), ditambah 15 soal diagnostik.
Directory _folderSah() {
  final dir = Directory.systemTemp.createTempSync('konten_');
  addTearDown(() => dir.deleteSync(recursive: true));
  Directory(p.join(dir.path, 'level_1')).createSync();
  for (var n = 1; n <= 10; n++) {
    final kompetensi = n <= 5 ? 'LITERASI' : 'NUMERASI';
    _tulis(
      dir,
      'level_1/bab_${n.toString().padLeft(2, '0')}.yaml',
      _bab(kompetensi: kompetensi, nomor: n),
    );
  }
  _tulis(dir, 'asesmen_awal.yaml', _diagnostik());
  _buatAudioTts(dir);
  return dir;
}

/// Meniru `tool/buat_audio.dart`: satu berkas audio TTS (isi palsu 1 KB)
/// per teks yang direncanakan, beserta manifest-nya.
void _buatAudioTts(Directory dir) {
  final rencana = rencanaAudioTts(
    bacaKonten(dir.path, wajibAudio: false).konten,
  );
  Directory(p.join(dir.path, folderAudioTts)).createSync(recursive: true);
  for (final path in rencana.keys) {
    File(p.join(dir.path, path)).writeAsBytesSync(List.filled(1024, 0));
  }
  _tulis(dir, manifestAudioTts, teksManifestAudioTts(rencana));
}

void _tulis(Directory dir, String relatif, String isi) =>
    File(p.join(dir.path, relatif)).writeAsStringSync(isi);

void main() {
  group('bacaKonten', () {
    test('folder sah terbaca tanpa masalah', () {
      final hasil = bacaKonten(_folderSah().path);

      expect(hasil.masalah, isEmpty);
      expect(hasil.konten.bab, hasLength(10));
      expect(hasil.konten.diagnostik, hasLength(15));
      final bab4 = hasil.konten.bab.singleWhere((b) => b.nomorUrut == 4);
      expect(bab4.level, Level.level1);
      expect(bab4.kompetensi, Kompetensi.literasi);
      expect(bab4.soalLatihan, hasLength(10));
      expect(bab4.soalAsesmenUlang, hasLength(3));
      expect(bab4.soalLatihan.first.kunci, 'B');
      expect(bab4.soalLatihan.first.opsiB, 'dua');
    });

    test('bab tanpa draf: true ditolak', () {
      final dir = _folderSah();
      _tulis(dir, 'level_1/bab_02.yaml', _bab(nomor: 2, draf: 'draf: false'));

      expect(
        bacaKonten(dir.path).masalah,
        [contains('level_1/bab_02.yaml: draf wajib true')],
      );
    });

    test('soal diagnostik tanpa draf: true ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'asesmen_awal.yaml',
        _diagnostik().replaceFirst('draf: true', ''),
      );

      expect(
        bacaKonten(dir.path).masalah,
        [contains('asesmen_awal.yaml: draf wajib true')],
      );
    });

    test('bab Literasi dengan PEMAHAMAN_ISI < 40% ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_03.yaml',
        _bab(
          nomor: 3,
          jenisLatihan: [
            ...List.filled(7, 'DEKODE_KATA'),
            ...List.filled(3, 'PEMAHAMAN_ISI'),
          ],
        ),
      );

      expect(bacaKonten(dir.path).masalah, [
        contains('level_1/bab_03.yaml: ERR_PEMAHAMAN_ISI_KURANG'),
      ]);
    });

    test('bab dengan 9 soal latihan ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_07.yaml',
        _bab(
          kompetensi: 'NUMERASI',
          nomor: 7,
          jenisLatihan: List.filled(9, 'HITUNG_DASAR'),
        ),
      );

      expect(bacaKonten(dir.path).masalah, [
        contains('level_1/bab_07.yaml: ERR_JUMLAH_SOAL_TIDAK_SAH'),
      ]);
    });

    test('istilah klinis di teks mana pun ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_01.yaml',
        _bab(judul: 'Membaca untuk anak Disleksia'),
      );

      expect(bacaKonten(dir.path).masalah, [
        contains('level_1/bab_01.yaml: judul memuat istilah klinis'),
      ]);
    });

    test('kunci selain A/B/C ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_01.yaml',
        _bab().replaceFirst('kunci: B', 'kunci: D'),
      );

      expect(bacaKonten(dir.path).masalah, [
        contains('soal_latihan[1].kunci harus A, B, atau C'),
      ]);
    });

    test('nomor urut ganda dalam satu level ditolak', () {
      final dir = _folderSah();
      _tulis(dir, 'level_1/bab_05.yaml', _bab(nomor: 4));

      expect(bacaKonten(dir.path).masalah, [
        contains('level_1: nomor urut bab harus 1–10 masing-masing sekali'),
      ]);
    });

    test('level dengan 6 Literasi dan 4 Numerasi ditolak', () {
      final dir = _folderSah();
      _tulis(dir, 'level_1/bab_06.yaml', _bab(nomor: 6));

      expect(bacaKonten(dir.path).masalah, [
        contains('level_1: harus 5 bab LITERASI dan 5 bab NUMERASI'),
      ]);
    });

    test('bab yang level-nya beda dengan foldernya ditolak', () {
      final dir = _folderSah();
      _tulis(dir, 'level_1/bab_01.yaml', _bab(level: 'LEVEL_2'));

      expect(bacaKonten(dir.path).masalah, [
        contains(
          'level_1/bab_01.yaml: level LEVEL_2 tidak cocok dengan folder',
        ),
      ]);
    });

    test('soal diagnostik selain 15 ditolak', () {
      final dir = _folderSah();
      _tulis(dir, 'asesmen_awal.yaml', _diagnostik(jumlah: 14));

      expect(bacaKonten(dir.path).masalah, [
        contains('asesmen_awal.yaml: harus 15 soal diagnostik'),
      ]);
    });

    group('media soal', () {
      String babBeraudio(String path) => _bab().replaceFirst(
        'kunci: B',
        'kunci: B\n    audio: $path',
      );

      test('audio > 50 KB ditolak', () {
        final dir = _folderSah();
        Directory(p.join(dir.path, 'audio')).createSync();
        File(
          p.join(dir.path, 'audio/besar.mp3'),
        ).writeAsBytesSync(List.filled(50 * 1024 + 1, 0));
        _tulis(dir, 'level_1/bab_01.yaml', babBeraudio('audio/besar.mp3'));

        expect(bacaKonten(dir.path).masalah, [
          contains('soal_latihan[1]: ERR_BERKAS_TERLALU_BESAR'),
        ]);
      });

      test('path audio yang berkasnya tidak ada ditolak', () {
        final dir = _folderSah();
        _tulis(dir, 'level_1/bab_01.yaml', babBeraudio('audio/hilang.mp3'));

        expect(bacaKonten(dir.path).masalah, [
          contains('soal_latihan[1].audio: berkas audio/hilang.mp3 tidak ada'),
        ]);
      });

      test('soal Level 1 tanpa audio ditolak', () {
        final dir = _folderSah();
        Directory(p.join(dir.path, 'audio')).deleteSync(recursive: true);
        final masalah = bacaKonten(dir.path).masalah;

        expect(masalah, isNotEmpty);
        expect(masalah, everyElement(contains('ERR_AUDIO_WAJIB')));
      });

      test('tanpa wajibAudio, soal tanpa audio tetap sah', () {
        final dir = _folderSah();
        Directory(p.join(dir.path, 'audio')).deleteSync(recursive: true);

        expect(bacaKonten(dir.path, wajibAudio: false).masalah, isEmpty);
      });
    });

    group('audio TTS', () {
      test('nama berkas adalah 16 heksa pertama SHA-256 teks', () {
        // SHA-256("abc") = ba7816bf8f01cfea414140de5dae2223...
        expect(pathAudioTts('abc'), 'audio/tts/ba7816bf8f01cfea.mp3');
      });

      test('audio TTS dipakai otomatis untuk teks_audio_prompt-nya', () {
        final hasil = bacaKonten(_folderSah().path);

        expect(hasil.masalah, isEmpty);
        expect(
          hasil.konten.bab.first.soalLatihan.first.audio,
          pathAudioTts('Dengarkan. Pilih jawaban yang benar.'),
        );
      });

      test('teks_audio_prompt yang diubah tanpa audio baru ditolak', () {
        final dir = _folderSah();
        _tulis(
          dir,
          'level_1/bab_01.yaml',
          _bab().replaceFirst('Dengarkan. Pilih', 'Dengarkan baik-baik. Pilih'),
        );

        expect(bacaKonten(dir.path).masalah, [
          'level_1/bab_01.yaml: soal_latihan[1]: ERR_AUDIO_WAJIB',
        ]);
      });

      test('audio TTS yang tidak tercatat di manifest ditolak', () {
        final dir = _folderSah();
        _tulis(dir, manifestAudioTts, teksManifestAudioTts(const {}));

        expect(
          bacaKonten(dir.path).masalah,
          everyElement(contains('tidak tercatat di $manifestAudioTts')),
        );
      });

      test('manifest audio TTS tanpa draf: true ditolak', () {
        final dir = _folderSah();
        final manifest = File(p.join(dir.path, manifestAudioTts));
        manifest.writeAsStringSync(
          manifest.readAsStringSync().replaceFirst('draf: true', 'draf: false'),
        );

        expect(bacaKonten(dir.path).masalah, [
          '$manifestAudioTts: draf wajib true',
        ]);
      });
    });
  });

  group('rencanaAudioTts', () {
    test('satu berkas per teks soal Level 1 dan diagnostik', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_02.yaml',
        _bab(nomor: 2, pertanyaan: 'Mana yang benar?'),
      );
      _tulis(
        dir,
        'asesmen_awal.yaml',
        _diagnostik().replaceAll('Pilih jawaban', 'Pilih satu jawaban'),
      );

      final rencana = rencanaAudioTts(
        bacaKonten(dir.path, wajibAudio: false).konten,
      );

      expect(rencana, {
        pathAudioTts('Dengarkan. Pilih jawaban yang benar.'):
            'Dengarkan. Pilih jawaban yang benar.',
        pathAudioTts('Dengarkan. Mana yang benar?'):
            'Dengarkan. Mana yang benar?',
        pathAudioTts('Dengarkan. Pilih satu jawaban yang benar.'):
            'Dengarkan. Pilih satu jawaban yang benar.',
      });
    });

    test('soal dengan audio rekaman sendiri tidak masuk rencana', () {
      final dir = _folderSah();
      File(p.join(dir.path, 'audio/rekaman.mp3')).writeAsBytesSync([0]);
      _tulis(
        dir,
        'level_1/bab_02.yaml',
        _bab(nomor: 2, pertanyaan: 'Mana yang benar?').replaceAll(
          'kunci: B',
          'kunci: B\n    audio: audio/rekaman.mp3',
        ),
      );

      final rencana = rencanaAudioTts(
        bacaKonten(dir.path, wajibAudio: false).konten,
      );

      expect(rencana.values, isNot(contains('Dengarkan. Mana yang benar?')));
    });
  });

  group('ukuran paket bab', () {
    test('bab dengan paket > 1.536 KB ditolak', () {
      final dir = _folderSah();
      _tulis(
        dir,
        'level_1/bab_01.yaml',
        _bab().replaceFirst(
          'Tono pergi ke sawah.',
          'Tono pergi ke sawah. ' * (1600 * 1024 ~/ 21),
        ),
      );

      expect(bacaKonten(dir.path).masalah, [
        'level_1/bab_01.yaml: ERR_PAKET_TERLALU_BESAR',
      ]);
    });
  });

  group('ukuranPaketBabKb', () {
    test('bab tanpa media tetap punya ukuran JSON', () {
      final dir = _folderSah();
      final bab = bacaKonten(dir.path).konten.bab.first;

      expect(ukuranPaketBabKb(dir.path, bab), greaterThanOrEqualTo(1));
    });

    test('audio 10 KB pengganti audio TTS 1 KB menambah paket 9 KB', () {
      final dir = _folderSah();
      final denganTts = ukuranPaketBabKb(
        dir.path,
        bacaKonten(dir.path).konten.bab.first,
      );
      Directory(p.join(dir.path, 'audio')).createSync();
      File(
        p.join(dir.path, 'audio/a.mp3'),
      ).writeAsBytesSync(List.filled(10 * 1024, 0));
      _tulis(
        dir,
        'level_1/bab_01.yaml',
        _bab().replaceFirst('kunci: B', 'kunci: B\n    audio: audio/a.mp3'),
      );
      final bab = bacaKonten(dir.path).konten.bab.first;

      expect(ukuranPaketBabKb(dir.path, bab), denganTts + 9);
    });
  });

  group('konten/ di repo', () {
    test('lulus validator dan memuat Level 1 lengkap', () {
      final hasil = bacaKonten('konten');

      expect(hasil.masalah, isEmpty);
      final level1 = hasil.konten.bab.where((b) => b.level == Level.level1);
      expect(
        [for (final b in level1) b.nomorUrut],
        [
          for (var n = 1; n <= 10; n++) n,
        ],
      );
      expect(
        level1
            .where((b) => b.kompetensi == Kompetensi.literasi)
            .map(
              (b) => b.nomorUrut,
            ),
        [1, 2, 3, 4, 5],
      );
      expect(hasil.konten.diagnostik, hasLength(15));
    });

    for (final level in Level.values) {
      test('memuat ${level.kode} lengkap dengan 3 soal asesmen ulang', () {
        final hasil = bacaKonten('konten');

        expect(hasil.masalah, isEmpty);
        final bab = hasil.konten.bab.where((b) => b.level == level).toList();
        expect([for (final b in bab) b.nomorUrut], [
          for (var n = 1; n <= 10; n++) n,
        ]);
        expect(
          bab
              .where((b) => b.kompetensi == Kompetensi.literasi)
              .map((b) => b.nomorUrut),
          [1, 2, 3, 4, 5],
        );
        for (final b in bab) {
          expect(b.soalLatihan, hasLength(10), reason: b.berkas);
          expect(b.soalAsesmenUlang, hasLength(3), reason: b.berkas);
        }
      });
    }
  });
}
