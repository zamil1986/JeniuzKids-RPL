import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/sesi.dart';
import 'isi_perangkat_kelas.dart';
import 'panel_mode_demo.dart';
import 'pesan_galat.dart';

/// Layar 6: Perangkat Kelas, register Anak. Akun `PERANGKAT_KELAS` terkunci
/// di layar ini; satu-satunya jalan keluar adalah logout bersandi. Token dan
/// soal ada di [IsiPerangkatKelas].
class LayarPerangkatKelas extends ConsumerWidget {
  const LayarPerangkatKelas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          // Tombol di bilah atas juga harus setinggi target sentuh anak.
          toolbarHeight: TargetSentuh.anak + Ruang.r2,
          title: const Text('Perangkat Kelas'),
          actions: [
            const TombolModeDemo(),
            TextButton.icon(
              onPressed: () async {
                final keluar = await showDialog<bool>(
                  context: context,
                  builder: (_) => const _DialogKeluarBersandi(),
                );
                if (keluar ?? false) {
                  await ref.read(sesiProvider.notifier).keluar();
                }
              },
              icon: const Icon(IkonJeniuzKids.keluar),
              label: const Text('Keluar'),
            ),
          ],
        ),
        body: const IsiPerangkatKelas(),
      ),
    );
  }
}

/// Logout Perangkat Kelas: kata sandi akun diperiksa lebih dulu (di HP,
/// terhadap hash yang disimpan saat login, jadi bisa offline), agar anak
/// tidak bisa keluar dari layar asesmen.
class _DialogKeluarBersandi extends ConsumerStatefulWidget {
  const _DialogKeluarBersandi();

  @override
  ConsumerState<_DialogKeluarBersandi> createState() =>
      _DialogKeluarBersandiState();
}

class _DialogKeluarBersandiState extends ConsumerState<_DialogKeluarBersandi> {
  final _kataSandi = TextEditingController();
  bool _memproses = false;
  String? _galat;

  @override
  void dispose() {
    _kataSandi.dispose();
    super.dispose();
  }

  Future<void> _keluar() async {
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await ref.read(sesiProvider.notifier).periksaKataSandi(_kataSandi.text);
      if (mounted) Navigator.of(context).pop(true);
    } on GagalMasuk catch (g) {
      if (mounted) setState(() => _galat = g.pesan);
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Keluar dari Perangkat Kelas'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _kataSandi,
            decoration: const InputDecoration(labelText: 'Kata sandi'),
            obscureText: true,
            onSubmitted: (_) => _memproses ? null : _keluar(),
          ),
          if (_galat != null) ...[
            const SizedBox(height: Ruang.r3),
            PesanGalat(_galat!),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _memproses ? null : _keluar,
          child: const Text('Keluar'),
        ),
      ],
    );
  }
}
