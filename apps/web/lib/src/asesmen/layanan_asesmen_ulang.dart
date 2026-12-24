import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../klien.dart';

/// Pintu Layar 4 ke endpoint `asesmen` bagian asesmen ulang. Galat bisnis
/// datang sebagai `GalatJeniuzKids`.
abstract interface class LayananAsesmenUlang {
  Future<TokenSesiAsesmen> buatToken(UuidValue idSiswa);

  /// Status sesi (untuk polling) dan skor per bab sementara.
  Future<TinjauanSesiAsesmen> tinjauan(UuidValue idSesi);

  /// [observasi] kosong untuk Level 2/3; [catatan] kosong = tanpa catatan.
  Future<HasilAsesmenUlang> sahkan(
    UuidValue idSesi, {
    required Map<IndikatorObservasiLisan, double> observasi,
    required String catatan,
  });
}

final class LayananAsesmenUlangServerpod implements LayananAsesmenUlang {
  const LayananAsesmenUlangServerpod(this._klien);

  final Client _klien;

  @override
  Future<TokenSesiAsesmen> buatToken(UuidValue idSiswa) =>
      _klien.asesmen.buatToken(idSiswa);

  @override
  Future<TinjauanSesiAsesmen> tinjauan(UuidValue idSesi) =>
      _klien.asesmen.tinjauanSesi(idSesi);

  @override
  Future<HasilAsesmenUlang> sahkan(
    UuidValue idSesi, {
    required Map<IndikatorObservasiLisan, double> observasi,
    required String catatan,
  }) => _klien.asesmen.sahkanAsesmenUlang(
    idSesi,
    skorObservasiLisan: observasi.isEmpty
        ? null
        : {
            for (final MapEntry(:key, :value) in observasi.entries)
              key.kode: value,
          },
    catatanPedagogis: catatan.trim().isEmpty ? null : catatan.trim(),
  );
}

final layananAsesmenUlangProvider = Provider<LayananAsesmenUlang>(
  (ref) => LayananAsesmenUlangServerpod(ref.watch(klienProvider)),
);
