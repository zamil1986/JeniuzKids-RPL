/// Sinkronisasi Antrean Tertunda dari HP (PRD §5.8): otomatis saat HP
/// tersambung dan lewat tombol "Sinkronkan Sekarang".
library;

import 'dart:async';

import 'package:drift/drift.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../data/basis_data.dart';
import '../data/pengirim_sinkron.dart';
import 'jam.dart';
import 'jaringan.dart';
import 'klien.dart';
import 'profil.dart';
import 'sesi.dart';

final pengirimSinkronProvider = Provider<PengirimSinkron>(
  (ref) => PengirimSinkron(
    ref.watch(basisDataProvider),
    ref.watch(simpananProfilProvider),
  ),
);

/// `id_perangkat` HP ini, mis. `HP-7C9E6679`: dibuat acak sekali lalu
/// disimpan. Pendek agar bisa dibaca guru di "Terakhir sinkron" Dasbor Guru.
final idPerangkatProvider = Provider<String>((ref) {
  final penyimpanan = ref.watch(penyimpananProvider);
  final ada = penyimpanan.idPerangkat;
  if (ada != null) return ada;
  final baru = buatIdPerangkat(const Uuid().v4());
  unawaited(penyimpanan.simpanIdPerangkat(baru));
  return baru;
});

/// `HP-` diikuti delapan digit heksadesimal pertama [uuid], huruf besar.
String buatIdPerangkat(String uuid) =>
    'HP-${uuid.replaceAll('-', '').substring(0, 8).toUpperCase()}';

/// Jumlah Antrean Tertunda akun yang masuk, termasuk milik profil yang
/// disembunyikan karena dicabut. Percobaan `DITOLAK` tidak dihitung (K6).
final jumlahTertundaProvider = StreamProvider<int>((ref) {
  final id = ref.watch(sesiProvider.select((s) => s?.idPengguna));
  if (id == null) return Stream.value(0);
  final db = ref.watch(basisDataProvider);
  final jumlah = db.antreanLatihan.idPercobaanLokal.count();
  return (db.selectOnly(db.antreanLatihan)
        ..addColumns([jumlah])
        ..where(
          db.antreanLatihan.idPendamping.equals(id) &
              db.antreanLatihan.status.equalsValue(StatusAntrean.tertunda),
        ))
      .map((b) => b.read(jumlah) ?? 0)
      .watchSingle();
});

class KeadaanSinkron {
  const KeadaanSinkron({
    this.berjalan = false,
    this.galat,
    this.ditolakBaru = 0,
  });

  final bool berjalan;

  /// Pesan bila sinkronisasi terakhir gagal; antrean tetap di HP.
  final String? galat;

  /// Percobaan yang ditolak server dan belum diberitahukan.
  final int ditolakBaru;
}

/// Menjalankan sinkronisasi untuk akun Wali atau Relawan TBM yang masuk.
///
/// Otomatis: saat aplikasi dibuka dalam keadaan tersambung, saat HP baru
/// tersambung, dan saat percobaan baru masuk antrean ketika tersambung.
/// Kegagalan tidak diulang terus; percobaan berikutnya menunggu salah satu
/// pemicu itu atau tombol "Sinkronkan Sekarang".
class Sinkronisasi extends Notifier<KeadaanSinkron> {
  @override
  KeadaanSinkron build() {
    ref.watch(sesiProvider.select((s) => s?.idPengguna));
    ref.listen(tersambungProvider, (lama, baru) {
      if (baru.value == true && lama?.value != true) _otomatis();
    }, fireImmediately: true);
    ref.listen(jumlahTertundaProvider, (lama, baru) {
      if ((baru.value ?? 0) > (lama?.value ?? 0)) _otomatis();
    });
    return const KeadaanSinkron();
  }

  void _otomatis() {
    if (ref.read(tersambungProvider).value != true) return;
    if ((ref.read(jumlahTertundaProvider).value ?? 0) == 0) return;
    unawaited(Future.microtask(sinkronkan));
  }

  /// Mengirim semua Antrean Tertunda sekarang.
  Future<void> sinkronkan() async {
    final sesi = ref.read(sesiProvider);
    if (sesi == null ||
        !(sesi.peran == Peran.wali || sesi.peran == Peran.relawanTbm)) {
      return;
    }
    final id = sesi.idPengguna;
    bool masihAkunIni() =>
        ref.mounted && ref.read(sesiProvider)?.idPengguna == id;

    state = KeadaanSinkron(berjalan: true, ditolakBaru: state.ditolakBaru);
    String? galat;
    var ditolak = 0;
    try {
      final klien = ref.read(klienProvider);
      await ref.read(manajerTokenProvider).restore();
      final hasil = await ref
          .read(pengirimSinkronProvider)
          .kirim(
            idPendamping: id,
            idPerangkat: ref.read(idPerangkatProvider),
            kirimBatch: klien.sinkronisasi.kirimLatihanBatch,
            sekarang: ref.read(jamProvider)(),
            onProfilDihapus: (nama) {
              if (masihAkunIni()) {
                ref.read(pemberitahuanProfilProvider.notifier).umumkan(nama);
              }
            },
          );
      if (!masihAkunIni()) return;
      ditolak = hasil.ditolak;
    } on GalatJeniuzKids catch (g) {
      galat = '${g.pesan} Percobaan tetap tersimpan di HP.';
    } on Exception {
      galat =
          'Belum bisa terhubung ke server. Percobaan tetap tersimpan di '
          'HP dan akan dikirim lagi.';
    }
    if (!masihAkunIni()) return;
    state = KeadaanSinkron(
      galat: galat,
      ditolakBaru: state.ditolakBaru + ditolak,
    );
  }

  void tutupPemberitahuanDitolak() =>
      state = KeadaanSinkron(berjalan: state.berjalan, galat: state.galat);
}

final sinkronisasiProvider = NotifierProvider<Sinkronisasi, KeadaanSinkron>(
  Sinkronisasi.new,
);
