import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../asesmen/layanan_asesmen_awal.dart';
import '../../pemutar_suara.dart';
import '../../pesan_galat.dart';
import '../pesan_galat.dart';

/// Satu soal diagnostik: rekaman suara dan tiga pilihan. Jawaban benar tidak
/// ditandai, karena anak ikut melihat layar ini.
class KartuSoalDiagnostik extends ConsumerStatefulWidget {
  const KartuSoalDiagnostik({
    super.key,
    required this.nomor,
    required this.soal,
    required this.jawaban,
    required this.onBerubah,
  });

  final int nomor;
  final SoalDiagnostik soal;
  final String? jawaban;

  /// `null` = pilihan dibatalkan.
  final ValueChanged<String?> onBerubah;

  @override
  ConsumerState<KartuSoalDiagnostik> createState() =>
      _KartuSoalDiagnostikState();
}

class _KartuSoalDiagnostikState extends ConsumerState<KartuSoalDiagnostik> {
  Uint8List? _audio;
  bool _memuat = false;
  String? _galat;

  Future<void> _dengarkan() async {
    setState(() {
      _memuat = true;
      _galat = null;
    });
    try {
      final isi = _audio ??= await ref
          .read(layananAsesmenAwalProvider)
          .audioDiagnostik(widget.soal.id);
      if (!mounted) return;
      final format = formatBerkasSoal(isi) ?? FormatBerkasSoal.mp3;
      await ref.read(pemutarSuaraProvider).putar(isi, mime: format.mime);
    } catch (galat) {
      if (mounted) setState(() => _galat = pesanGalat(galat));
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final soal = widget.soal;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Ruang.r3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Ruang.r4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Ruang.r2,
                children: [
                  Text('${widget.nomor}. ${soal.pertanyaanTeks}'),
                  if (soal.adaAudio)
                    OutlinedButton.icon(
                      onPressed: _memuat ? null : _dengarkan,
                      icon: const Icon(IkonJeniuzKids.audio),
                      label: Text(
                        'Dengarkan',
                        semanticsLabel: 'Dengarkan soal ${widget.nomor}',
                      ),
                    ),
                  if (_galat case final pesan?) PesanGalat(pesan),
                ],
              ),
            ),
            RadioGroup<String>(
              groupValue: widget.jawaban,
              onChanged: widget.onBerubah,
              child: Column(
                children: [
                  for (final (huruf, isi) in [
                    ('A', soal.opsiA),
                    ('B', soal.opsiB),
                    ('C', soal.opsiC),
                  ])
                    RadioListTile<String>(
                      value: huruf,
                      toggleable: true,
                      title: Text('$huruf. $isi'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
