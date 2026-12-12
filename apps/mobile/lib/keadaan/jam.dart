import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Waktu sekarang (UTC) untuk aturan domain yang menerima waktu sebagai
/// argumen. Uji menggantinya agar jeda bisa dimajukan.
final jamProvider = Provider<DateTime Function()>(
  (ref) => () => DateTime.now().toUtc(),
);
