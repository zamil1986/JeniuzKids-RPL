import 'package:flutter/material.dart';

import 'status.dart';
import 'teks.dart';
import 'tema.dart';
import 'ukuran.dart';

/// Lencana satu status: ikon + label di atas latar lembut, tidak pernah warna
/// saja. Ukuran teksnya mengikuti register tema.
class Lencana extends StatelessWidget {
  const Lencana(this.gaya, {super.key, this.label});

  final GayaStatus gaya;

  /// Pengganti [GayaStatus.label] bila perlu rincian, mis.
  /// "Remedial Bab 4 dan 10".
  final String? label;

  @override
  Widget build(BuildContext context) {
    final register = Theme.of(context).extension<RegisterTampilan>()!.register;
    final teks = switch (register) {
      Register.anak => TeksAnak.label,
      Register.pendamping => TeksPendamping.keterangan,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: gaya.warnaLatar,
        border: Border.all(color: gaya.warna),
        borderRadius: const BorderRadius.all(RadiusJeniuzKids.kecil),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Ruang.r2,
          vertical: Ruang.r1,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ikon memakai warna teks: amber `warna` terlalu pucat di latarnya.
            Icon(gaya.ikon, color: gaya.warnaTeks, size: teks.fontSize),
            const SizedBox(width: Ruang.r1),
            Flexible(
              child: Text(
                label ?? gaya.label,
                style: teks.copyWith(color: gaya.warnaTeks),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
