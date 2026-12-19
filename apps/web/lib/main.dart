import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'aplikasi.dart';
import 'src/alamat_server.dart';

/// Alamat server Serverpod dari build, mis.
/// `flutter build web --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/`.
/// Bila kosong, server dicari di host halaman ini, port 8080 (K9, tiket 46).
const alamatServerDariBuild = String.fromEnvironment('ALAMAT_SERVER');

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final alamatServer = alamatServerWeb(
    dariBuild: alamatServerDariBuild,
    halaman: Uri.base,
  );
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
