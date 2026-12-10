/// Hash PIN Profil (PRD §5.10, ADR-0004). PIN adalah pemisah profil, bukan
/// pengaman data. Hash dan salt diunduh ke HP pendamping dan diverifikasi
/// offline dengan fungsi yang sama seperti di server.
///
/// Salt dibuat pemanggil (acak per siswa), karena domain tidak menyentuh
/// sumber acak. Hash dan salt ditulis sebagai heksadesimal huruf kecil.
library;

import 'dart:typed_data';

import 'package:pointycastle/export.dart';

/// Jumlah iterasi PBKDF2-SHA256. Diukur ±0,2 dtk di laptop (AOT); HP murah
/// kira-kira 5–10 kali lebih lambat, sehingga tetap ≤ 3 dtk (REQ-N04).
const iterasiPbkdf2Pin = 20000;

/// Panjang hash PIN dalam byte (64 karakter heksadesimal).
const panjangHashPin = 32;

final _pinSah = RegExp(r'^\d{4}$');

String hashPin({required String pin, required String saltHex}) {
  if (!_pinSah.hasMatch(pin)) {
    throw ArgumentError.value(pin, 'pin', 'harus 4 digit');
  }
  final pembuat = PBKDF2KeyDerivator(HMac(SHA256Digest(), 64))
    ..init(
      Pbkdf2Parameters(_dariHex(saltHex), iterasiPbkdf2Pin, panjangHashPin),
    );
  return _keHex(pembuat.process(Uint8List.fromList(pin.codeUnits)));
}

/// Membandingkan dengan waktu konstan agar lama verifikasi tidak membocorkan
/// berapa karakter hash yang cocok.
bool verifikasiPin({
  required String pin,
  required String saltHex,
  required String hashHex,
}) {
  final dihitung = hashPin(pin: pin, saltHex: saltHex);
  if (dihitung.length != hashHex.length) return false;
  var beda = 0;
  for (var i = 0; i < dihitung.length; i++) {
    beda |= dihitung.codeUnitAt(i) ^ hashHex.codeUnitAt(i);
  }
  return beda == 0;
}

Uint8List _dariHex(String hex) {
  if (hex.isEmpty || hex.length.isOdd) {
    throw ArgumentError.value(hex, 'saltHex', 'bukan heksadesimal');
  }
  return Uint8List.fromList([
    for (var i = 0; i < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ]);
}

String _keHex(Uint8List byte) =>
    byte.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
