/// Hash kata sandi Perangkat Kelas di HP, agar logout bersandi Layar 6 bisa
/// diperiksa tanpa server (keputusan pengguna, tiket 29). Kata sandi mentah
/// tidak pernah disimpan: yang disimpan hanya salt acak, jumlah iterasi, dan
/// hash PBKDF2-HMAC-SHA256.
library;

import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pointycastle/export.dart';

/// Iterasi PBKDF2 untuk kata sandi Perangkat Kelas. Lebih tinggi dari PIN
/// Profil (20.000) karena kata sandi akun lebih berharga, tetapi masih
/// beberapa detik saja di HP murah; hash dihitung di isolate lain agar layar
/// tidak macet.
const iterasiSandiLokal = 100000;

const _panjangSalt = 16;
const _panjangHash = 32;

/// Hash tersimpan: salt, iterasi, dan hash dalam heksadesimal.
typedef HashSandi = ({String salt, int iterasi, String hash});

Map<String, Object> hashSandiKeJson(HashSandi h) => {
  'salt': h.salt,
  'iterasi': h.iterasi,
  'hash': h.hash,
};

HashSandi? hashSandiDariJson(Map<String, dynamic>? json) {
  if (json == null) return null;
  return (
    salt: json['salt'] as String,
    iterasi: json['iterasi'] as int,
    hash: json['hash'] as String,
  );
}

final class PenyandiLokal {
  const PenyandiLokal({
    this.iterasi = iterasiSandiLokal,
    this.diIsolate = true,
  });

  final int iterasi;

  /// `false` hanya untuk uji widget, yang tidak menunggu isolate lain.
  final bool diIsolate;

  Future<HashSandi> buat(String kataSandi) async {
    final acak = Random.secure();
    final salt = _keHex(
      Uint8List.fromList([
        for (var i = 0; i < _panjangSalt; i++) acak.nextInt(256),
      ]),
    );
    final iterasi = this.iterasi;
    final hash = await _jalankan(() => _pbkdf2(kataSandi, salt, iterasi));
    return (salt: salt, iterasi: iterasi, hash: hash);
  }

  /// Dibandingkan dengan waktu konstan.
  Future<bool> cocok(String kataSandi, HashSandi tersimpan) async {
    final dihitung = await _jalankan(
      () => _pbkdf2(kataSandi, tersimpan.salt, tersimpan.iterasi),
    );
    if (dihitung.length != tersimpan.hash.length) return false;
    var beda = 0;
    for (var i = 0; i < dihitung.length; i++) {
      beda |= dihitung.codeUnitAt(i) ^ tersimpan.hash.codeUnitAt(i);
    }
    return beda == 0;
  }

  Future<String> _jalankan(String Function() hitung) async =>
      diIsolate ? Isolate.run(hitung) : hitung();
}

final penyandiLokalProvider = Provider<PenyandiLokal>(
  (ref) => const PenyandiLokal(),
);

String _pbkdf2(String kataSandi, String saltHex, int iterasi) {
  final pembuat = PBKDF2KeyDerivator(HMac(SHA256Digest(), 64))
    ..init(Pbkdf2Parameters(_dariHex(saltHex), iterasi, _panjangHash));
  return _keHex(pembuat.process(Uint8List.fromList(utf8.encode(kataSandi))));
}

Uint8List _dariHex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

String _keHex(Uint8List byte) =>
    byte.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
