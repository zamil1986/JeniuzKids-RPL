import 'package:flutter/material.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Galat sistem: warna galat + ikon + teks (status tidak hanya lewat warna).
class PesanGalat extends StatelessWidget {
  const PesanGalat(this.pesan, {super.key});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme.error;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(IkonJeniuzKids.galat, color: warna),
        const SizedBox(width: Ruang.r2),
        Expanded(
          child: Text(
            pesan,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: warna),
          ),
        ),
      ],
    );
  }
}
