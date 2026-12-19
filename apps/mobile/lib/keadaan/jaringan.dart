/// Indikator Online/Offline. Hotspot tanpa internet tetap dilaporkan
/// tersambung, jadi keberhasilan sinkronisasi diukur dari panggilan server,
/// bukan dari sini.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mode_demo.dart';

/// `true` bila HP tersambung ke jaringan apa pun, menurut connectivity_plus.
/// Galat plugin dibaca sebagai offline.
final jaringanPerangkatProvider = StreamProvider<bool>((ref) async* {
  final jaringan = Connectivity();
  bool ada(List<ConnectivityResult> r) =>
      r.any((x) => x != ConnectivityResult.none);
  yield ada(await jaringan.checkConnectivity());
  yield* jaringan.onConnectivityChanged.map(ada);
});

/// Online/Offline yang dipakai aplikasi: jaringan HP, kecuali toggle Offline
/// Mode Demo sedang menyala. Uji mengganti provider ini dengan
/// `Stream.value(...)`.
final tersambungProvider = StreamProvider<bool>((ref) async* {
  if (ref.watch(offlineDemoProvider)) {
    yield false;
    return;
  }
  final jaringan = ref.watch(jaringanPerangkatProvider);
  if (jaringan.hasError) {
    yield false;
  } else if (jaringan.value case final tersambung?) {
    yield tersambung;
  }
});
