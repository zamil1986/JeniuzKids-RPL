import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../pesan_galat.dart';
import '../rombel/layanan_rombel.dart';
import 'kerangka_formulir.dart';

/// Label status keanggotaan menurut glosarium.
String labelKeanggotaan(StatusKeanggotaan status) => switch (status) {
  StatusKeanggotaan.aktif => 'Aktif',
  StatusKeanggotaan.lulus => 'Lulus',
  StatusKeanggotaan.pindah => 'Pindah',
};

/// Tombol per siswa: menandai siswa aktif Lulus atau Pindah, atau
/// mengembalikan siswa Lulus/Pindah ke Aktif. Siswa yang sudah dianonimkan
/// tidak punya tombol.
class TombolStatusKeanggotaan extends ConsumerStatefulWidget {
  const TombolStatusKeanggotaan(this.rombel, this.siswa, {super.key});

  final RingkasanRombel rombel;
  final SiswaRombel siswa;

  @override
  ConsumerState<TombolStatusKeanggotaan> createState() =>
      _TombolStatusKeanggotaanState();
}

class _TombolStatusKeanggotaanState
    extends ConsumerState<TombolStatusKeanggotaan> {
  bool _memproses = false;

  Future<void> _pilih() async {
    final tujuan = await showDialog<StatusKeanggotaan>(
      context: context,
      builder: (_) => _DialogUbahStatus(widget.siswa),
    );
    if (tujuan != null) await _ubah(tujuan);
  }

  Future<void> _ubah(StatusKeanggotaan tujuan) async {
    if (!mounted) return;
    setState(() => _memproses = true);
    try {
      await ref
          .read(layananRombelProvider)
          .ubahStatusKeanggotaan(widget.siswa.id, tujuan);
      if (mounted) muatUlangDasborGuru(ref);
    } catch (galat) {
      if (!mounted) return;
      await tampilkanKabar(
        context,
        judul: 'Status belum berubah',
        isi: pesanGalat(galat),
      );
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.siswa.sudahDianonimkan) return const SizedBox.shrink();
    final aktif =
        widget.siswa.statusKeanggotaan == StatusKeanggotaan.aktif.kode;
    return TextButton(
      onPressed: _memproses
          ? null
          : aktif
          ? _pilih
          : () => _ubah(StatusKeanggotaan.aktif),
      child: Text(
        aktif ? 'Ubah status' : 'Kembalikan ke Aktif',
        semanticsLabel: aktif
            ? 'Ubah status ${widget.siswa.namaLengkap}'
            : 'Kembalikan ${widget.siswa.namaLengkap} ke Aktif',
      ),
    );
  }
}

class _DialogUbahStatus extends StatelessWidget {
  const _DialogUbahStatus(this.siswa);

  final SiswaRombel siswa;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Ubah status ${siswa.namaPanggilan}'),
    content: const Text(
      'Siswa yang Lulus atau Pindah tidak dihitung lagi dalam rombel dan '
      'tidak bisa berlatih. Anda masih bisa mengembalikannya ke Aktif selama '
      'rombel belum penuh dan datanya belum dianonimkan.',
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Batal'),
      ),
      for (final tujuan in [StatusKeanggotaan.lulus, StatusKeanggotaan.pindah])
        OutlinedButton(
          onPressed: () => Navigator.pop(context, tujuan),
          child: Text('Tandai ${labelKeanggotaan(tujuan)}'),
        ),
    ],
    actionsOverflowButtonSpacing: Ruang.r2,
  );
}
