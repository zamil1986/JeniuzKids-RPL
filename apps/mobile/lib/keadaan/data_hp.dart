/// Mengosongkan data server yang disalin ke HP, untuk saat seed server
/// dipulihkan (Reset Data Demo atau `bin/seed.dart`): semua id siswa, bab,
/// dan akun berganti, sehingga salinan lama tidak berlaku lagi.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'klien.dart';
import 'paket.dart';

/// Menghapus profil anak, antrean (termasuk yang tertunda), riwayat PIN
/// salah, serta Paket Offline beserta berkasnya. Alamat server dan
/// `id_perangkat` tetap.
Future<void> kosongkanDataHp(Ref ref) async {
  final db = ref.read(basisDataProvider);
  await db.transaction(() async {
    await db.delete(db.antreanLatihan).go();
    await db.delete(db.profilAnak).go();
    await db.delete(db.pinGagal).go();
  });
  await ref.read(simpananPaketProvider).hapusSemua();
}
