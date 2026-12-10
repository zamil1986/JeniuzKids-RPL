/// Pemutar audio soal: satu-satunya pintu ke plugin `audioplayers`, dipakai
/// Perangkat Kelas (byte dari server) dan Latihan Anak (berkas Paket Offline).
/// Uji widget mengganti [pemutarAudioProvider] dengan [PemutarAudio] palsu.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asal audio yang diputar.
sealed class SumberAudio {
  const SumberAudio();
}

final class AudioByte extends SumberAudio {
  const AudioByte(this.isi);
  final Uint8List isi;
}

final class AudioBerkas extends SumberAudio {
  const AudioBerkas(this.path);

  /// Path lengkap berkas di HP.
  final String path;
}

/// Audio tidak bisa diputar: berkas hilang atau rusak, atau pemutar HP
/// bermasalah.
class GagalMemutarAudio implements Exception {
  const GagalMemutarAudio(this.sebab);
  final Object sebab;

  @override
  String toString() => 'GagalMemutarAudio: $sebab';
}

abstract interface class PemutarAudio {
  /// Memutar [sumber] dari awal; audio yang sedang berbunyi dihentikan.
  /// Selesai saat audio mulai berbunyi, atau saat dibatalkan oleh [berhenti]
  /// atau [putar] berikutnya. Melempar [GagalMemutarAudio].
  Future<void> putar(SumberAudio sumber);

  /// Menghentikan audio, mis. saat pindah soal. Tidak pernah melempar.
  Future<void> berhenti();
}

/// Satu pemutar untuk seluruh aplikasi. Layar yang memakainya memanggil
/// [PemutarAudio.berhenti] saat pindah soal dan saat ditutup.
final pemutarAudioProvider = Provider<PemutarAudio>((ref) {
  final pemutar = _PemutarPlugin();
  ref.onDispose(() => unawaited(pemutar.tutup()));
  return pemutar;
});

class _PemutarPlugin implements PemutarAudio {
  /// Dibuat saat pertama kali memutar, agar layar tanpa audio tidak
  /// menyentuh plugin.
  AudioPlayer? _pemutar;

  /// Naik setiap permintaan baru, agar permintaan lama yang masih disiapkan
  /// tidak berbunyi.
  int _permintaan = 0;

  @override
  Future<void> putar(SumberAudio sumber) async {
    final permintaan = ++_permintaan;
    try {
      final pemutar = _pemutar ??= AudioPlayer();
      // Sumber yang sama tidak diulang dari awal tanpa dihentikan dulu.
      await pemutar.stop();
      if (permintaan != _permintaan) return;
      await pemutar.play(
        switch (sumber) {
          AudioByte(:final isi) => BytesSource(isi),
          AudioBerkas(:final path) => DeviceFileSource(path),
        },
      );
    } on Exception catch (e) {
      if (permintaan == _permintaan) throw GagalMemutarAudio(e);
    }
  }

  @override
  Future<void> berhenti() async {
    _permintaan++;
    try {
      await _pemutar?.stop();
    } on Exception {
      // Tidak ada yang perlu dihentikan bila pemutarnya sendiri gagal.
    }
  }

  Future<void> tutup() async {
    _permintaan++;
    try {
      await _pemutar?.dispose();
    } on Exception {
      // Aplikasi sedang ditutup.
    }
  }
}
