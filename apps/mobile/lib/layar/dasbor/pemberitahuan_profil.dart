import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../keadaan/profil.dart';

/// Pemberitahuan netral untuk profil yang dicabut (PRD §5.8). Kosong bila
/// tidak ada.
class KartuPemberitahuanProfil extends ConsumerWidget {
  const KartuPemberitahuanProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nama = ref.watch(pemberitahuanProfilProvider);
    if (nama.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r2,
          children: [
            const Icon(IkonJeniuzKids.info),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final n in nama)
                    Text(
                      'Profil $n tidak lagi tersedia di perangkat ini.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                ],
              ),
            ),
            IconButton(
              onPressed: ref.read(pemberitahuanProfilProvider.notifier).tutup,
              icon: const Icon(IkonJeniuzKids.tutup),
              tooltip: 'Tutup pemberitahuan',
            ),
          ],
        ),
      ),
    );
  }
}
