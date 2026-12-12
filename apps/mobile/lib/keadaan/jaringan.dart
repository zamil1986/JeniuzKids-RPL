/// Indikator Online/Offline. Hotspot tanpa internet tetap dilaporkan
/// tersambung, jadi keberhasilan sinkronisasi diukur dari panggilan server,
/// bukan dari sini.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `true` bila HP tersambung ke jaringan apa pun. Galat plugin dibaca sebagai
/// offline. Uji mengganti provider ini dengan `Stream.value(...)`.
final tersambungProvider = StreamProvider<bool>((ref) async* {
  final jaringan = Connectivity();
  bool ada(List<ConnectivityResult> r) =>
      r.any((x) => x != ConnectivityResult.none);
  yield ada(await jaringan.checkConnectivity());
  yield* jaringan.onConnectivityChanged.map(ada);
});
