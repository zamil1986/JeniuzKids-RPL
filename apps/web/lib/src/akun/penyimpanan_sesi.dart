import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tempat sesi JeniuzKids Sekolah disimpan agar tetap masuk sesudah halaman
/// dimuat ulang: token dari server dan profil akun (peran, nama).
/// Uji widget memakai [PenyimpananSesiMemori].
abstract interface class PenyimpananSesi {
  Future<String?> baca(String kunci);

  /// Menyimpan [nilai] di [kunci]; `null` menghapusnya.
  Future<void> tulis(String kunci, String? nilai);
}

final penyimpananSesiProvider = Provider<PenyimpananSesi>(
  (ref) => throw UnimplementedError(
    'penyimpananSesiProvider wajib di-override di main.dart atau di uji.',
  ),
);

/// Penyimpanan di `localStorage` peramban lewat `shared_preferences`.
/// Atas permintaan pengguna: isinya bisa dibaca skrip lain di origin yang
/// sama, jadi jangan pasang skrip pihak ketiga di JeniuzKids Sekolah.
final class PenyimpananSesiPeramban implements PenyimpananSesi {
  final _prefs = SharedPreferencesAsync();

  @override
  Future<String?> baca(String kunci) => _prefs.getString(kunci);

  @override
  Future<void> tulis(String kunci, String? nilai) async {
    if (nilai == null) {
      await _prefs.remove(kunci);
    } else {
      await _prefs.setString(kunci, nilai);
    }
  }
}

/// Penyimpanan di memori, untuk uji.
final class PenyimpananSesiMemori implements PenyimpananSesi {
  final Map<String, String> isi = {};

  @override
  Future<String?> baca(String kunci) async => isi[kunci];

  @override
  Future<void> tulis(String kunci, String? nilai) async {
    if (nilai == null) {
      isi.remove(kunci);
    } else {
      isi[kunci] = nilai;
    }
  }
}
