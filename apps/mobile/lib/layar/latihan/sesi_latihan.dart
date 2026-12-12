import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart' show BabPaket;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../data/simpanan_paket.dart';
import '../../keadaan/jam.dart';
import '../../keadaan/latihan.dart';
import '../../keadaan/pemutar_audio.dart';
import '../../keadaan/sesi.dart';
import '../bagian_soal.dart';

/// Satu Percobaan Latihan untuk satu bab: soal satu per satu, lalu bintang
/// dan skor. Percobaan baru disimpan ke Antrean Tertunda setelah soal
/// terakhir; keluar di tengah jalan tidak menyimpan apa pun.
class SesiLatihan extends ConsumerStatefulWidget {
  const SesiLatihan({
    super.key,
    required this.idSiswa,
    required this.bab,
    required this.paket,
    required this.onSelesai,
  });

  final String idSiswa;
  final BabPaket bab;
  final PaketTersimpan paket;

  /// Kembali ke peta bab.
  final VoidCallback onSelesai;

  @override
  ConsumerState<SesiLatihan> createState() => _SesiLatihanState();
}

class _SesiLatihanState extends ConsumerState<SesiLatihan> {
  late List<String?> _jawaban;
  var _nomor = 0;
  var _menyimpan = false;
  String? _pesanAudio;
  PercobaanLatihan? _hasil;
  late final PemutarAudio _pemutar;

  @override
  void initState() {
    super.initState();
    _pemutar = ref.read(pemutarAudioProvider);
    _mulaiUlang();
  }

  @override
  void dispose() {
    unawaited(_pemutar.berhenti());
    super.dispose();
  }

  void _mulaiUlang() {
    _jawaban = List.filled(widget.bab.soal.length, null);
    _nomor = 0;
    _hasil = null;
    _pesanAudio = null;
  }

  Future<void> _dengarkan() async {
    final berkas = widget.paket.audio(widget.bab.soal[_nomor]);
    if (berkas == null) return;
    setState(() => _pesanAudio = null);
    try {
      await _pemutar.putar(AudioBerkas(berkas.path));
    } on GagalMemutarAudio {
      if (mounted) {
        setState(
          () => _pesanAudio = 'Suaranya belum bisa diputar. Baca soalnya, ya.',
        );
      }
    }
  }

  Future<void> _lanjut() async {
    unawaited(_pemutar.berhenti());
    if (_nomor < widget.bab.soal.length - 1) {
      setState(() {
        _nomor++;
        _pesanAudio = null;
      });
      return;
    }
    final idPendamping = ref.read(sesiProvider)?.idPengguna;
    if (idPendamping == null || _menyimpan) return;
    setState(() => _menyimpan = true);
    final hasil = await ref
        .read(simpananLatihanProvider)
        .simpan(
          idSiswa: widget.idSiswa,
          idPendamping: idPendamping,
          idBab: widget.bab.id.uuid,
          jawaban: _jawaban,
          kunci: [for (final s in widget.bab.soal) s.kunciJawaban],
          waktuKerjaAsli: ref.read(jamProvider)(),
        );
    if (!mounted) return;
    setState(() {
      _menyimpan = false;
      _hasil = hasil;
    });
  }

  @override
  Widget build(BuildContext context) {
    final judul = Text(
      'Bab ${widget.bab.nomorUrutBab}: ${widget.bab.judulBab}',
      style: TeksAnak.judul,
    );
    if (_hasil case final hasil?) {
      return _Hasil(
        judul: judul,
        hasil: hasil,
        ambangLulusBab: widget.bab.ambangLulusBab,
        onUlangi: () => setState(_mulaiUlang),
        onSelesai: widget.onSelesai,
      );
    }
    final soal = widget.bab.soal[_nomor];
    final terakhir = _nomor == widget.bab.soal.length - 1;
    final bacaan = widget.bab.teksBacaan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: widget.onSelesai,
            icon: const Icon(IkonJeniuzKids.kembali),
            label: const Text('Peta Bab'),
          ),
        ),
        judul,
        Text(
          'Soal ${_nomor + 1} dari ${widget.bab.soal.length}',
          style: TeksAnak.label,
        ),
        if (bacaan != null && bacaan.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(Ruang.r4),
            decoration: const BoxDecoration(
              color: WarnaJeniuzKids.permukaanRedup,
              borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
            ),
            child: Text(bacaan, style: TeksAnak.bacaan),
          ),
        BagianSoal(
          key: ValueKey(soal.id),
          pertanyaan: soal.pertanyaanTeks,
          opsi: {'A': soal.opsiA, 'B': soal.opsiB, 'C': soal.opsiC},
          pilihan: _jawaban[_nomor],
          onPilih: _menyimpan
              ? null
              : (huruf) => setState(() => _jawaban[_nomor] = huruf),
          punyaAudio: widget.paket.audio(soal) != null,
          onDengarkan: _dengarkan,
        ),
        if (_pesanAudio case final pesan?) Text(pesan, style: TeksAnak.dasar),
        FilledButton.icon(
          onPressed: _jawaban[_nomor] == null || _menyimpan ? null : _lanjut,
          icon: Icon(terakhir ? IkonJeniuzKids.centang : IkonJeniuzKids.lanjut),
          label: Text(terakhir ? 'Selesai' : 'Lanjut'),
        ),
      ],
    );
  }
}

class _Hasil extends StatelessWidget {
  const _Hasil({
    required this.judul,
    required this.hasil,
    required this.ambangLulusBab,
    required this.onUlangi,
    required this.onSelesai,
  });

  final Widget judul;
  final PercobaanLatihan hasil;
  final double ambangLulusBab;
  final VoidCallback onUlangi;
  final VoidCallback onSelesai;

  @override
  Widget build(BuildContext context) {
    final bintang = jumlahBintang(
      skor: hasil.skor,
      ambangLulusBab: ambangLulusBab,
    );
    final tuntas = percobaanTuntas(
      skor: hasil.skor,
      ambangLulusBab: ambangLulusBab,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        judul,
        Semantics(
          label: '$bintang dari 3 bintang',
          child: ExcludeSemantics(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: Ruang.r2,
              children: [
                for (var i = 0; i < 3; i++)
                  Icon(
                    i < bintang
                        ? IkonJeniuzKids.bintang
                        : IkonJeniuzKids.bintangKosong,
                    size: TargetSentuh.anak,
                    color: WarnaJeniuzKids.babWajibUlang,
                  ),
              ],
            ),
          ),
        ),
        Text(
          'Skor ${_angka(hasil.skor)}',
          style: TeksAnak.judul,
          textAlign: TextAlign.center,
        ),
        Text(
          tuntas
              ? 'Hebat! Bab ini tuntas.'
              : 'Benar ${hasil.jumlahBenar} dari ${hasil.jumlahSoal}. '
                    'Ayo coba lagi!',
          style: TeksAnak.dasar,
          textAlign: TextAlign.center,
        ),
        Text(
          'Latihanmu sudah tersimpan di HP ini.',
          style: TeksAnak.label,
          textAlign: TextAlign.center,
        ),
        OutlinedButton.icon(
          onPressed: onUlangi,
          icon: const Icon(IkonJeniuzKids.sinkronkan),
          label: const Text('Ulangi Bab Ini'),
        ),
        FilledButton.icon(
          onPressed: onSelesai,
          icon: const Icon(IkonJeniuzKids.kembali),
          label: const Text('Kembali ke Peta Bab'),
        ),
      ],
    );
  }
}

/// Skor tanpa desimal bila bulat, mis. 80 atau 66,67.
String _angka(double skor) => skor == skor.roundToDouble()
    ? skor.round().toString()
    : skor.toStringAsFixed(2).replaceAll('.', ',');
