/// Hash kata sandi akun dengan bcrypt cost 12 (PRD §5.14). Perhitungannya
/// dijalankan di isolate lain agar ±0,4 dtk kerja CPU tidak menahan
/// permintaan lain di server.
library;

import 'dart:isolate';

import 'package:bcrypt/bcrypt.dart';

/// Cost bcrypt (log2 jumlah putaran) untuk kata sandi akun.
const costBcrypt = 12;

/// Hash bcrypt dengan cost tetap, dipakai untuk username yang tidak terdaftar
/// agar lama login gagal tidak membocorkan apakah sebuah username ada.
/// Kata sandinya acak dan tidak dipakai di mana pun.
const _hashPembanding =
    r'$2a$12$V3311mRsjmyiMtCOCwWP1.3UgLBIXxvXTWYqSgV8J6qKX6D/dntxS';

Future<String> hashKataSandi(String kataSandi) => Isolate.run(
  () => BCrypt.hashpw(kataSandi, BCrypt.gensalt(logRounds: costBcrypt)),
);

/// Memeriksa [kataSandi] terhadap [hash] dengan perbandingan waktu-konstan.
/// [hash] `null` (akun tidak ada) tetap menjalankan bcrypt lalu gagal.
Future<bool> cocokKataSandi(String kataSandi, String? hash) => Isolate.run(() {
  final cocok = BCrypt.checkpw(kataSandi, hash ?? _hashPembanding);
  return hash != null && cocok;
});
