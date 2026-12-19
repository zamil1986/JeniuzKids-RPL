/// Aksi Mode Demo di JeniuzKids (PRD §4): pengalih peran dan Reset Data
/// Demo. Hanya dipanggil dari `PanelModeDemo`, yang tampil bila
/// `DEMO_MODE=true`.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'klien.dart';
import 'mode_demo.dart';
import 'data_hp.dart';
import 'sesi.dart';

/// Pesan untuk penguji yang tetap tampil di panel walau layarnya berganti,
/// mis. "data sudah dikembalikan" di layar login sesudah Reset.
class PesanDemo extends Notifier<String?> {
  @override
  String? build() => null;

  void atur(String? pesan) => state = pesan;
}

final pesanDemoProvider = NotifierProvider<PesanDemo, String?>(PesanDemo.new);

class AksiDemo {
  AksiDemo(this._ref);

  final Ref _ref;

  /// Login sungguhan ke akun seed [akun]. Sesi lama baru diganti bila login
  /// berhasil; galat dilempar sebagai [GagalMasuk].
  Future<void> masukSebagai(AkunDemo akun) async {
    await _ref.read(sesiProvider.notifier).masuk(akun.username, akun.sandi);
    _ref.read(pesanDemoProvider.notifier).atur(null);
  }

  /// Meminta server memulihkan seed, lalu mengosongkan HP ini: semua id di
  /// server berganti dan semua token mati, jadi profil, antrean, paket, dan
  /// sesi lama tidak berguna lagi. Data HP hanya dihapus bila server
  /// berhasil.
  Future<void> reset() async {
    final klien = _ref.read(klienProvider);
    await _ref.read(manajerTokenProvider).restore();
    await klien.demo.resetDataDemo();

    await kosongkanDataHp(_ref);
    await _ref.read(sesiProvider.notifier).lupakan();
    _ref
        .read(pesanDemoProvider.notifier)
        .atur(
          'Data demo sudah dikembalikan ke awal. Pilih akun untuk masuk lagi. '
          'HP dan laptop lain perlu keluar, lalu masuk lagi.',
        );
  }
}

final aksiDemoProvider = Provider<AksiDemo>(AksiDemo.new);
