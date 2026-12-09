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

String _bab({
  String level = 'LEVEL_1',
  String kompetensi = 'LITERASI',
  int nomor = 1,
  String draf = 'draf: true',
  List<String>? jenisLatihan,
  int jumlahAsesmen = 3,
  String judul = 'Bab contoh',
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
${latihan.map(_soal).join()}
soal_asesmen_ulang:
${List.filled(jumlahAsesmen, jenisAsesmen).map(_soal).join()}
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
  return dir;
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

      test('soal Level 1 tanpa audio ditolak bila audio diwajibkan', () {
        final masalah = bacaKonten(_folderSah().path, wajibAudio: true).masalah;

        expect(masalah, isNotEmpty);
        expect(masalah, everyElement(contains('ERR_AUDIO_WAJIB')));
      });
    });
  });

  group('ukuranPaketBabKb', () {
    test('bab tanpa media tetap punya ukuran JSON', () {
      final dir = _folderSah();
      final bab = bacaKonten(dir.path).konten.bab.first;

      expect(ukuranPaketBabKb(dir.path, bab), greaterThanOrEqualTo(1));
    });

    test('audio 10 KB menambah ukuran paket tepat 10 KB', () {
      final dir = _folderSah();
      final tanpaAudio = ukuranPaketBabKb(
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

      expect(ukuranPaketBabKb(dir.path, bab), tanpaAudio + 10);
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
  });
}
