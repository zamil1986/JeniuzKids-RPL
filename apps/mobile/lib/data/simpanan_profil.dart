import 'package:drift/drift.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'basis_data.dart';

/// Profil Anak di HP, terpisah per akun pendamping.
class SimpananProfil {
  SimpananProfil(this._db);

  final JeniuzKidsOfflineDb _db;

  /// Profil yang boleh dilihat [idPendamping], urut nama panggilan. Profil
  /// yang sudah dicabut tidak termasuk.
  Stream<List<BarisProfilAnak>> pantau(String idPendamping) =>
      (_db.select(_db.profilAnak)
            ..where(
              (p) =>
                  p.idPendamping.equals(idPendamping) & p.dicabutPada.isNull(),
            )
            ..orderBy([(p) => OrderingTerm(expression: p.namaPanggilan)]))
          .watch();

  /// Menerapkan hasil `materiPaket.profilAnakPerangkat()` untuk akun
  /// [idPendamping] dan mengembalikan nama panggilan profil yang baru saja
  /// dicabut, untuk pemberitahuan netral (PRD §5.8).
  ///
  /// Profil yang tidak ada di [profil] dihapus beserta antreannya, kecuali
  /// bila masih punya Antrean Tertunda: profil itu disembunyikan
  /// (`dicabut_pada`) dan percobaannya menunggu jawaban server, karena
  /// percobaan TBM sebelum izin dicabut masih diterima (ADR-0003).
  Future<List<String>> terapkanDariServer({
    required String idPendamping,
    required List<ProfilAnakPerangkat> profil,
    required DateTime sekarang,
  }) =>
      _db.transaction(() async {
        final idBerhak = {for (final p in profil) p.idSiswa.toString()};
        final lama = await (_db.select(_db.profilAnak)
              ..where((p) => p.idPendamping.equals(idPendamping)))
            .get();

        final baruDicabut = <String>[];
        for (final p in lama) {
          if (idBerhak.contains(p.idSiswa)) continue;
          if (p.dicabutPada == null) baruDicabut.add(p.namaPanggilan);
          if (await _adaTertunda(idPendamping, p.idSiswa)) {
            await (_db.update(_db.profilAnak)
                  ..where(
                    (b) =>
                        b.idPendamping.equals(idPendamping) &
                        b.idSiswa.equals(p.idSiswa) &
                        b.dicabutPada.isNull(),
                  ))
                .write(ProfilAnakCompanion(dicabutPada: Value(sekarang)));
          } else {
            await hapus(idPendamping, p.idSiswa);
          }
        }

        for (final p in profil) {
          await _db.into(_db.profilAnak).insertOnConflictUpdate(
                ProfilAnakCompanion.insert(
                  idPendamping: idPendamping,
                  idSiswa: p.idSiswa.toString(),
                  namaPanggilan: p.namaPanggilan,
                  namaRombel: p.namaRombel,
                  levelAktif: Value(
                    switch (p.idLevelAktif) {
                      null => null,
                      final kode => Level.dariKode(kode),
                    },
                  ),
                  statusBelajar: StatusBelajar.dariKode(p.statusBelajar),
                  persentaseProgres: p.persentaseProgres,
                  pinHash: p.pinHash,
                  pinSalt: p.pinSalt,
                  statusPersetujuan:
                      StatusPersetujuan.dariKode(p.statusPersetujuan),
                  izinBerbagiTbm: p.izinBerbagiTbm,
                  statusBab: p.statusBab,
                  ukuranPaketKb: Value(p.ukuranPaketKb),
                  lastSyncedAt: Value(sekarang),
                  dicabutPada: const Value(null),
                ),
              );
        }
        return baruDicabut;
      });

  /// Menyalin hasil `rombelPdp.simpanPersetujuanWali` ke profil
  /// [PersetujuanSiswa.idSiswa] milik akun [idPendamping].
  Future<void> simpanPersetujuan(
    String idPendamping,
    PersetujuanSiswa persetujuan,
  ) =>
      (_db.update(_db.profilAnak)
            ..where(
              (p) =>
                  p.idPendamping.equals(idPendamping) &
                  p.idSiswa.equals(persetujuan.idSiswa.toString()),
            ))
          .write(
        ProfilAnakCompanion(
          statusPersetujuan: Value(
            StatusPersetujuan.dariKode(persetujuan.statusPersetujuan),
          ),
          izinBerbagiTbm: Value(persetujuan.izinBerbagiTbm),
        ),
      );

  /// Menghapus profil [idSiswa] milik akun [idPendamping] beserta seluruh
  /// antreannya, termasuk yang masih tertunda. Saat sinkron, panggil hanya
  /// setelah jawaban server untuk antrean itu diterapkan (PRD §5.8).
  ///
  /// Mengembalikan nama panggilan bila pencabutannya belum diumumkan.
  Future<String?> hapus(String idPendamping, String idSiswa) =>
      _db.transaction(() async {
        final dihapus = await (_db.delete(_db.profilAnak)
              ..where(
                (p) =>
                    p.idPendamping.equals(idPendamping) &
                    p.idSiswa.equals(idSiswa),
              ))
            .goAndReturn();
        await (_db.delete(_db.antreanLatihan)
              ..where(
                (a) =>
                    a.idPendamping.equals(idPendamping) &
                    a.idSiswa.equals(idSiswa),
              ))
            .go();
        final profil = dihapus.firstOrNull;
        return profil?.dicabutPada == null ? profil?.namaPanggilan : null;
      });

  Future<bool> _adaTertunda(String idPendamping, String idSiswa) async {
    final baris = await (_db.select(_db.antreanLatihan)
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
}
