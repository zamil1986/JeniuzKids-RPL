import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../materi/layanan_materi.dart';
import 'formulir_bab.dart';
import 'isi_asinkron.dart';
import 'kerangka_dasbor.dart';
import 'kerangka_formulir.dart';
import 'keterangan_level.dart';

/// Tombol di Dasbor Guru. Bab berlaku untuk semua rombel, jadi [rombel] tidak
/// memengaruhi isinya.
class TombolKelolaBab extends StatelessWidget {
  const TombolKelolaBab(this.rombel, {super.key});

  final RingkasanRombel rombel;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const LayarKelolaBab()),
    ),
    icon: const Icon(IkonJeniuzKids.literasi),
    label: const Text('Kelola Bab & Soal'),
  );
}

String labelKompetensi(Kompetensi kompetensi) => switch (kompetensi) {
  Kompetensi.literasi => 'Literasi',
  Kompetensi.numerasi => 'Numerasi',
};

/// Daftar bab satu level, dikelompokkan menurut kompetensi.
class LayarKelolaBab extends ConsumerStatefulWidget {
  const LayarKelolaBab({super.key});

  @override
  ConsumerState<LayarKelolaBab> createState() => _LayarKelolaBabState();
}

class _LayarKelolaBabState extends ConsumerState<LayarKelolaBab> {
  Level _level = Level.level1;

  Future<void> _buka(Widget formulir) async {
    final tersimpan = await Navigator.push(
      context,
      MaterialPageRoute<BabLengkap>(builder: (_) => formulir),
    );
    if (!mounted) return;
    // Soal bisa tersimpan sendiri-sendiri tanpa menyimpan babnya.
    ref.invalidate(daftarBabProvider);
    if (tersimpan == null) return;
    setState(() => _level = Level.dariKode(tersimpan.bab.idLevel));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Bab ${tersimpan.bab.nomorUrutBab} "${tersimpan.bab.judulBab}" '
          'sudah tersimpan (${tersimpan.ukuranPaketKb} KB).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: bilahKembali(context, 'Kelola Bab & Soal'),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: LebarIsi.dasbor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Ruang.r4,
              children: [
                const Text(
                  'Bab berlaku untuk semua rombel. Perubahan sampai ke HP '
                  'setelah pendamping mengunduh ulang Paket Offline.',
                ),
                Wrap(
                  spacing: Ruang.r2,
                  runSpacing: Ruang.r1,
                  children: [
                    for (final l in Level.values)
                      ChoiceChip(
                        label: Text(labelLevel(l)),
                        labelStyle: Theme.of(context).textTheme.bodyMedium,
                        selectedColor: WarnaJeniuzKids.aksiLembut,
                        selected: l == _level,
                        onSelected: (_) => setState(() => _level = l),
                      ),
                  ],
                ),
                IsiAsinkron(
                  nilai: ref.watch(daftarBabProvider),
                  cobaLagi: () => ref.invalidate(daftarBabProvider),
                  isi: _daftar,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _daftar(List<RingkasanBab> semua) {
    final bab = semua.where((b) => b.idLevel == _level.kode).toList();
    // Satu penomoran untuk kedua kompetensi, agar "Bab 10" tidak bermakna dua.
    final nomorBerikutnya =
        bab.fold(0, (n, b) => b.nomorUrutBab > n ? b.nomorUrutBab : n) + 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: () =>
                _buka(FormulirBab(level: _level, nomorUsulan: nomorBerikutnya)),
            icon: const Icon(IkonJeniuzKids.tambah),
            label: const Text('Tambah Bab'),
          ),
        ),
        for (final k in Kompetensi.values)
          _KelompokBab(
            kompetensi: k,
            bab: [
              for (final b in bab)
                if (b.kategoriKompetensi == k.kode) b,
            ],
            buka: (b) => _buka(FormulirUbahBab(idBab: b.id)),
          ),
      ],
    );
  }
}

class _KelompokBab extends StatelessWidget {
  const _KelompokBab({
    required this.kompetensi,
    required this.bab,
    required this.buka,
  });

  final Kompetensi kompetensi;
  final List<RingkasanBab> bab;
  final ValueChanged<RingkasanBab> buka;

  @override
  Widget build(BuildContext context) {
    final nama = labelKompetensi(kompetensi);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r2,
      children: [
        Text(nama, style: Theme.of(context).textTheme.titleLarge),
        if (bab.isEmpty)
          IsiBelumTersedia('Belum ada bab $nama di level ini.')
        else
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final (i, b) in bab.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    onTap: () => buka(b),
                    title: Text('Bab ${b.nomorUrutBab}: ${b.judulBab}'),
                    subtitle: Text('Ukuran paket ${b.ukuranPaketKb} KB'),
                    trailing: const Icon(IkonJeniuzKids.lanjut),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
