import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/sesi.dart';

/// Layar 2: Dasbor Wali & Relawan TBM. Isinya dibangun di tiket berikutnya.
class LayarDasborPendamping extends ConsumerWidget {
  const LayarDasborPendamping({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesi = ref.watch(sesiProvider);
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
      body: Padding(
        padding: const EdgeInsets.all(Ruang.r6),
        child: Text(
          'Halo, ${sesi?.namaLengkap ?? ''}.',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
