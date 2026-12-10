import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'kirim_latihan.dart' as latihan;

/// Kelompok endpoint `sinkronisasi` (PRD §5.8, §8.1). Waktu adalah jam server.
class SinkronisasiEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Wali dan Relawan TBM: kirim Antrean Tertunda. Aman dikirim ulang.
  Future<HasilSinkron> kirimLatihanBatch(Session session, BatchLatihan batch) =>
      latihan.kirimLatihanBatch(
        session,
        batch: batch,
        sekarang: DateTime.now().toUtc(),
      );
}
