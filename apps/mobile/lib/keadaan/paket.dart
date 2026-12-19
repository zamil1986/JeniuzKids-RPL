/// Paket Offline di HP dan proses unduhnya.
library;

import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:path_provider/path_provider.dart';

import '../data/basis_data.dart';
import '../data/simpanan_paket.dart';
import 'jam.dart';
import 'klien.dart';

final simpananPaketProvider = Provider<SimpananPaket>(
  (ref) => SimpananPaket(ref.watch(basisDataProvider), () async {
    final aplikasi = await getApplicationSupportDirectory();
    return Directory('${aplikasi.path}/paket');
  }),
);

/// Paket yang sudah tersimpan di HP, per level.
final paketTersimpanProvider = StreamProvider<Map<Level, BarisPaketLevel>>(
  (ref) => ref.watch(simpananPaketProvider).pantau(),
);

/// Unduhan satu level yang sedang berjalan atau baru saja gagal.
sealed class KeadaanUnduh {
  const KeadaanUnduh();
}

final class SedangMengunduh extends KeadaanUnduh {
  const SedangMengunduh({this.selesai = 0, this.total = 0});

  final int selesai;

  /// 0 selama daftar berkas belum diketahui atau paketnya tanpa berkas.
  final int total;
}

final class GagalMengunduh extends KeadaanUnduh {
  const GagalMengunduh(this.pesan);
  final String pesan;
}

/// Unduhan per level. Unduhan tetap berjalan walau layarnya ditinggalkan.
class UnduhanPaket extends Notifier<Map<Level, KeadaanUnduh>> {
  @override
  Map<Level, KeadaanUnduh> build() => const {};

  /// Mengunduh paket [level] atas nama [idSiswa]. Panggilan kedua selama
  /// level yang sama masih diunduh diabaikan.
  Future<void> mulai(Level level, String idSiswa) async {
    if (state[level] is SedangMengunduh) return;
    _atur(level, const SedangMengunduh());
    try {
      await ref.read(simpananPaketProvider).unduh(
            ref.read(klienProvider).materiPaket,
            level: level,
            idSiswa: idSiswa,
            sekarang: ref.read(jamProvider)(),
            onKemajuan: (selesai, total) =>
                _atur(level, SedangMengunduh(selesai: selesai, total: total)),
          );
      _atur(level, null);
    } on GalatJeniuzKids catch (g) {
      _atur(level, GagalMengunduh(g.pesan));
    } on FileSystemException {
      _atur(
        level,
        const GagalMengunduh(
          'Paket tidak bisa disimpan. Periksa sisa penyimpanan HP, '
          'lalu coba lagi.',
        ),
      );
    } on Exception {
      _atur(
        level,
        const GagalMengunduh(
          'Unduhan terputus. Periksa sambungan HP, lalu coba lagi.',
        ),
      );
    }
  }

  void _atur(Level level, KeadaanUnduh? keadaan) {
    if (!ref.mounted) return;
    state = {
      for (final e in state.entries)
        if (e.key != level) e.key: e.value,
      level: ?keadaan,
    };
  }
}

final unduhanPaketProvider =
    NotifierProvider<UnduhanPaket, Map<Level, KeadaanUnduh>>(UnduhanPaket.new);
