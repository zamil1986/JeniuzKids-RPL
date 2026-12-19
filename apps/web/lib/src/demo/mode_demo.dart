/// Mode Demo JeniuzKids Sekolah (PRD §4): hanya aktif bila halaman dibangun
/// dengan `--dart-define=DEMO_MODE=true` (CLAUDE.md). Server tetap menolak
/// Reset sendiri bila `DEMO_MODE` di server bukan `true`.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../klien.dart';

/// `true` bila kontrol Mode Demo boleh tampil. Uji menggantinya.
final modeDemoProvider = Provider<bool>(
  (ref) => const bool.fromEnvironment('DEMO_MODE'),
);

/// Pintu ke `demo.resetDataDemo`. Uji menggantinya dengan layanan palsu.
abstract interface class LayananDemo {
  /// Memulihkan seed SD Negeri Jlarem 1. Semua token lama mati.
  Future<void> resetDataDemo();
}

final class LayananDemoServerpod implements LayananDemo {
  LayananDemoServerpod(this._klien);

  final Client _klien;

  @override
  Future<void> resetDataDemo() => _klien.demo.resetDataDemo();
}

final layananDemoProvider = Provider<LayananDemo>(
  (ref) => LayananDemoServerpod(ref.watch(klienProvider)),
);

/// Akun seed untuk pengalih peran (PRD §10). Pengalih selalu login
/// sungguhan, sehingga RBAC server tetap teruji.
typedef AkunDemo = ({Peran peran, String label, String username, String sandi});

const akunDemoSekolah = <AkunDemo>[
  (
    peran: Peran.guruKelas,
    label: 'Guru Kelas',
    username: 'guru_jlarem1',
    sandi: 'Guru123!',
  ),
  (
    peran: Peran.kepalaSekolah,
    label: 'Kepala Sekolah',
    username: 'kepsek_jlarem1',
    sandi: 'Kepsek123!',
  ),
];

/// Pesan untuk penguji yang tetap tampil walau layarnya berganti, mis.
/// "data sudah dikembalikan" di layar login sesudah Reset.
class PesanDemo extends Notifier<String?> {
  @override
  String? build() => null;

  void atur(String? pesan) => state = pesan;
}

final pesanDemoProvider = NotifierProvider<PesanDemo, String?>(PesanDemo.new);
