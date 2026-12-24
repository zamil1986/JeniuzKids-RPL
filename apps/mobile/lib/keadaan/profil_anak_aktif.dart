/// Profil Anak yang sedang dibuka dengan PIN di HP Bersama (Layar 0), beserta
/// antrean latihannya. Antrean dan riwayat setiap profil terpisah: layar anak
/// hanya membaca lewat provider di sini.
library;

import 'dart:isolate';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../data/basis_data.dart';
import '../data/simpanan_pin_gagal.dart';
import 'klien.dart';
import 'profil.dart';
import 'sesi.dart';

/// Memeriksa PIN terhadap hash dan salt profil. PBKDF2 20.000 iterasi
/// dijalankan di isolate lain agar layar tidak macet; uji widget menggantinya
/// dengan pemanggilan langsung.
typedef PemeriksaPin =
    Future<bool> Function(String pin, String saltHex, String hashHex);

final pemeriksaPinProvider = Provider<PemeriksaPin>(
  (ref) =>
      (pin, salt, hash) => Isolate.run(
        () => verifikasiPin(pin: pin, saltHex: salt, hashHex: hash),
      ),
);

final simpananPinGagalProvider = Provider<SimpananPinGagal>(
  (ref) => SimpananPinGagal(ref.watch(basisDataProvider)),
);

/// Id siswa yang profilnya sedang terbuka; `null` berarti Layar 2
/// (pendamping). Hilang saat akun berganti atau aplikasi ditutup.
class IdProfilAktif extends Notifier<String?> {
  @override
  String? build() {
    ref.watch(sesiProvider.select((s) => s?.idPengguna));
    return null;
  }

  /// Hanya dipanggil setelah PIN profil itu benar.
  void buka(String idSiswa) => state = idSiswa;

  void tutup() => state = null;
}

final idProfilAktifProvider = NotifierProvider<IdProfilAktif, String?>(
  IdProfilAktif.new,
);

/// Profil yang sedang terbuka; `null` juga bila profil itu sudah dicabut atau
/// tidak lagi ada di HP.
final profilAktifProvider = Provider<BarisProfilAnak?>((ref) {
  final id = ref.watch(idProfilAktifProvider);
  if (id == null) return null;
  final profil = ref.watch(profilPendampingProvider).value ?? const [];
  return profil.where((p) => p.idSiswa == id).firstOrNull;
});

/// Antrean latihan milik profil yang terbuka dan akun yang masuk saja.
final antreanProfilAktifProvider = StreamProvider<List<BarisAntreanLatihan>>((
  ref,
) {
  final idPendamping = ref.watch(sesiProvider.select((s) => s?.idPengguna));
  final idSiswa = ref.watch(profilAktifProvider.select((p) => p?.idSiswa));
  if (idPendamping == null || idSiswa == null) return Stream.value(const []);
  final db = ref.watch(basisDataProvider);
  return (db.select(db.antreanLatihan)
        ..where(
          (a) =>
              a.idPendamping.equals(idPendamping) & a.idSiswa.equals(idSiswa),
        )
        ..orderBy([(a) => OrderingTerm(expression: a.waktuKerjaAsli)]))
      .watch();
});
