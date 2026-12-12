import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../materi/layanan_materi.dart';
import '../materi/pemilih_berkas.dart';
import '../pemutar_suara.dart';
import '../pesan_galat.dart';
import 'pesan_galat.dart';

/// Isian rekaman suara atau gambar satu soal di dalam `Form`. Berkas diperiksa
/// dengan fungsi domain lalu langsung diunggah; nilainya kunci dari server.
class IsianBerkas extends ConsumerStatefulWidget {
  const IsianBerkas({
    super.key,
    required this.jenis,
    required this.awal,
    required this.onBerubah,
    this.wajib = false,
  });

  final JenisBerkasSoal jenis;
  final String? awal;
  final ValueChanged<String?> onBerubah;
  final bool wajib;

  @override
  ConsumerState<IsianBerkas> createState() => _IsianBerkasState();
}

class _IsianBerkasState extends ConsumerState<IsianBerkas> {
  late String? _kunci = widget.awal;
  bool _memproses = false;
  String? _galat;

  bool get _audio => widget.jenis == JenisBerkasSoal.audio;

  Future<void> _jalankan(Future<void> Function() kerja) async {
    setState(() {
      _memproses = true;
      _galat = null;
    });
    try {
      await kerja();
    } catch (galat) {
      if (mounted) setState(() => _galat = pesanGalat(galat));
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  Future<void> _pilih() => _jalankan(() async {
    final isi = await ref.read(pemilihBerkasProvider)(widget.jenis);
    if (isi == null || !mounted) return;
    if (periksaBerkasSoal(widget.jenis, isi) case Gagal(:final kode)) {
      setState(() => _galat = _pesanDitolak(kode));
      return;
    }
    final kunci = await ref
        .read(layananMateriProvider)
        .unggahBerkas(widget.jenis, isi);
    if (mounted) _ganti(kunci);
  });

  String _pesanDitolak(KodeGalat kode) => kode == KodeGalat.berkasTerlaluBesar
      ? (_audio
            ? 'Rekaman suara paling besar 50 KB. Pakai rekaman yang lebih '
                  'pendek.'
            : 'Gambar paling besar 30 KB. Kecilkan dulu gambarnya.')
      : (_audio
            ? 'Rekaman suara harus berupa berkas MP3 atau Opus.'
            : 'Gambar harus berupa berkas WebP.');

  void _ganti(String? kunci) {
    setState(() {
      _kunci = kunci;
      _galat = null;
    });
    widget.onBerubah(kunci);
  }

  Future<void> _buka() => _jalankan(() async {
    final kunci = _kunci!;
    final isi = await ref.read(layananMateriProvider).berkas(kunci);
    if (!mounted) return;
    if (_audio) {
      final format = FormatBerkasSoal.values.firstWhere(
        (f) => kunci.endsWith('.${f.ekstensi}'),
        orElse: () => FormatBerkasSoal.mp3,
      );
      await ref.read(pemutarSuaraProvider).putar(isi, mime: format.mime);
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Image.memory(isi, semanticLabel: 'Gambar soal'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  });

  String? _validasi(Object? _) {
    if (_memproses) return 'Tunggu sampai berkasnya selesai diproses.';
    return widget.wajib && _kunci == null
        ? 'Soal Level 1 wajib punya rekaman suara.'
        : null;
  }

  @override
  Widget build(BuildContext context) {
    // Menjaga pemutar tetap hidup selama layar ini terbuka.
    if (_audio) ref.watch(pemutarSuaraProvider);
    final teks = Theme.of(context).textTheme;
    final nama = _audio ? 'rekaman suara' : 'gambar';
    final ada = _kunci != null;
    return FormField<void>(
      validator: _validasi,
      builder: (isian) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Ruang.r2,
        children: [
          Text(
            _audio
                ? 'Rekaman suara (MP3 atau Opus, paling besar 50 KB)'
                : 'Gambar (WebP, paling besar 30 KB, boleh kosong)',
            style: teks.bodyMedium,
          ),
          Text(
            _memproses
                ? 'Memproses berkas…'
                : ada
                ? 'Sudah terpasang.'
                : 'Belum ada $nama.',
            style: teks.bodySmall?.copyWith(color: WarnaJeniuzKids.tintaLembut),
          ),
          Wrap(
            spacing: Ruang.r2,
            runSpacing: Ruang.r1,
            children: [
              OutlinedButton.icon(
                onPressed: _memproses ? null : _pilih,
                icon: const Icon(IkonJeniuzKids.unggah),
                label: Text(ada ? 'Ganti $nama' : 'Pilih $nama'),
              ),
              if (ada) ...[
                TextButton.icon(
                  onPressed: _memproses ? null : _buka,
                  icon: Icon(
                    _audio ? IkonJeniuzKids.audio : IkonJeniuzKids.info,
                  ),
                  label: Text(_audio ? 'Dengarkan' : 'Lihat gambar'),
                ),
                TextButton.icon(
                  onPressed: _memproses ? null : () => _ganti(null),
                  icon: const Icon(IkonJeniuzKids.hapus),
                  label: Text('Lepas $nama'),
                ),
              ],
            ],
          ),
          if (_galat ?? isian.errorText case final pesan?) PesanGalat(pesan),
        ],
      ),
    );
  }
}
