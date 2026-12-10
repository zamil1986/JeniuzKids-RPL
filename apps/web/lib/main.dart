import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'aplikasi.dart';

/// Alamat server Serverpod. Ganti saat build:
/// `flutter build web --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/`.
const alamatServer = String.fromEnvironment(
  'ALAMAT_SERVER',
  defaultValue: 'http://localhost:8080/',
);

void main() {
  runApp(
    ProviderScope(
      overrides: [
        layananAkunProvider.overrideWithValue(
          LayananAkunServerpod(alamatServer),
        ),
      ],
      child: const AplikasiSekolah(),
    ),
  );
}
