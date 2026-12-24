/// Pembatas percobaan gagal yang murni: waktu dioper sebagai argumen dan
/// keadaannya berupa daftar waktu gagal yang disimpan pemanggil (memori HP,
/// drift, atau tabel server). Satu aturan dipakai untuk PIN Profil, token
/// Perangkat Kelas, dan login server (PRD §5.6, §5.10, §5.14).
///
/// Aturan: setelah [PembatasPercobaan.batasGagal] kali gagal, percobaan
/// berikutnya ditolak sampai [PembatasPercobaan.jeda] lewat sejak gagal
/// terakhir. Bila [PembatasPercobaan.jendela] diisi, hanya kegagalan di dalam
/// jendela itu yang dihitung. Percobaan yang berhasil mengosongkan riwayat;
/// itu tugas pemanggil.
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';

final class PembatasPercobaan {
  const PembatasPercobaan({
    required this.batasGagal,
    required this.jeda,
    this.jendela,
  });

  /// 5 kali salah → jeda 30 detik (PRD §5.10).
  static const pinProfil = PembatasPercobaan(
    batasGagal: 5,
    jeda: Duration(seconds: 30),
  );

  /// 5 kali salah → jeda 60 detik (PRD §5.6 butir 2).
  static const tokenPerangkatKelas = PembatasPercobaan(
    batasGagal: 5,
    jeda: Duration(seconds: 60),
  );

  /// 5 kali gagal per akun per 15 menit → ditolak 15 menit (PRD §5.14).
  static const loginServer = PembatasPercobaan(
    batasGagal: 5,
    jeda: Duration(minutes: 15),
    jendela: Duration(minutes: 15),
  );

  final int batasGagal;
  final Duration jeda;

  /// `null` berarti semua kegagalan sejak percobaan berhasil terakhir dihitung.
  final Duration? jendela;

  /// [Gagal] dengan `ERR_TERLALU_BANYAK_PERCOBAAN` (kategori 429) bila
  /// percobaan pada [sekarang] harus ditolak.
  HasilDomain<void> periksa(List<DateTime> riwayatGagal, DateTime sekarang) =>
      _terkunci(riwayatGagal, sekarang)
      ? const Gagal(KodeGalat.terlaluBanyakPercobaan)
      : const Berhasil(null);

  /// Riwayat baru setelah satu percobaan gagal pada [sekarang].
  List<DateTime> catatGagal(List<DateTime> riwayatGagal, DateTime sekarang) {
    final jendela = this.jendela;
    final jedaSudahHabis =
        riwayatGagal.length >= batasGagal && !_terkunci(riwayatGagal, sekarang);
    final tersisa = jedaSudahHabis
        ? const <DateTime>[]
        : [
            for (final w in riwayatGagal)
              if (jendela == null || sekarang.difference(w) < jendela) w,
          ];
    return List.unmodifiable([...tersisa, sekarang]);
  }

  /// Sisa jeda pada [sekarang] untuk hitung mundur di layar;
  /// [Duration.zero] bila percobaan berikutnya diizinkan.
  Duration sisaJeda(List<DateTime> riwayatGagal, DateTime sekarang) {
    if (riwayatGagal.length < batasGagal) return Duration.zero;
    final terakhir = riwayatGagal.reduce((a, b) => a.isAfter(b) ? a : b);
    final sisa = terakhir.add(jeda).difference(sekarang);
    return sisa.isNegative ? Duration.zero : sisa;
  }

  /// [sisaJeda] dalam detik, dibulatkan ke atas, untuk teks hitung mundur;
  /// 0 bila percobaan berikutnya diizinkan.
  int sisaJedaDetik(List<DateTime> riwayatGagal, DateTime sekarang) =>
      (sisaJeda(riwayatGagal, sekarang).inMilliseconds /
              Duration.millisecondsPerSecond)
          .ceil();

  bool _terkunci(List<DateTime> riwayatGagal, DateTime sekarang) =>
      sisaJeda(riwayatGagal, sekarang) > Duration.zero;
}
