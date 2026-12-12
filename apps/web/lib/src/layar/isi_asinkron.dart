import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../pesan_galat.dart';
import 'pesan_galat.dart';

/// Isi dari server: memuat, pesan galat dengan "Coba lagi", atau data. Data
/// lama tetap tampil selama dimuat ulang, juga bila muat ulangnya gagal.
class IsiAsinkron<T> extends StatelessWidget {
  const IsiAsinkron({
    super.key,
    required this.nilai,
    required this.cobaLagi,
    required this.isi,
  });

  final AsyncValue<T> nilai;
  final VoidCallback cobaLagi;
  final Widget Function(T data) isi;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Ruang.r4,
    children: [
      if (nilai.hasError && !nilai.isLoading) ...[
        PesanGalat(pesanGalat(nilai.error!)),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: cobaLagi,
            icon: const Icon(IkonJeniuzKids.sinkronkan),
            label: const Text('Coba lagi'),
          ),
        ),
      ],
      if (nilai.hasValue)
        isi(nilai.requireValue)
      else if (nilai.isLoading)
        const Center(child: CircularProgressIndicator()),
    ],
  );
}
