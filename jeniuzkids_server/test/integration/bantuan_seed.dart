import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Pembantu test yang memakai seed Jlarem (PRD §10). Panggil
/// `pulihkanSeedJlarem` di `setUp` dan `pasangLayananAuthUji` di `setUpAll`.
final class BantuanSeed {
  BantuanSeed(this._sessionBuilder, this._endpoints);

  final TestSessionBuilder _sessionBuilder;
  final TestEndpoints _endpoints;

  /// Login sungguhan lewat `akun.login`, lalu sesi dengan identitas dari
  /// token JWT-nya.
  Future<TestSessionBuilder> sebagai(String username, String sandi) async {
    final hasil = await _endpoints.akun.login(_sessionBuilder, username, sandi);
    final info = await AuthServices.instance.tokenManager.validateToken(
      _sessionBuilder.build(),
      hasil.token.token,
    );
    return _sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        info!.userIdentifier,
        info.scopes,
      ),
    );
  }

  /// Guru Kelas yang memegang I-A dan III-A.
  Future<TestSessionBuilder> guru() => sebagai('guru_jlarem1', 'Guru123!');

  /// Wali Budi dan Siti.
  Future<TestSessionBuilder> wali() => sebagai('wali_slamet', 'Wali123!');

  /// Relawan TBM; binaannya Budi dan Citra.
  Future<TestSessionBuilder> relawan() => sebagai('relawan_tbm', 'Tbm1234!');

  Future<TestSessionBuilder> kepsek() =>
      sebagai('kepsek_jlarem1', 'Kepsek123!');

  /// Perangkat Kelas rombel III-A.
  Future<TestSessionBuilder> perangkat3A() =>
      sebagai('perangkat_3a', 'Kelas3A!');
}

/// Siswa seed menurut nama panggilan, mis. `Budi`.
Future<Siswa> siswaSeed(Session session, String namaPanggilan) async =>
    (await Siswa.db.findFirstRow(
      session,
      where: (t) => t.namaPanggilan.equals(namaPanggilan),
    ))!;

/// Cocok bila yang diuji melempar `GalatJeniuzKids` dengan [kode] dan
/// [kategori] ini.
Matcher melemparGalat(String kode, int kategori) => throwsA(
  isA<GalatJeniuzKids>()
      .having((g) => g.kode, 'kode', kode)
      .having((g) => g.kategori, 'kategori', kategori),
);
