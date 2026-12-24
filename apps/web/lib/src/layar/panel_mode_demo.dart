import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../akun/teks_galat_login.dart';
import '../akun/sesi.dart';
import '../demo/mode_demo.dart';
import '../teks_galat.dart';
import 'pesan_galat.dart';

/// Kontrol Mode Demo untuk penguji (PRD §4): pengalih Guru Kelas / Kepala
/// Sekolah yang login sungguhan ke akun seed, dan Reset Data Demo bila
/// sudah masuk. Tidak tampil sama sekali bila flag mati.
class PanelModeDemo extends ConsumerStatefulWidget {
  const PanelModeDemo({super.key});

  @override
  ConsumerState<PanelModeDemo> createState() => _PanelModeDemoState();
}

class _PanelModeDemoState extends ConsumerState<PanelModeDemo> {
  bool _memproses = false;
  String? _galat;

  Future<void> _jalankan(
    Future<void> Function() aksi,
    String Function(Object) pesan,
  ) async {
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await aksi();
    } catch (galat) {
      if (mounted) setState(() => _galat = pesan(galat));
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  Future<void> _masuk(AkunDemo akun) async {
    await ref.read(sesiProvider.notifier).masuk(akun.username, akun.sandi);
    ref.read(pesanDemoProvider.notifier).atur(null);
  }

  /// Seed dipulihkan di server, lalu sesi di peramban ini dilupakan karena
  /// semua token sudah mati dan semua id berganti.
  Future<void> _reset() async {
    await ref.read(layananDemoProvider).resetDataDemo();
    // Data dasbor (autoDispose) ikut dibuang saat dasbor diganti layar login.
    ref
        .read(pesanDemoProvider.notifier)
        .atur(
          'Data demo sudah dikembalikan ke awal. Pilih akun untuk masuk lagi. '
          'HP dan laptop lain perlu keluar, lalu masuk lagi.',
        );
    await ref.read(sesiProvider.notifier).keluar();
  }

  Future<void> _konfirmasiReset() async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kembalikan data demo ke awal?'),
        content: const Text(
          'Semua data di server kembali seperti data contoh SD Negeri '
          'Jlarem 1. Perubahan selama demo hilang, dan semua HP serta laptop '
          'harus masuk lagi.',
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
    await _jalankan(_reset, (g) => 'Reset belum berhasil. ${pesanGalat(g)}');
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(modeDemoProvider)) return const SizedBox.shrink();
    final sesi = ref.watch(sesiProvider).value;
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
                Expanded(child: Text('Mode Demo', style: teks.titleMedium)),
              ],
            ),
            Text(
              'Untuk penguji. Tombol di bawah masuk sungguhan ke akun contoh '
              'SD Negeri Jlarem 1.',
              style: teks.bodySmall?.copyWith(
                color: WarnaJeniuzKids.tintaLembut,
              ),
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
            Wrap(
              spacing: Ruang.r2,
              runSpacing: Ruang.r2,
              children: [
                for (final akun in akunDemoSekolah)
                  OutlinedButton(
                    onPressed: _memproses || sesi?.peran == akun.peran
                        ? null
                        : () => _jalankan(() => _masuk(akun), pesanGalatLogin),
                    child: Text('Masuk sebagai ${akun.label}'),
                  ),
                if (sesi != null)
                  OutlinedButton.icon(
                    onPressed: _memproses ? null : _konfirmasiReset,
                    icon: const Icon(IkonJeniuzKids.sinkronkan),
                    label: const Text('Reset Data Demo'),
                  ),
              ],
            ),
            if (_galat case final galat?) PesanGalat(galat),
          ],
        ),
      ),
    );
  }
}
