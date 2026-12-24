import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../keadaan/sinkronisasi.dart';
import '../pesan_galat.dart';

/// Banner Antrean Tertunda Layar 2 dengan tombol "Sinkronkan Sekarang"
/// (PRD §5.8). Tampil selama masih ada percobaan yang belum diterima server,
/// ditambah pemberitahuan netral untuk percobaan yang ditolak (K6).
class BannerSinkron extends ConsumerWidget {
  const BannerSinkron({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tertunda = ref.watch(jumlahTertundaProvider).value ?? 0;
    final sinkron = ref.watch(sinkronisasiProvider);
    final teks = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        if (tertunda > 0)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Ruang.r4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Ruang.r2,
                children: [
                  const Lencana(StatusJeniuzKids.tertunda),
                  Text(
                    '$tertunda percobaan latihan belum terkirim ke server.',
                    style: teks.bodyMedium,
                  ),
                  if (sinkron.galat case final pesan?) PesanGalat(pesan),
                  FilledButton.icon(
                    onPressed: sinkron.berjalan
                        ? null
                        : ref.read(sinkronisasiProvider.notifier).sinkronkan,
                    icon: const Icon(IkonJeniuzKids.sinkronkan),
                    label: Text(
                      sinkron.berjalan ? 'Mengirim...' : 'Sinkronkan Sekarang',
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (sinkron.ditolakBaru > 0)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Ruang.r4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Ruang.r2,
                children: [
                  const Icon(IkonJeniuzKids.info),
                  Expanded(
                    child: Text(
                      '${sinkron.ditolakBaru} percobaan tidak diterima server, '
                      'jadi tidak dikirim lagi. Percobaan lain tetap tercatat.',
                      style: teks.bodyMedium,
                    ),
                  ),
                  IconButton(
                    onPressed: ref
                        .read(sinkronisasiProvider.notifier)
                        .tutupPemberitahuanDitolak,
                    icon: const Icon(IkonJeniuzKids.tutup),
                    tooltip: 'Tutup pemberitahuan percobaan ditolak',
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
