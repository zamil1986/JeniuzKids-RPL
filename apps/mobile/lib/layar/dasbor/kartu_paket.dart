import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../data/basis_data.dart';
import '../../keadaan/paket.dart';
import '../../keadaan/profil.dart';
import '../pesan_galat.dart';

/// Kartu Paket Offline di Layar 2: satu kartu per level, karena satu paket
/// dipakai bersama oleh semua profil di level yang sama.
class DaftarKartuPaket extends ConsumerWidget {
  const DaftarKartuPaket({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilPendampingProvider).value ?? const [];
    final menurutLevel = <Level, List<BarisProfilAnak>>{};
    final belumAsesmen = <String>[];
    for (final p in profil) {
      switch (p.levelAktif) {
        case null:
          belumAsesmen.add(p.namaPanggilan);
        case final level:
          (menurutLevel[level] ??= []).add(p);
      }
    }
    final kartu = [
      for (final level in Level.values)
        if (menurutLevel[level] case final anak?)
          _KartuPaket(level: level, profil: anak),
      if (belumAsesmen.isNotEmpty) _KartuBelumAsesmen(nama: belumAsesmen),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: kartu,
    );
  }
}

class _KartuPaket extends ConsumerWidget {
  const _KartuPaket({required this.level, required this.profil});

  final Level level;

  /// Profil di level ini; tidak pernah kosong.
  final List<BarisProfilAnak> profil;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tersimpan = ref.watch(paketTersimpanProvider).value?[level];
    final unduhan = ref.watch(unduhanPaketProvider.select((u) => u[level]));
    final teks = Theme.of(context).textTheme;
    final perkiraanKb = profil.first.ukuranPaketKb;
    final sedangUnduh = unduhan is SedangMengunduh;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r2,
          children: [
            Text('Paket Offline Level ${level.urutan}', style: teks.titleLarge),
            Text(
              'Untuk ${_gabungNama([for (final p in profil) p.namaPanggilan])}',
              style: teks.bodySmall,
            ),
            switch (unduhan) {
              SedangMengunduh() => _Kemajuan(unduhan),
              _ => _Baris(
                  ikon: tersimpan == null
                      ? IkonJeniuzKids.unduh
                      : IkonJeniuzKids.centang,
                  teks: switch ((tersimpan, perkiraanKb)) {
                    (final paket?, _) =>
                      'Tersimpan di HP, ${ukuranTerbaca(paket.ukuranByte)}. '
                          'Bisa dipakai tanpa internet.',
                    (null, final kb?) =>
                      'Belum diunduh, sekitar ${ukuranTerbaca(kb * 1024)}.',
                    _ => 'Belum diunduh.',
                  },
                ),
            },
            if (unduhan case GagalMengunduh(:final pesan)) PesanGalat(pesan),
            OutlinedButton.icon(
              onPressed: sedangUnduh
                  ? null
                  : () => ref
                      .read(unduhanPaketProvider.notifier)
                      .mulai(level, profil.first.idSiswa),
              icon: const Icon(IkonJeniuzKids.unduh),
              label: Text(tersimpan == null ? 'Unduh' : 'Unduh ulang'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Kemajuan extends StatelessWidget {
  const _Kemajuan(this.unduhan);

  final SedangMengunduh unduhan;

  @override
  Widget build(BuildContext context) {
    final SedangMengunduh(:selesai, :total) = unduhan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Ruang.r2,
      children: [
        _Baris(
          ikon: IkonJeniuzKids.unduh,
          teks: total == 0
              ? 'Mengunduh...'
              : 'Mengunduh berkas $selesai dari $total...',
        ),
        // Selalu bernilai tetap: tanpa animasi yang berulang.
        LinearProgressIndicator(value: total == 0 ? 0 : selesai / total),
      ],
    );
  }
}

/// Anak tanpa level belum bisa mengunduh paket (PRD §5.2).
class _KartuBelumAsesmen extends StatelessWidget {
  const _KartuBelumAsesmen({required this.nama});

  final List<String> nama;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: _Baris(
          ikon: IkonJeniuzKids.ujiAsesmenAwal,
          teks: '${_gabungNama(nama)} belum mengikuti asesmen awal. Paket '
              'bisa diunduh setelah guru kelas menetapkan levelnya.',
        ),
      ),
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris({required this.ikon, required this.teks});

  final IconData ikon;
  final String teks;

  @override
  Widget build(BuildContext context) {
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

/// `Budi`, `Budi dan Citra`, `Budi, Citra, dan Siti`.
String _gabungNama(List<String> nama) => switch (nama) {
      [final satu] => satu,
      [final a, final b] => '$a dan $b',
      _ => '${nama.sublist(0, nama.length - 1).join(', ')}, dan ${nama.last}',
    };

/// Ukuran berkas untuk pendamping, mis. `34 KB` atau `1,9 MB`.
String ukuranTerbaca(int byte) {
  final kb = byte / 1024;
  if (kb < 1000) return '${kb.ceil()} KB';
  return '${(kb / 1024).toStringAsFixed(1).replaceAll('.', ',')} MB';
}
