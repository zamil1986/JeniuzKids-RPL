import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'akun.dart' as akun;

/// `akun.login(username, kataSandi)` untuk semua akun (PRD §8).
class AkunEndpoint extends Endpoint {
  Future<HasilLogin> login(
    Session session,
    String username,
    String kataSandi,
  ) => akun.login(
    session,
    username: username,
    kataSandi: kataSandi,
    sekarang: DateTime.now().toUtc(),
  );
}
