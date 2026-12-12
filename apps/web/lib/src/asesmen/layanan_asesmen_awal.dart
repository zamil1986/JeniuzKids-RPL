import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../klien.dart';

/// Pintu Layar 4 ke endpoint `asesmen` bagian asesmen awal. Galat bisnis
/// datang sebagai `GalatJeniuzKids`.
abstract interface class LayananAsesmenAwal {
  Future<List<SoalDiagnostik>> soalDiagnostik();

  Future<Uint8List> audioDiagnostik(UuidValue idSoal);

  /// [jawaban] berisi id soal → A, B, atau C; soal yang tidak ada di sana
  /// dinilai salah.
  Future<HasilAsesmenAwal> sahkan({
    required UuidValue idSiswa,
    required Map<IndikatorObservasiLisan, double> observasi,
    required Map<UuidValue, String> jawaban,
    required Level level,
    required String catatan,
    required DateTime waktuMulai,
  });
}

final class LayananAsesmenAwalServerpod implements LayananAsesmenAwal {
  const LayananAsesmenAwalServerpod(this._klien);

  final Client _klien;

  @override
  Future<List<SoalDiagnostik>> soalDiagnostik() =>
      _klien.asesmen.soalDiagnostik();

  @override
  Future<Uint8List> audioDiagnostik(UuidValue idSoal) async =>
      Uint8List.sublistView(await _klien.asesmen.audioDiagnostik(idSoal));

  @override
  Future<HasilAsesmenAwal> sahkan({
    required UuidValue idSiswa,
    required Map<IndikatorObservasiLisan, double> observasi,
    required Map<UuidValue, String> jawaban,
    required Level level,
    required String catatan,
    required DateTime waktuMulai,
  }) => _klien.asesmen.sahkanAsesmenAwal(
    idSiswa: idSiswa,
    skorObservasiLisan: {
      for (final MapEntry(:key, :value) in observasi.entries) key.kode: value,
    },
    jawabanDiagnostik: [
      for (final MapEntry(:key, :value) in jawaban.entries)
        JawabanSesi(idSoal: key, jawaban: value),
    ],
    idLevelDipilih: level.kode,
    catatanPedagogis: catatan.trim().isEmpty ? null : catatan.trim(),
    waktuMulai: waktuMulai,
  );
}

final layananAsesmenAwalProvider = Provider<LayananAsesmenAwal>(
  (ref) => LayananAsesmenAwalServerpod(ref.watch(klienProvider)),
);

/// Galat ditampilkan dengan tombol "Coba lagi", jadi percobaan ulang otomatis
/// Riverpod dimatikan.
final soalDiagnostikProvider = FutureProvider.autoDispose<List<SoalDiagnostik>>(
  (ref) => ref.watch(layananAsesmenAwalProvider).soalDiagnostik(),
  retry: (_, _) => null,
);
