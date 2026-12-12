import 'package:drift/drift.dart';

import 'basis_data.dart';

/// Riwayat PIN Profil yang salah per siswa (`pin_gagal`, PRD §5.10). Disimpan
/// di drift agar jeda tetap berlaku setelah aplikasi ditutup. Keadaannya
/// dibaca dan dihitung `PembatasPercobaan.pinProfil`.
class SimpananPinGagal {
  SimpananPinGagal(this._db);

  final JeniuzKidsOfflineDb _db;

  Future<List<DateTime>> baca(String idSiswa) async {
    final baris =
        await (_db.select(_db.pinGagal)
              ..where((p) => p.idSiswa.equals(idSiswa))
              ..orderBy([(p) => OrderingTerm(expression: p.waktu)]))
            .get();
    return [for (final b in baris) b.waktu];
  }

  /// Mengganti riwayat [idSiswa] dengan [riwayat]; daftar kosong setelah PIN
  /// benar.
  Future<void> simpan(String idSiswa, List<DateTime> riwayat) =>
      _db.transaction(() async {
        await (_db.delete(
          _db.pinGagal,
        )..where((p) => p.idSiswa.equals(idSiswa))).go();
        for (final w in riwayat) {
          await _db
              .into(_db.pinGagal)
              .insert(PinGagalCompanion.insert(idSiswa: idSiswa, waktu: w));
        }
      });
}
