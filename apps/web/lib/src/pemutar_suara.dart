import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Memutar rekaman suara soal. Suara baru menghentikan yang lama.
abstract interface class PemutarSuara {
  Future<void> putar(Uint8List isi, {required String mime});
}

final class _PemutarAudioplayers implements PemutarSuara {
  final _pemutar = AudioPlayer();

  @override
  Future<void> putar(Uint8List isi, {required String mime}) async {
    await _pemutar.stop();
    await _pemutar.play(BytesSource(isi, mimeType: mime));
  }
}

/// Pemutar dilepas, dan suaranya berhenti, saat layar pemakainya ditutup;
/// layar itu memakai `ref.watch`.
final pemutarSuaraProvider = Provider.autoDispose<PemutarSuara>((ref) {
  final pemutar = _PemutarAudioplayers();
  ref.onDispose(pemutar._pemutar.dispose);
  return pemutar;
});
