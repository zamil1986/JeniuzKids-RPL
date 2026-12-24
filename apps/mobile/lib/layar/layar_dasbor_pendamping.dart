import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/profil.dart';
import '../keadaan/sesi.dart';
import 'dasbor/banner_sinkron.dart';
import 'dasbor/daftar_bab.dart';
import 'dasbor/kartu_paket.dart';
import 'dasbor/kartu_rapor.dart';
import 'dasbor/panel_persetujuan.dart';
import 'dasbor/pemberitahuan_profil.dart';
import 'dasbor/pemilih_profil.dart';
import 'dasbor/tombol_ganti_profil.dart';
import 'panel_mode_demo.dart';

/// Layar 2: Dasbor Wali & Relawan TBM, berupa daftar kartu. Setiap bagian
/// adalah widget sendiri di `layar/dasbor/` yang membaca provider-nya
/// sendiri; bagian tanpa isi mengembalikan `SizedBox.shrink()`.
class LayarDasborPendamping extends ConsumerWidget {
  const LayarDasborPendamping({super.key});

  /// Urutan bagian mengikuti PRD §9 Layar 2. Tambahkan bagian baru di sini.
  static const _bagian = <Widget>[
    PanelModeDemo(),
    KartuPemberitahuanProfil(),
    BannerSinkron(),
    _KeadaanProfil(),
    TombolGantiProfil(),
    PemilihProfil(),
    PanelPersetujuan(),
    DaftarKartuPaket(),
    DaftarBab(),
    KartuRapor(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesi = ref.watch(sesiProvider);
    final pembaruan = ref.watch(pembaruanProfilProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dasbor Pendamping'),
        actions: [
          TextButton.icon(
            onPressed: () => ref.read(sesiProvider.notifier).keluar(),
            icon: const Icon(IkonJeniuzKids.keluar),
            label: const Text('Keluar'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Ruang.r4),
        children: [
          Text(
            'Halo, ${sesi?.namaLengkap ?? ''}.',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: pembaruan == KeadaanPembaruan.berjalan
                  ? null
                  : ref.read(pembaruanProfilProvider.notifier).segarkan,
              icon: const Icon(IkonJeniuzKids.sinkronkan),
              label: const Text('Perbarui data anak'),
            ),
          ),
          for (final bagian in _bagian)
            Padding(
              padding: const EdgeInsets.only(bottom: Ruang.r4),
              child: bagian,
            ),
        ],
      ),
    );
  }
}

/// Keterangan saat daftar profil kosong atau belum bisa diperbarui.
class _KeadaanProfil extends ConsumerWidget {
  const _KeadaanProfil();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pembaruan = ref.watch(pembaruanProfilProvider);
    final profil = ref.watch(profilPendampingProvider).value;
    final kosong = profil == null || profil.isEmpty;
    final (ikon, teks) = switch (pembaruan) {
      KeadaanPembaruan.gagal => (
          IkonJeniuzKids.offline,
          kosong
              ? 'Belum tersambung ke server. Sambungkan HP, lalu ketuk '
                  '"Perbarui data anak".'
              : 'Belum tersambung ke server. Data terakhir di HP tetap bisa '
                  'dipakai.',
        ),
      KeadaanPembaruan.berjalan when kosong => (
          IkonJeniuzKids.waktu,
          'Mengambil data anak...',
        ),
      KeadaanPembaruan.selesai when kosong => (
          IkonJeniuzKids.info,
          'Belum ada profil anak untuk akun ini.',
        ),
      _ => (null, null),
    };
    if (teks == null) return const SizedBox.shrink();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Ruang.r2,
      children: [
        Icon(ikon),
        Expanded(
          child: Text(teks, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
