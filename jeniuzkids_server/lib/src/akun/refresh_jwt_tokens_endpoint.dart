import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as core;

/// Endpoint bawaan modul auth untuk memperbarui token JWT yang kedaluwarsa
/// (token akses berlaku 10 menit, token refresh 14 hari).
class RefreshJwtTokensEndpoint extends core.RefreshJwtTokensEndpoint {}
