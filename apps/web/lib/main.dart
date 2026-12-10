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
  WidgetsFlutterBinding.ensureInitialized();
  final penyimpanan = PenyimpananSesiPeramban();
  final layananAkun = LayananAkunServerpod(alamatServer, penyimpanan);
  runApp(
    ProviderScope(
      overrides: [
        penyimpananSesiProvider.overrideWithValue(penyimpanan),
        layananAkunProvider.overrideWithValue(layananAkun),
        klienProvider.overrideWithValue(layananAkun.klien),
      ],
      child: const AplikasiSekolah(),
    ),
  );
}
