/// Pengiriman Antrean Tertunda ke `sinkronisasi.kirimLatihanBatch`
/// (PRD §5.8, §8.1, ADR-0003).
library;

import 'package:drift/drift.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'basis_data.dart';
import 'simpanan_profil.dart';

/// Satu panggilan `sinkronisasi.kirimLatihanBatch`. Uji menggantinya dengan
/// server palsu.
typedef KirimBatch = Future<HasilSinkron> Function(BatchLatihan batch);

/// Ringkasan satu sinkronisasi yang selesai.
class HasilKirimSinkron {
  const HasilKirimSinkron({required this.diterima, required this.ditolak});

  /// Percobaan yang di-ack server pada sinkronisasi ini.
  final int diterima;

  /// Percobaan yang ditolak server; tidak akan dikirim lagi (K6).
  final int ditolak;
}

/// Menerima nama panggilan profil yang dihapus karena `profil_dicabut` dan
/// belum pernah diumumkan.
typedef UmumkanProfilDihapus = void Function(List<String> nama);

/// Mengirim Antrean Tertunda milik satu akun per batch, lalu menerapkan
/// jawabannya ke HP.
///
/// Status percobaan baru berubah setelah respons server diterima. Bila
/// jaringan putus di tengah jalan, batch yang belum dijawab tetap
/// `TERTUNDA` dan dikirim ulang dengan UUID yang sama; server tidak
/// menyisipkannya dua kali (ADR-0003).
class PengirimSinkron {
  PengirimSinkron(this._db, this._profil, {this.ukuranBatch = 100});

  final JeniuzKidsOfflineDb _db;
  final SimpananProfil _profil;

  /// Jumlah percobaan per panggilan. Satu percobaan sekitar 250 byte JSON,
  /// jauh di bawah batas body server 512 KB.
  final int ukuranBatch;

  Future<HasilKirimSinkron>? _berjalan;

  /// Mengirim semua Antrean Tertunda akun [idPendamping], termasuk milik
  /// profil yang sudah disembunyikan karena dicabut. Panggilan saat
  /// sinkronisasi lain masih berjalan mendapat hasil yang sama, sehingga
  /// tidak ada dua sinkronisasi serentak. Galat jaringan dilempar ulang
  /// setelah batch yang sudah dijawab diterapkan. Nama profil yang dihapus
  /// karena `profil_dicabut` diberikan ke [onProfilDihapus], juga saat
  /// sinkronisasi gagal di tengah jalan.
  Future<HasilKirimSinkron> kirim({
    required String idPendamping,
    required String idPerangkat,
    required KirimBatch kirimBatch,
    required DateTime sekarang,
    required UmumkanProfilDihapus onProfilDihapus,
  }) {
    final berjalan = _berjalan;
    if (berjalan != null) return berjalan;
    final baru = _kirim(
      idPendamping,
      idPerangkat,
      kirimBatch,
      sekarang,
      onProfilDihapus,
    );
    _berjalan = baru;
    return baru.whenComplete(() => _berjalan = null);
  }

  Future<HasilKirimSinkron> _kirim(
    String idPendamping,
    String idPerangkat,
    KirimBatch kirimBatch,
    DateTime sekarang,
    UmumkanProfilDihapus onProfilDihapus,
  ) async {
    var diterima = 0;
    var ditolak = 0;
    final dicabut = <String>{};
    final sudahDikirim = <String>{};
    try {
      while (true) {
        final batch =
            await (_db.select(_db.antreanLatihan)
                  ..where(
                    (a) =>
                        a.idPendamping.equals(idPendamping) &
                        a.status.equalsValue(StatusAntrean.tertunda) &
                        a.idPercobaanLokal.isNotIn(sudahDikirim),
                  )
                  ..orderBy([(a) => OrderingTerm(expression: a.waktuKerjaAsli)])
                  ..limit(ukuranBatch))
                .get();
        if (batch.isEmpty) break;
        sudahDikirim.addAll(batch.map((a) => a.idPercobaanLokal));

        final hasil = await kirimBatch(
          BatchLatihan(
            idPerangkat: idPerangkat,
            antreanPercobaan: [
              for (final a in batch)
                PercobaanKirim(
                  idPercobaanLokal: UuidValue.fromString(a.idPercobaanLokal),
                  idSiswa: UuidValue.fromString(a.idSiswa),
                  idBab: UuidValue.fromString(a.idBab),
                  skorLatihan: a.skor,
                  // Drift membaca waktu sebagai waktu lokal.
                  waktuKerjaAsli: a.waktuKerjaAsli.toUtc(),
                ),
            ],
          ),
        );
        final (ack, tolak) = await _terapkan(idPendamping, hasil, sekarang);
        diterima += ack;
        ditolak += tolak;
        dicabut.addAll(hasil.profilDicabut.map((s) => s.toString()));
      }
    } on Object {
      // Kirim ulang tidak melaporkan lagi pencabutan dari batch yang sudah
      // dijawab, karena itemnya sudah di-ack. Profil tanpa Antrean Tertunda
      // dihapus sekarang; yang masih punya dilaporkan lagi saat kirim ulang.
      await _hapusProfil(
        idPendamping,
        dicabut,
        onProfilDihapus,
        hanyaTanpaTertunda: true,
      );
      rethrow;
    }

    // Profil dan antreannya dihapus hanya setelah semua jawaban diterapkan.
    await _hapusProfil(idPendamping, dicabut, onProfilDihapus);
    return HasilKirimSinkron(diterima: diterima, ditolak: ditolak);
  }

  Future<void> _hapusProfil(
    String idPendamping,
    Set<String> dicabut,
    UmumkanProfilDihapus onProfilDihapus, {
    bool hanyaTanpaTertunda = false,
  }) async {
    final profilDihapus = <String>[];
    for (final idSiswa in dicabut) {
      if (hanyaTanpaTertunda && await _adaTertunda(idPendamping, idSiswa)) {
        continue;
      }
      final nama = await _profil.hapus(idPendamping, idSiswa);
      if (nama != null) profilDihapus.add(nama);
    }
    if (profilDihapus.isNotEmpty) onProfilDihapus(profilDihapus);
  }

  Future<bool> _adaTertunda(String idPendamping, String idSiswa) async {
    final baris =
        await (_db.select(_db.antreanLatihan)
              ..where(
                (a) =>
                    a.idPendamping.equals(idPendamping) &
                    a.idSiswa.equals(idSiswa) &
                    a.status.equalsValue(StatusAntrean.tertunda),
              )
              ..limit(1))
            .get();
    return baris.isNotEmpty;
  }

  /// Menandai ack dan penolakan, lalu menyalin ringkasan siswa ke profil.
  Future<(int, int)> _terapkan(
    String idPendamping,
    HasilSinkron hasil,
    DateTime sekarang,
  ) => _db.transaction(() async {
    final ack = [for (final id in hasil.ackIds) id.toString()];
    final diterima =
        await (_db.update(_db.antreanLatihan)..where(
              (a) =>
                  a.idPendamping.equals(idPendamping) &
                  a.idPercobaanLokal.isIn(ack) &
                  a.status.equalsValue(StatusAntrean.tertunda),
            ))
            .write(
              const AntreanLatihanCompanion(
                status: Value(StatusAntrean.diterima),
              ),
            );

    var ditolak = 0;
    for (final t in hasil.ditolak) {
      ditolak +=
          await (_db.update(_db.antreanLatihan)..where(
                (a) =>
                    a.idPendamping.equals(idPendamping) &
                    a.idPercobaanLokal.equals(t.idPercobaanLokal.toString()) &
                    a.status.equalsValue(StatusAntrean.tertunda),
              ))
              .write(
                AntreanLatihanCompanion(
                  status: const Value(StatusAntrean.ditolak),
                  kodeTolak: Value(t.kode),
                ),
              );
    }

    for (final r in hasil.ringkasanSiswa) {
      await (_db.update(_db.profilAnak)..where(
            (p) =>
                p.idPendamping.equals(idPendamping) &
                p.idSiswa.equals(r.idSiswa.toString()),
          ))
          .write(
            ProfilAnakCompanion(
              levelAktif: Value(switch (r.idLevelAktif) {
                null => null,
                final kode => Level.dariKode(kode),
              }),
              statusBelajar: Value(StatusBelajar.dariKode(r.statusBelajar)),
              persentaseProgres: Value(r.persentaseProgres),
              statusBab: Value(r.statusBab),
              lastSyncedAt: Value(sekarang),
            ),
          );
    }
    return (diterima, ditolak);
  });
}
