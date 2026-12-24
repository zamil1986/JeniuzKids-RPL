import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../akun/sesi.dart';
import '../demo/mode_demo.dart';
import 'panel_mode_demo.dart';

/// Kerangka bersama Layar 3 dan Layar 5: bilah atas berisi judul layar,
/// nama akun, dan tombol Keluar; isi dibatasi [LebarIsi.dasbor] dan memakai
/// lebar penuh di HP.
class KerangkaDasbor extends ConsumerWidget {
  const KerangkaDasbor({
    super.key,
    required this.judul,
    required this.sesi,
    required this.isi,
  });

  final String judul;
  final Sesi sesi;
  final Widget isi;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WarnaJeniuzKids.permukaan,
        foregroundColor: WarnaJeniuzKids.tinta,
        surfaceTintColor: WarnaJeniuzKids.permukaan,
        shape: const Border(bottom: BorderSide(color: WarnaJeniuzKids.garis)),
        titleSpacing: Ruang.r4,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(judul, style: teks.titleLarge),
            Text(
              sesi.namaLengkap,
              style: teks.bodySmall?.copyWith(
                color: WarnaJeniuzKids.tintaLembut,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: Ruang.r2),
            child: TextButton.icon(
              onPressed: () => ref.read(sesiProvider.notifier).keluar(),
              icon: const Icon(IkonJeniuzKids.keluar),
              label: const Text('Keluar'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: LebarIsi.dasbor),
            child: Padding(
              padding: const EdgeInsets.all(Ruang.r4),
              child: ref.watch(modeDemoProvider)
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: Ruang.r4,
                      children: [
                        const PanelModeDemo(),
                        Expanded(child: isi),
                      ],
                    )
                  : isi,
            ),
          ),
        ),
      ),
    );
  }
}

/// Isi sementara untuk dasbor yang belum dibangun.
class IsiBelumTersedia extends StatelessWidget {
  const IsiBelumTersedia(this.pesan, {super.key});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(IkonJeniuzKids.info, color: WarnaJeniuzKids.tintaLembut),
            const SizedBox(width: Ruang.r3),
            Expanded(
              child: Text(pesan, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
      ),
    );
  }
}
