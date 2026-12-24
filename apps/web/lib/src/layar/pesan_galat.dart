import 'package:flutter/material.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Pesan galat di layar mana pun: warna galat + ikon + teks, diumumkan ke
/// pembaca layar.
class PesanGalat extends StatelessWidget {
  const PesanGalat(this.pesan, {super.key});

  /// Biasanya hasil `pesanGalat(galat)`.
  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: WarnaJeniuzKids.galatLembut,
          borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Ruang.r3),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(IkonJeniuzKids.galat, color: WarnaJeniuzKids.galat),
              const SizedBox(width: Ruang.r2),
              Expanded(
                child: Text(
                  pesan,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: WarnaJeniuzKids.galat,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
