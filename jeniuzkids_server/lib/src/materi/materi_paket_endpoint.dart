import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'kelola_bab.dart' as kelola;

/// Kelompok endpoint `materiPaket` (PRD §8). Peran diperiksa di setiap method
/// lewat `identitasPengguna`.
class MateriPaketEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Guru Kelas: Kelola Bab & Soal (kelola_bab.dart) ---

  /// Guru Kelas: semua bab di semua level.
  Future<List<RingkasanBab>> daftarBab(Session session) =>
      kelola.daftarBab(session);

  /// Guru Kelas: satu bab dengan semua soal dan kuncinya.
  Future<BabLengkap> detailBab(Session session, UuidValue idBab) =>
      kelola.detailBab(session, idBab: idBab);

  /// Guru Kelas: membuat atau mengganti bab bersama semua soalnya.
  Future<BabLengkap> simpanBab(
    Session session,
    IsianBab bab,
    List<IsianSoal> soal,
  ) => kelola.simpanBab(session, bab: bab, soal: soal);

  /// Guru Kelas: mengubah satu soal yang sudah ada.
  Future<BabLengkap> simpanSoal(Session session, IsianSoal soal) =>
      kelola.simpanSoal(session, soal: soal);

  /// Guru Kelas: mengunggah satu berkas; mengembalikan kunci storage-nya.
  /// [jenis] adalah `JenisBerkasSoal.kode`.
  Future<String> unggahBerkasSoal(
    Session session,
    String jenis,
    ByteData isi,
  ) => kelola.unggahBerkasSoal(session, jenis: jenis, isi: isi);

  /// Guru Kelas: isi satu berkas materi menurut kunci storage-nya.
  Future<ByteData> berkasSoal(Session session, String kunci) =>
      kelola.berkasSoal(session, kunci: kunci);
}
