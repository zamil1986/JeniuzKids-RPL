import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/klien.dart';
import '../keadaan/sesi.dart';
import 'panel_mode_demo.dart';
import 'pesan_galat.dart';

/// Layar 0: login dewasa (username/no. HP + kata sandi), register Pendamping.
class LayarLogin extends ConsumerStatefulWidget {
  const LayarLogin({super.key});

  @override
  ConsumerState<LayarLogin> createState() => _LayarLoginState();
}

class _LayarLoginState extends ConsumerState<LayarLogin> {
  final _username = TextEditingController();
  final _kataSandi = TextEditingController();
  bool _memproses = false;
  String? _galat;

  @override
  void dispose() {
    _username.dispose();
    _kataSandi.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await ref
          .read(sesiProvider.notifier)
          .masuk(_username.text, _kataSandi.text);
    } on GagalMasuk catch (g) {
      if (mounted) setState(() => _galat = g.pesan);
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final alamat = ref.watch(alamatServerProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Ruang.r6),
          children: [
            const SizedBox(height: Ruang.r8),
            Text('JeniuzKids', style: teks.headlineMedium),
            const SizedBox(height: Ruang.r2),
            Text('Masuk sebagai wali, relawan TBM, atau perangkat kelas.',
                style: teks.bodyMedium),
            const SizedBox(height: Ruang.r6),
            TextField(
              controller: _username,
              decoration:
                  const InputDecoration(labelText: 'Username atau no. HP'),
              keyboardType: TextInputType.text,
              autocorrect: false,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Ruang.r4),
            TextField(
              controller: _kataSandi,
              decoration: const InputDecoration(labelText: 'Kata sandi'),
              obscureText: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _memproses ? null : _masuk(),
            ),
            if (_galat != null) ...[
              const SizedBox(height: Ruang.r4),
              PesanGalat(_galat!),
            ],
            const SizedBox(height: Ruang.r6),
            FilledButton(
              onPressed: _memproses ? null : _masuk,
              child: const Text('Masuk'),
            ),
            const SizedBox(height: Ruang.r8),
            Text('Server: $alamat', style: teks.bodySmall),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => _DialogAlamatServer(alamat),
                ),
                child: const Text('Ganti alamat server'),
              ),
            ),
            const SizedBox(height: Ruang.r4),
            const PanelModeDemo(),
          ],
        ),
      ),
    );
  }
}

/// "Ganti alamat server" (K-1): selalu tampil, bukan fitur Mode Demo.
class _DialogAlamatServer extends ConsumerStatefulWidget {
  const _DialogAlamatServer(this.alamatSekarang);

  final String alamatSekarang;

  @override
  ConsumerState<_DialogAlamatServer> createState() =>
      _DialogAlamatServerState();
}

class _DialogAlamatServerState extends ConsumerState<_DialogAlamatServer> {
  late final _alamat = TextEditingController(text: widget.alamatSekarang);
  String? _galat;

  @override
  void dispose() {
    _alamat.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final berhasil =
        await ref.read(alamatServerProvider.notifier).ganti(_alamat.text);
    if (!mounted) return;
    if (berhasil) {
      Navigator.of(context).pop();
    } else {
      setState(() => _galat =
          'Alamat belum benar. Contoh: http://192.168.43.10:8080');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ganti alamat server'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Isi alamat laptop server, mis. http://192.168.43.10:8080'),
          const SizedBox(height: Ruang.r4),
          TextField(
            controller: _alamat,
            decoration: const InputDecoration(labelText: 'Alamat server'),
            keyboardType: TextInputType.url,
            autocorrect: false,
            onSubmitted: (_) => _simpan(),
          ),
          if (_galat != null) ...[
            const SizedBox(height: Ruang.r3),
            PesanGalat(_galat!),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _simpan, child: const Text('Simpan')),
      ],
    );
  }
}
