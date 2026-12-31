import 'package:flutter/material.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Satu soal pilihan ganda untuk anak: teks bacaan, tombol "Dengarkan",
/// pertanyaan, dan tiga kartu jawaban A/B/C. Pakai di bawah tema `Register.anak`.
class BagianSoal extends StatelessWidget {
  const BagianSoal({
    super.key,
    required this.pertanyaan,
    required this.opsi,
    required this.pilihan,
    required this.onPilih,
    this.bacaan,
    this.punyaAudio = false,
    this.onDengarkan,
  });

  final String pertanyaan;

  /// Teks jawaban per huruf, berurutan: `{'A': ..., 'B': ..., 'C': ...}`.
  final Map<String, String> opsi;

  /// Huruf yang sedang dipilih.
  final String? pilihan;

  /// `null` mematikan semua kartu, mis. selama jawaban dikirim.
  final ValueChanged<String>? onPilih;

  /// Teks bacaan di atas pertanyaan; `null` atau kosong tidak ditampilkan.
  final String? bacaan;

  /// `false` menyembunyikan tombol "Dengarkan".
  final bool punyaAudio;

  /// `null` mematikan tombol "Dengarkan", mis. selama audio diambil.
  final VoidCallback? onDengarkan;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Ruang.r4,
        children: [
          if (bacaan case final bacaan? when bacaan.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(Ruang.r4),
              decoration: const BoxDecoration(
                color: WarnaJeniuzKids.permukaanRedup,
                borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
              ),
              child: Text(bacaan, style: TeksAnak.bacaan),
            ),
          if (punyaAudio)
            OutlinedButton.icon(
              onPressed: onDengarkan,
              icon: const Icon(IkonJeniuzKids.audio),
              label: const Text('Dengarkan'),
            ),
          Text(pertanyaan, style: Theme.of(context).textTheme.bodyLarge),
          for (final MapEntry(key: huruf, value: teks) in opsi.entries)
            _KartuJawaban(
              key: ValueKey('jawaban-$huruf'),
              huruf: huruf,
              teks: teks,
              dipilih: huruf == pilihan,
              onPressed: onPilih == null ? null : () => onPilih!(huruf),
            ),
        ],
      );
}

/// Pilihan ditandai tepi, latar, dan ikon centang, tidak hanya warna.
class _KartuJawaban extends StatelessWidget {
  const _KartuJawaban({
    super.key,
    required this.huruf,
    required this.teks,
    required this.dipilih,
    required this.onPressed,
  });

  final String huruf;
  final String teks;
  final bool dipilih;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
        inMutuallyExclusiveGroup: true,
        selected: dipilih,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.all(Ruang.r4),
            backgroundColor: dipilih
                ? WarnaJeniuzKids.aksiLembut
                : WarnaJeniuzKids.permukaan,
            side: dipilih
                ? const BorderSide(
                    color: WarnaJeniuzKids.aksi,
                    width: CincinFokus.tebal,
                  )
                : null,
          ),
          child: Row(
            spacing: Ruang.r3,
            children: [
              Text(huruf),
              Expanded(child: Text(teks)),
              if (dipilih)
                const Icon(IkonJeniuzKids.centang, color: WarnaJeniuzKids.aksi),
            ],
          ),
        ),
      );
}
