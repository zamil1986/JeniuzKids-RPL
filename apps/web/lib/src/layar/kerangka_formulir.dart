import 'package:flutter/material.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../pesan_galat.dart';
import 'pesan_galat.dart';

/// Layar formulir satu kolom: judul dengan tombol kembali, isian, pesan galat
/// server, dan satu tombol kirim. Selama mengirim, isian dan tombol tidak
/// bisa dipakai. Nyaman di HP guru.
class KerangkaFormulir extends StatefulWidget {
  const KerangkaFormulir({
    super.key,
    required this.judul,
    required this.isian,
    required this.labelKirim,
    required this.kirim,
    this.bisaKirim = true,
  });

  final String judul;
  final List<Widget> isian;
  final String labelKirim;

  /// Dipanggil bila semua isian sah. Galatnya ditampilkan di sini; bila
  /// berhasil, pemanggil menutup layar.
  final Future<void> Function() kirim;

  /// `false` mematikan tombol kirim; isiannya sendiri menjelaskan sebabnya.
  final bool bisaKirim;

  @override
  State<KerangkaFormulir> createState() => _KerangkaFormulirState();
}

class _KerangkaFormulirState extends State<KerangkaFormulir> {
  final _kunciForm = GlobalKey<FormState>();
  bool _memproses = false;
  String? _galat;

  Future<void> _kirim() async {
    if (_memproses || !_kunciForm.currentState!.validate()) return;
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await widget.kirim();
    } catch (galat) {
      if (mounted) setState(() => _galat = pesanGalat(galat));
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: bilahKembali(context, widget.judul),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: LebarIsi.formulir),
            child: Form(
              key: _kunciForm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AbsorbPointer(
                    absorbing: _memproses,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: Ruang.r4,
                      children: widget.isian,
                    ),
                  ),
                  if (_galat case final pesan?) ...[
                    const SizedBox(height: Ruang.r4),
                    PesanGalat(pesan),
                  ],
                  const SizedBox(height: Ruang.r6),
                  FilledButton(
                    onPressed: _memproses || !widget.bisaKirim ? null : _kirim,
                    child: Text(_memproses ? 'Menyimpan…' : widget.labelKirim),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Bilah atas layar yang dibuka dari dasbor: tombol kembali dan [judul].
AppBar bilahKembali(BuildContext context, String judul) => AppBar(
  backgroundColor: WarnaJeniuzKids.permukaan,
  foregroundColor: WarnaJeniuzKids.tinta,
  surfaceTintColor: WarnaJeniuzKids.permukaan,
  shape: const Border(bottom: BorderSide(color: WarnaJeniuzKids.garis)),
  leading: IconButton(
    onPressed: () => Navigator.maybePop(context),
    icon: const Icon(IkonJeniuzKids.kembali),
    tooltip: 'Kembali',
  ),
  title: Text(judul, style: Theme.of(context).textTheme.titleLarge),
);

/// Validator `TextFormField` dari fungsi domain: [pesan] bila [periksa]
/// menolak isiannya.
FormFieldValidator<String> validatorDomain(
  HasilDomain<Object?> Function(String isian) periksa,
  String pesan,
) =>
    (isian) => periksa(isian ?? '') is Gagal ? pesan : null;

/// Menanyakan apakah formulir boleh ditutup walau isinya belum disimpan.
/// [isi] menyebut apa yang akan hilang.
Future<bool> konfirmasiTutup(BuildContext context, String isi) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tutup tanpa menyimpan?'),
        content: Text(isi),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Tutup'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Lanjut Mengisi'),
          ),
        ],
      ),
    ) ??
    false;

/// Kabar hasil yang perlu dibaca sampai selesai, ditutup dengan "Mengerti".
Future<void> tampilkanKabar(
  BuildContext context, {
  required String judul,
  required String isi,
}) => showDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(judul),
    content: Text(isi),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Mengerti'),
      ),
    ],
  ),
);
