/// Mode Demo (PRD §4): hanya aktif bila aplikasi dibangun dengan
/// `--dart-define=DEMO_MODE=true` (CLAUDE.md).
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

/// `true` bila kontrol Mode Demo boleh tampil. Uji menggantinya.
final modeDemoProvider = Provider<bool>(
  (ref) => const bool.fromEnvironment('DEMO_MODE'),
);

/// Toggle Offline Mode Demo: menyimulasikan mode pesawat. Selama menyala,
/// [KlienPemutus] menolak semua panggilan server. Tidak disimpan: aplikasi
/// yang dibuka ulang kembali online.
class OfflineDemo extends Notifier<bool> {
  @override
  bool build() => false;

  void atur(bool offline) {
    if (ref.read(modeDemoProvider)) state = offline;
  }
}

final offlineDemoProvider = NotifierProvider<OfflineDemo, bool>(
  OfflineDemo.new,
);

/// Klien HTTP yang memutus semua permintaan selama [terputus] bernilai
/// `true`, sehingga aplikasi mengalami galat jaringan seperti di mode
/// pesawat.
class KlienPemutus extends http.BaseClient {
  KlienPemutus(this._dalam, this._terputus);

  final http.Client _dalam;
  final bool Function() _terputus;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (_terputus()) {
      throw http.ClientException(
        'Mode Offline demo: panggilan server diputus.',
        request.url,
      );
    }
    return _dalam.send(request);
  }

  /// Tidak menutup klien di dalamnya: pemiliknya `httpServerProvider`, dan
  /// klien Serverpod lama menutup klien HTTP-nya setiap kali alamat server
  /// diganti.
  @override
  void close() {}
}

/// Akun seed SD Negeri Jlarem 1 untuk pengalih peran (PRD §10). Pengalih
/// selalu login sungguhan, sehingga RBAC server tetap teruji.
typedef AkunDemo = ({Peran peran, String label, String username, String sandi});

const akunDemoHp = <AkunDemo>[
  (
    peran: Peran.wali,
    label: 'Wali',
    username: 'wali_slamet',
    sandi: 'Wali123!',
  ),
  (
    peran: Peran.relawanTbm,
    label: 'Relawan TBM',
    username: 'relawan_tbm',
    sandi: 'Tbm1234!',
  ),
  (
    peran: Peran.perangkatKelas,
    label: 'Perangkat Kelas',
    username: 'perangkat_3a',
    sandi: 'Kelas3A!',
  ),
];
