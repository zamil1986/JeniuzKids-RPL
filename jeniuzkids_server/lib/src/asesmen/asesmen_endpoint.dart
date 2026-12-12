import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'sesi_asesmen.dart' as sesi;

/// Kelompok endpoint `asesmen` (PRD §8). Peran diperiksa di setiap method
/// lewat `identitasPengguna`; waktu adalah jam server.
class AsesmenEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Guru: Token Sesi Asesmen untuk siswa `SIAP_ASESMEN_ULANG`.
  Future<TokenSesiAsesmen> buatToken(Session session, UuidValue idSiswa) =>
      sesi.buatToken(session, idSiswa: idSiswa, sekarang: _sekarang());

  /// Perangkat Kelas: tukar token dengan soal, tanpa kunci jawaban.
  Future<SesiAsesmenMasuk> masukSesi(Session session, String token) =>
      sesi.masukSesi(session, token: token, sekarang: _sekarang());

  /// Perangkat Kelas: berkas audio satu soal di sesi yang sedang dikerjakan.
  Future<ByteData> audioSoal(
    Session session,
    UuidValue idSesi,
    UuidValue idSoal,
  ) => sesi.audioSoal(session, idSesi: idSesi, idSoal: idSoal);

  /// Perangkat Kelas: kirim jawaban; status sesi menjadi `DIKIRIM`.
  Future<void> kirimJawaban(
    Session session,
    UuidValue idSesi,
    List<JawabanSesi> jawaban,
  ) => sesi.kirimJawaban(
    session,
    idSesi: idSesi,
    jawaban: jawaban,
    sekarang: _sekarang(),
  );

  /// Guru: status sesi dan skor per bab sementara.
  Future<TinjauanSesiAsesmen> tinjauanSesi(Session session, UuidValue idSesi) =>
      sesi.tinjauanSesi(session, idSesi: idSesi, sekarang: _sekarang());

  DateTime _sekarang() => DateTime.now().toUtc();
}
