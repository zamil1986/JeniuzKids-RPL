import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'paket_offline.dart' as paket;

/// Kelompok endpoint `materiPaket` (PRD §8). Peran diperiksa di setiap method
/// lewat `identitasPengguna`.
class MateriPaketEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Wali, Relawan TBM: Profil Anak yang berhak di HP ini.
  Future<List<ProfilAnakPerangkat>> profilAnakPerangkat(Session session) =>
      paket.profilAnakPerangkat(session);

  /// Wali, Relawan TBM: bab dan soal latihan satu level.
  Future<PaketOffline> paketOffline(
    Session session,
    String idLevel,
    UuidValue idSiswa,
  ) => paket.paketOffline(session, idLevel: idLevel, idSiswa: idSiswa);

  /// Wali, Relawan TBM: berkas audio satu soal latihan.
  Future<ByteData> audioSoal(
    Session session,
    UuidValue idSiswa,
    UuidValue idSoal,
  ) => paket.audioSoal(session, idSiswa: idSiswa, idSoal: idSoal);

  /// Wali, Relawan TBM: berkas ilustrasi satu soal latihan.
  Future<ByteData> ilustrasiSoal(
    Session session,
    UuidValue idSiswa,
    UuidValue idSoal,
  ) => paket.ilustrasiSoal(session, idSiswa: idSiswa, idSoal: idSoal);
}
