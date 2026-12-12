import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'kelola_bab.dart' as kelola;
import 'paket_offline.dart' as paket;

/// Kelompok endpoint `materiPaket` (PRD §8). Peran diperiksa di setiap method
/// lewat `identitasPengguna`.
class MateriPaketEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Wali, Relawan TBM: Paket Offline (paket_offline.dart) ---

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
