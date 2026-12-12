import 'package:flutter/material.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

/// Catatan Pedagogis di Layar 4. Istilah klinis langsung disebut saat guru
/// mengetik (PRD §5.12); pemakainya mematikan tombol Sahkan dengan fungsi
/// domain yang sama.
class IsianCatatanPedagogis extends StatelessWidget {
  const IsianCatatanPedagogis({
    super.key,
    required this.pengatur,
    required this.onBerubah,
    this.alasanWajib,
  });

  final TextEditingController pengatur;
  final VoidCallback onBerubah;

  /// Ditampilkan sebagai galat selama catatan kosong; `null` = boleh kosong.
  final String? alasanWajib;

  String? get _galat {
    final istilah = istilahKlinisDalam(pengatur.text);
    if (istilah.isNotEmpty) {
      return 'Hapus istilah diagnosis ini: ${istilah.join(', ')}. Tulis apa '
          'yang sudah dan belum bisa dilakukan anak.';
    }
    return pengatur.text.trim().isEmpty ? alasanWajib : null;
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: pengatur,
    onChanged: (_) => onBerubah(),
    maxLines: null,
    decoration: InputDecoration(
      labelText: 'Catatan pedagogis',
      helperText: alasanWajib == null ? 'Boleh kosong' : null,
      errorText: _galat,
      errorMaxLines: daftarIstilahKlinis.length,
    ),
  );
}
