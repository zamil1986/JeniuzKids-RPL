/// Hasil aturan bisnis yang bisa ditolak: [Berhasil] berisi hasilnya, [Gagal]
/// berisi [KodeGalat]. Dipakai sebagai ganti melempar exception tak bertipe,
/// supaya pemanggil (server, JeniuzKids, JeniuzKids Sekolah) wajib menangani
/// kedua cabang lewat `switch` yang lengkap. Server memetakan [Gagal] ke
/// exception `GalatJeniuzKids` (PRD §8).
///
/// Masukan yang mustahil secara aturan (skor di luar 0–100, jumlah bab 0)
/// adalah kesalahan pemrogram, bukan penolakan bisnis, dan tetap melempar
/// `ArgumentError`.
library;

import 'kode_galat.dart';

sealed class HasilDomain<T> {
  const HasilDomain();
}

final class Berhasil<T> extends HasilDomain<T> {
  const Berhasil(this.isi);
  final T isi;

  @override
  bool operator ==(Object other) => other is Berhasil && other.isi == isi;

  @override
  int get hashCode => Object.hash(Berhasil, isi);

  @override
  String toString() => 'Berhasil($isi)';
}

/// Penolakan aturan bisnis. Bertipe `HasilDomain<Never>` sehingga bisa
/// dikembalikan sebagai `HasilDomain<T>` apa pun.
final class Gagal extends HasilDomain<Never> {
  const Gagal(this.kode);
  final KodeGalat kode;

  @override
  bool operator ==(Object other) => other is Gagal && other.kode == kode;

  @override
  int get hashCode => Object.hash(Gagal, kode);

  @override
  String toString() => 'Gagal(${kode.kode})';
}
