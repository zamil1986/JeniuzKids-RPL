/// Satu `Scope` Serverpod per peran (PRD §3, §8) dan helper otorisasi untuk
/// endpoint. Nama scope sama dengan `Peran.kode`, mis. `GURU_KELAS`.
///
/// Endpoint yang butuh login menyatakan `requireLogin => true`, lalu di awal
/// setiap method memanggil [pastikanPeran] atau [identitasPengguna] dengan
/// peran yang diizinkan. Peran yang salah menghasilkan
/// `GalatJeniuzKids ERR_UNAUTHORIZED_ROLE` (403), bukan galat bawaan
/// Serverpod, agar semua aplikasi membaca satu bentuk galat.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../galat.dart';
import '../generated/protocol.dart';

Scope scopePeran(Peran peran) => Scope(peran.kode);

/// Peran pemanggil menurut scope token, bila termasuk [diizinkan]. Hanya
/// membaca token, tanpa basis data.
Peran pastikanPeran(Session session, Set<Peran> diizinkan) {
  final scope = session.authenticated?.scopes ?? const <Scope>{};
  for (final peran in diizinkan) {
    if (scope.contains(scopePeran(peran))) return peran;
  }
  throw galatDari(KodeGalat.unauthorizedRole);
}

/// Identitas akun pemanggil dari tabel `pengguna`.
final class IdentitasPengguna {
  const IdentitasPengguna({
    required this.idPengguna,
    required this.peran,
    required this.idRombelPerangkat,
  });

  final UuidValue idPengguna;
  final Peran peran;

  /// Rombel tempat Perangkat Kelas terikat; `null` untuk peran lain.
  final UuidValue? idRombelPerangkat;
}

/// Seperti [pastikanPeran], lalu membaca baris `pengguna` pemanggil. Akun
/// yang sudah dinonaktifkan ditolak walau tokennya belum kedaluwarsa.
Future<IdentitasPengguna> identitasPengguna(
  Session session,
  Set<Peran> diizinkan,
) async {
  pastikanPeran(session, diizinkan);
  final pengguna = await Pengguna.db.findById(
    session,
    session.authenticated!.authUserId,
  );
  if (pengguna == null || !pengguna.statusAktif) {
    throw galatDari(KodeGalat.unauthorizedRole);
  }
  final peran = Peran.dariKode(pengguna.peran);
  if (!diizinkan.contains(peran)) throw galatDari(KodeGalat.unauthorizedRole);
  return IdentitasPengguna(
    idPengguna: pengguna.id!,
    peran: peran,
    idRombelPerangkat: pengguna.idRombelPerangkat,
  );
}
