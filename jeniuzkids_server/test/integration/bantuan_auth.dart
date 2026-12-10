import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

/// Memasang layanan auth (JWT) dengan kunci khusus test. `withServerpod` tidak
/// menjalankan `run()` di `server.dart`, jadi test yang memakai akun.login
/// memanggil ini di `setUpAll`.
void pasangLayananAuthUji() {
  AuthServices.set(
    tokenManagerBuilders: [
      JwtConfig(
        refreshTokenHashPepper: 'pepper-khusus-test-bukan-rahasia',
        algorithm: JwtAlgorithm.hmacSha512(
          SecretKey('kunci-hmac-khusus-test-bukan-rahasia'),
        ),
      ),
    ],
  );
}
