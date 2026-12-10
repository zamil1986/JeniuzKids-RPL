import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../akun/pesan_galat.dart';
import '../akun/sesi.dart';

/// Layar 0 versi web: login dewasa dengan username/no. HP dan kata sandi,
/// tanpa Ganti Profil Anak (PRD §9).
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
    if (_memproses) return;
    if (_username.text.trim().isEmpty || _kataSandi.text.isEmpty) {
      setState(() => _galat = 'Isi username atau no. HP dan kata sandi.');
      return;
    }
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await ref
          .read(sesiProvider.notifier)
          .masuk(_username.text, _kataSandi.text);
    } catch (galat) {
      if (!mounted) return;
      setState(() {
        _galat = pesanGalatLogin(galat);
        _memproses = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Ruang.r4),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: LebarIsi.formulir),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(Ruang.r6),
                  child: AutofillGroup(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'JeniuzKids Sekolah',
                          style: teks.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: Ruang.r2),
                        Text(
                          'Masuk untuk Guru Kelas dan Kepala Sekolah',
                          style: teks.bodyMedium?.copyWith(
                            color: WarnaJeniuzKids.tintaLembut,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: Ruang.r6),
                        TextField(
                          controller: _username,
                          enabled: !_memproses,
                          autofillHints: const [AutofillHints.username],
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Username atau no. HP',
                          ),
                        ),
                        const SizedBox(height: Ruang.r4),
                        TextField(
                          controller: _kataSandi,
                          enabled: !_memproses,
                          obscureText: true,
                          autofillHints: const [AutofillHints.password],
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _masuk(),
                          decoration: const InputDecoration(
                            labelText: 'Kata sandi',
                          ),
                        ),
                        if (_galat case final pesan?) ...[
                          const SizedBox(height: Ruang.r4),
                          _PesanGalat(pesan),
                        ],
                        const SizedBox(height: Ruang.r6),
                        FilledButton(
                          onPressed: _memproses ? null : _masuk,
                          child: Text(_memproses ? 'Sedang masuk…' : 'Masuk'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Galat login: warna galat + ikon + teks, diumumkan ke pembaca layar.
class _PesanGalat extends StatelessWidget {
  const _PesanGalat(this.pesan);

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: WarnaJeniuzKids.galatLembut,
          borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Ruang.r3),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(IkonJeniuzKids.galat, color: WarnaJeniuzKids.galat),
              const SizedBox(width: Ruang.r2),
              Expanded(
                child: Text(
                  pesan,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: WarnaJeniuzKids.galat,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
