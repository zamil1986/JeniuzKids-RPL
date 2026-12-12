import 'package:jeniuzkids_client/jeniuzkids_client.dart' show Uuid;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'basis_data.dart';

/// Menilai Percobaan Latihan offline lalu memasukkannya ke Antrean Tertunda
/// (PRD §5.3, REQ-F04, ADR-0003). Antrean hanya ditambah; statusnya diubah
/// oleh sinkronisasi.
class SimpananLatihan {
  SimpananLatihan(this._db, {String Function()? buatId})
    : _buatId = buatId ?? (() => const Uuid().v4());

  final JeniuzKidsOfflineDb _db;
  final String Function() _buatId;

  Future<PercobaanLatihan> simpan({
    required String idSiswa,
    required String idPendamping,
    required String idBab,
    required List<String?> jawaban,
    required List<String> kunci,
    required DateTime waktuKerjaAsli,
  }) async {
    final p = nilaiPercobaanLatihan(
      idPercobaanLokal: _buatId(),
      idBab: idBab,
      jawaban: jawaban,
      kunci: kunci,
      waktuKerjaAsli: waktuKerjaAsli,
    );
    await _db
        .into(_db.antreanLatihan)
        .insert(
          AntreanLatihanCompanion.insert(
            idPercobaanLokal: p.idPercobaanLokal,
            idSiswa: idSiswa,
            idBab: idBab,
            idPendamping: idPendamping,
            skor: p.skor,
            waktuKerjaAsli: p.waktuKerjaAsli,
          ),
        );
    return p;
  }
}
