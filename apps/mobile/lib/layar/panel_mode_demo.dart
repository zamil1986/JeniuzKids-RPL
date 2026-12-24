import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/aksi_demo.dart';
import '../keadaan/mode_demo.dart';
import '../keadaan/sesi.dart';
import 'pesan_galat.dart';

/// Kontrol Mode Demo untuk penguji (PRD §4): pengalih peran yang login
/// sungguhan ke akun seed, toggle Offline, dan Reset Data Demo. Tidak tampil
/// sama sekali bila aplikasi tidak dibangun dengan `DEMO_MODE=true`.
///
/// [onBerganti] dipanggil sesudah peran berhasil diganti, mis. untuk menutup
/// lembar yang memuat panel ini.
class PanelModeDemo extends ConsumerStatefulWidget {
  const PanelModeDemo({super.key, this.onBerganti});

  final VoidCallback? onBerganti;

  @override
  ConsumerState<PanelModeDemo> createState() => _PanelModeDemoState();
}

class _PanelModeDemoState extends ConsumerState<PanelModeDemo> {
  bool _memproses = false;
  String? _galat;

  Future<void> _jalankan(Future<void> Function() aksi, String gagal) async {
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await aksi();
      widget.onBerganti?.call();
    } on GagalMasuk catch (g) {
      if (mounted) setState(() => _galat = g.pesan);
    } on GalatJeniuzKids catch (g) {
      if (mounted) setState(() => _galat = '$gagal ${g.pesan}');
    } on ServerpodClientUnauthorized {
      if (mounted) {
        setState(
          () => _galat =
              '$gagal Sesi HP ini sudah tidak berlaku, mungkin data demo '
              'sudah di-reset di perangkat lain. Keluar, lalu masuk lagi.',
        );
      }
    } on Exception {
      if (mounted) {
        setState(
          () => _galat =
              '$gagal Server tidak terjangkau. Matikan Offline dan periksa '
              'sambungan HP ke hotspot.',
        );
      }
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  Future<void> _reset() async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kembalikan data demo ke awal?'),
        content: const Text(
          'Semua data di server kembali seperti data contoh SD Negeri '
          'Jlarem 1, dan data di HP ini dihapus. Latihan yang belum terkirim '
          'ikut hilang. Semua HP dan laptop lain harus masuk lagi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Ya, reset'),
          ),
        ],
      ),
    );
    if (setuju != true || !mounted) return;
    await _jalankan(ref.read(aksiDemoProvider).reset, 'Reset belum berhasil.');
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(modeDemoProvider)) return const SizedBox.shrink();
    final sesi = ref.watch(sesiProvider);
    final offline = ref.watch(offlineDemoProvider);
    final pesan = ref.watch(pesanDemoProvider);
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Ruang.r3,
          children: [
            Row(
              spacing: Ruang.r2,
              children: [
                const Icon(IkonJeniuzKids.demo),
                Text('Mode Demo', style: teks.titleMedium),
              ],
            ),
            Text(
              'Untuk penguji. Tombol di bawah masuk sungguhan ke akun contoh '
              'SD Negeri Jlarem 1.',
              style: teks.bodySmall,
            ),
            if (pesan != null)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Ruang.r2,
                children: [
                  const Icon(IkonJeniuzKids.info),
                  Expanded(child: Text(pesan, style: teks.bodyMedium)),
                ],
              ),
            for (final akun in akunDemoHp)
              OutlinedButton(
                onPressed: _memproses || sesi?.username == akun.username
                    ? null
                    : () => _jalankan(
                        () => ref.read(aksiDemoProvider).masukSebagai(akun),
                        'Belum bisa berganti peran.',
                      ),
                child: Text('Masuk sebagai ${akun.label}'),
              ),
            SwitchListTile(
              value: offline,
              onChanged: (nilai) =>
                  ref.read(offlineDemoProvider.notifier).atur(nilai),
              secondary: Icon(
                offline ? IkonJeniuzKids.offline : IkonJeniuzKids.online,
              ),
              title: const Text('Offline (simulasi mode pesawat)'),
              subtitle: const Text(
                'Saat menyala, aplikasi tidak menghubungi server sama sekali.',
              ),
              contentPadding: EdgeInsets.zero,
            ),
            if (_galat case final galat?) PesanGalat(galat),
            if (sesi != null)
              OutlinedButton.icon(
                onPressed: _memproses ? null : _reset,
                icon: const Icon(IkonJeniuzKids.sinkronkan),
                label: const Text('Reset Data Demo'),
              ),
          ],
        ),
      ),
    );
  }
}

/// Tombol "Mode Demo" di bilah atas Layar 6. Layar itu terkunci sandi untuk
/// anak, jadi panel dibuka di lembar terpisah. Tidak tampil bila flag mati.
class TombolModeDemo extends ConsumerWidget {
  const TombolModeDemo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(modeDemoProvider)) return const SizedBox.shrink();
    return TextButton.icon(
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (lembar) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Ruang.r4),
            child: PanelModeDemo(
              onBerganti: () => Navigator.of(lembar).pop(),
            ),
          ),
        ),
      ),
      icon: const Icon(IkonJeniuzKids.demo),
      label: const Text('Mode Demo'),
    );
  }
}
