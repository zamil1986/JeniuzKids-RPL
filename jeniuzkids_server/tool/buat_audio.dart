/// Membuat audio TTS soal Level 1 dan soal diagnostik dari
/// `teks_audio_prompt` (PRD §5.13, keputusan K-5, tiket 26).
///
///   dart run tool/buat_audio.dart   # dari jeniuzkids_server/
///
/// Butuh `uv` dan `ffmpeg`. Hanya teks yang belum punya audio yang
/// disintesis, jadi alat ini aman dijalankan ulang. Audio TTS yang tidak
/// dipakai lagi (teksnya diubah) dihapus, lalu manifest ditulis ulang.
/// Hasil: MP3 mono 32 kbps 22,05 kHz di `konten/audio/tts/`, semuanya
/// `draf: true` lewat manifest.
library;

import 'dart:convert';
import 'dart:io';

import 'package:jeniuzkids_server/src/konten/konten.dart';
import 'package:path/path.dart' as p;

const _folder = 'konten';

Future<void> main() async {
  final awal = bacaKonten(_folder, wajibAudio: false);
  if (awal.masalah.isNotEmpty) {
    _gagal(['Perbaiki konten dulu:', ...awal.masalah]);
  }
  final rencana = rencanaAudioTts(awal.konten);
  final belum = {
    for (final MapEntry(key: path, value: teks) in rencana.entries)
      if (!File(p.join(_folder, path)).existsSync()) path: teks,
  };
  final folderTts = Directory(p.join(_folder, folderAudioTts))
    ..createSync(recursive: true);

  if (belum.isNotEmpty) {
    stdout.writeln('Membuat ${belum.length} audio dari ${rencana.length}...');
    final tmp = Directory.systemTemp.createTempSync('buat_audio_');
    try {
      await _buat(belum, tmp);
    } finally {
      tmp.deleteSync(recursive: true);
    }
  }

  for (final f in folderTts.listSync().whereType<File>()) {
    final path = '$folderAudioTts/${p.basename(f.path)}';
    if (f.path.endsWith('.mp3') && !rencana.containsKey(path)) {
      f.deleteSync();
      stdout.writeln('Dihapus (tidak dipakai lagi): $path');
    }
  }
  File(
    p.join(_folder, manifestAudioTts),
  ).writeAsStringSync(teksManifestAudioTts(rencana));

  final akhir = bacaKonten(_folder);
  if (akhir.masalah.isNotEmpty) _gagal(akhir.masalah);
  final ukuran = [
    for (final f in folderTts.listSync().whereType<File>())
      if (f.path.endsWith('.mp3')) f.lengthSync(),
  ];
  final terbesar = ukuran.fold(0, (a, b) => a > b ? a : b);
  stdout.writeln(
    'Selesai: ${ukuran.length} audio TTS, terbesar '
    '${(terbesar / 1024).toStringAsFixed(1)} KB.',
  );
  for (final b in akhir.konten.bab) {
    stdout.writeln(
      '  ${b.berkas}: paket ${ukuranPaketBabKb(_folder, b)} KB',
    );
  }
}

/// Sintesis WAV dengan MMS-TTS lalu ubah ke MP3 di folder konten.
Future<void> _buat(Map<String, String> belum, Directory tmp) async {
  String wav(String path) =>
      p.join(tmp.path, '${p.basenameWithoutExtension(path)}.wav');
  final tugas = File(p.join(tmp.path, 'tugas.json'))
    ..writeAsStringSync(
      jsonEncode([
        for (final MapEntry(key: path, value: teks) in belum.entries)
          {'teks': teks, 'wav': wav(path)},
      ]),
    );
  await _jalankan('uv', [
    'run',
    '--with',
    'torch',
    '--with',
    'transformers',
    '--with',
    'scipy',
    'python',
    '-I',
    'tool/tts_mms.py',
    tugas.path,
  ]);
  for (final path in belum.keys) {
    final tujuan = p.join(_folder, path);
    // Ditulis ke berkas sementara dulu agar MP3 setengah jadi tidak
    // dianggap sudah ada saat alat dijalankan ulang.
    final sementara = '$tujuan.tmp.mp3';
    await _jalankan('ffmpeg', [
      '-y',
      '-loglevel',
      'error',
      '-i',
      wav(path),
      '-ac',
      '1',
      '-ar',
      '22050',
      '-b:a',
      '32k',
      '-map_metadata',
      '-1',
      '-fflags',
      '+bitexact',
      sementara,
    ]);
    File(sementara).renameSync(tujuan);
  }
}

Future<void> _jalankan(String perintah, List<String> argumen) async {
  final proses = await Process.start(
    perintah,
    argumen,
    mode: ProcessStartMode.inheritStdio,
  );
  final kode = await proses.exitCode;
  // Dilempar, bukan exit(), agar folder sementara tetap dihapus.
  if (kode != 0) throw ProcessException(perintah, argumen, 'kode $kode', kode);
}

Never _gagal(List<String> pesan) {
  pesan.forEach(stderr.writeln);
  exit(1);
}
