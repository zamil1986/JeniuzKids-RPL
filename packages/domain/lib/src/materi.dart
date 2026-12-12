/// Validasi isi bab dan soal yang ditulis guru (PRD §5.13, §7). Susunan soal,
/// kewajiban audio, dan ukuran paket ada di `validasi.dart`.
library;

import 'dart:typed_data';

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'validasi.dart';

/// Batas panjang teks menurut PRD §7, dalam karakter Unicode.
const panjangMaksJudulBab = 120;
const panjangMaksOpsi = 150;

/// Pilihan jawaban satu soal.
const daftarKunciJawaban = ['A', 'B', 'C'];

/// Berkas yang bisa dipasang di satu soal. [ukuranMaks] dalam byte.
enum JenisBerkasSoal {
  audio('AUDIO', ukuranMaksAudioSoalByte),
  ilustrasi('ILUSTRASI', ukuranMaksGambarByte);

  const JenisBerkasSoal(this.kode, this.ukuranMaks);
  final String kode;
  final int ukuranMaks;

  static JenisBerkasSoal dariKode(String kode) => values.firstWhere(
    (j) => j.kode == kode,
    orElse: () => throw ArgumentError.value(kode, 'kode', 'bukan jenis berkas'),
  );
}

/// Format berkas soal yang diterima (PRD §5.13).
enum FormatBerkasSoal {
  mp3(JenisBerkasSoal.audio, 'mp3', 'audio/mpeg'),
  opus(JenisBerkasSoal.audio, 'opus', 'audio/ogg'),
  webp(JenisBerkasSoal.ilustrasi, 'webp', 'image/webp');

  const FormatBerkasSoal(this.jenis, this.ekstensi, this.mime);
  final JenisBerkasSoal jenis;
  final String ekstensi;
  final String mime;
}

/// Format [isi] bila cocok dengan [jenis] dan tidak melewati batas ukuran.
/// Format dibaca dari isi berkas, bukan dari namanya.
HasilDomain<FormatBerkasSoal> periksaBerkasSoal(
  JenisBerkasSoal jenis,
  Uint8List isi,
) {
  final format = formatBerkasSoal(isi);
  if (format == null || format.jenis != jenis) {
    return const Gagal(KodeGalat.masukanTidakSah);
  }
  return isi.length > jenis.ukuranMaks
      ? const Gagal(KodeGalat.berkasTerlaluBesar)
      : Berhasil(format);
}

/// Format [isi] menurut byte pembukanya; `null` bila tidak dikenal.
FormatBerkasSoal? formatBerkasSoal(Uint8List isi) {
  bool ada(String tanda, int mulai) =>
      isi.length >= mulai + tanda.length &&
      String.fromCharCodes(isi, mulai, mulai + tanda.length) == tanda;

  if (ada('RIFF', 0) && ada('WEBP', 8)) return FormatBerkasSoal.webp;
  if (ada('OggS', 0) && ada('OpusHead', 28)) return FormatBerkasSoal.opus;
  // MP3: tag ID3, atau langsung frame MPEG Layer III.
  final frameMp3 = isi.length > 1 && isi[0] == 0xFF && (isi[1] & 0xE6) == 0xE2;
  return ada('ID3', 0) || frameMp3 ? FormatBerkasSoal.mp3 : null;
}

/// Ketiga pilihan jawaban harus berbeda satu sama lain.
HasilDomain<void> periksaOpsiBerbeda(String a, String b, String c) =>
    {a.trim(), b.trim(), c.trim()}.length < daftarKunciJawaban.length
    ? const Gagal(KodeGalat.masukanTidakSah)
    : const Berhasil(null);
