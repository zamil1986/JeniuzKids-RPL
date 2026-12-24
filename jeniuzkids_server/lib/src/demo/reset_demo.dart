/// Mode Demo (PRD §4): `demo.resetDataDemo` memulihkan seed SD Negeri
/// Jlarem 1. Hanya berjalan bila server dinyalakan dengan `DEMO_MODE=true`
/// (CLAUDE.md); selain itu ditolak `ERR_MODE_DEMO_MATI` (403).
library;

import 'dart:io';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/peran.dart';
import '../galat.dart';
import '../seed/seed_jlarem.dart';

/// `true` hanya bila [lingkungan] memuat `DEMO_MODE=true` persis.
bool modeDemoDariLingkungan(Map<String, String> lingkungan) =>
    lingkungan['DEMO_MODE'] == 'true';

/// Membaca flag dari variabel lingkungan proses server.
bool bacaModeDemoBawaan() => modeDemoDariLingkungan(Platform.environment);

/// Sumber flag Mode Demo. Hanya uji yang menggantinya.
bool Function() bacaModeDemo = bacaModeDemoBawaan;

/// Semua peran boleh me-reset saat Mode Demo hidup (PRD §8).
final _semuaPeran = Peran.values.toSet();

/// Mengosongkan seluruh data, termasuk akun auth dan Jejak Perubahan, lalu
/// mengisi ulang seed. Semua id berganti dan semua token lama mati, jadi
/// setiap aplikasi harus login ulang.
Future<void> resetDataDemo(
  Session session, {
  required bool modeDemoAktif,
  required DateTime sekarang,
}) async {
  if (!modeDemoAktif) throw galatDari(KodeGalat.modeDemoMati);
  await identitasPengguna(session, _semuaPeran);
  await pulihkanSeedJlarem(session, sekarang: sekarang);
}
