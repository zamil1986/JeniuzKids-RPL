import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'asesmen_awal.dart' as awal;
import 'pengesahan_ulang.dart' as ulang;
import 'sesi_asesmen.dart' as sesi;

/// Kelompok endpoint `asesmen` (PRD §8). Peran diperiksa di setiap method
/// lewat `identitasPengguna`; waktu adalah jam server.
class AsesmenEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Guru Kelas: asesmen awal (asesmen_awal.dart) ---

  /// Guru: semua soal diagnostik asesmen awal, termasuk kuncinya.
  Future<List<SoalDiagnostik>> soalDiagnostik(Session session) =>
      awal.soalDiagnostik(session);

  /// Guru: rekaman suara satu soal diagnostik.
  Future<ByteData> audioDiagnostik(Session session, UuidValue idSoal) =>
      awal.audioDiagnostik(session, idSoal: idSoal);

  /// Guru: menetapkan level awal siswa; status menjadi `BERLATIH`.
  /// [skorObservasiLisan] berisi kode indikator → skor 0–100.
  Future<HasilAsesmenAwal> sahkanAsesmenAwal(
    Session session, {
    required UuidValue idSiswa,
    required Map<String, double> skorObservasiLisan,
    required List<JawabanSesi> jawabanDiagnostik,
    required String idLevelDipilih,
    String? catatanPedagogis,
    required DateTime waktuMulai,
  }) => awal.sahkan(
    session,
    idSiswa: idSiswa,
    observasiLisan: skorObservasiLisan,
    jawabanDiagnostik: jawabanDiagnostik,
    levelDipilih: idLevelDipilih,
    catatanPedagogis: catatanPedagogis,
    waktuMulai: waktuMulai,
    sekarang: _sekarang(),
  );

  // --- Asesmen ulang (sesi_asesmen.dart) ---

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

  /// Guru: mengesahkan sesi `DIKIRIM` (PRD §8.2). [skorObservasiLisan]
  /// berisi kode indikator → skor 0–100 dan wajib untuk Level 1.
  Future<HasilAsesmenUlang> sahkanAsesmenUlang(
    Session session,
    UuidValue idSesi, {
    Map<String, double>? skorObservasiLisan,
    String? catatanPedagogis,
  }) => ulang.sahkan(
    session,
    idSesi: idSesi,
    observasiLisan: skorObservasiLisan,
    catatanPedagogis: catatanPedagogis,
    sekarang: _sekarang(),
  );

  DateTime _sekarang() => DateTime.now().toUtc();
}
