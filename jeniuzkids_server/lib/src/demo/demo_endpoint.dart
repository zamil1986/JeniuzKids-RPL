import 'package:serverpod/serverpod.dart';

import 'reset_demo.dart' as demo;

/// Kelompok endpoint `demo` (PRD §4, §8). Selalu terdaftar, tetapi menolak
/// dengan `ERR_MODE_DEMO_MATI` bila `DEMO_MODE` bukan `true`.
class DemoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Pulihkan seed SD Negeri Jlarem 1. Semua token lama mati.
  Future<void> resetDataDemo(Session session) => demo.resetDataDemo(
    session,
    modeDemoAktif: demo.bacaModeDemo(),
    sekarang: DateTime.now().toUtc(),
  );
}
