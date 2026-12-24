import 'package:flutter/material.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart' show BabPaket;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Bar progres perkiraan dan peta bab bebas urutan (PRD §9 Layar 1). Bab yang
/// disarankan diberi bingkai aksi dan satu-satunya tombol "Mulai".
class PetaBabAnak extends StatelessWidget {
  const PetaBabAnak({
    super.key,
    required this.peta,
    required this.bab,
    required this.onBuka,
  });

  final PetaBab peta;

  /// Bab di Paket Offline, untuk judulnya.
  final List<BabPaket> bab;
  final ValueChanged<BabPaket> onBuka;

  @override
  Widget build(BuildContext context) {
    final judul = {for (final b in bab) b.id.uuid: b};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        Text(teksProgres(peta), style: TeksAnak.dasar),
        // Bar progres statis: tanpa nilai bawaan yang berputar terus.
        ClipRRect(
          borderRadius: const BorderRadius.all(RadiusJeniuzKids.penuh),
          child: LinearProgressIndicator(
            value: peta.progres / 100,
            minHeight: Ruang.r4,
            color: WarnaJeniuzKids.babTuntas,
            backgroundColor: WarnaJeniuzKids.permukaanRedup,
            semanticsLabel: 'Progres level',
          ),
        ),
        for (final b in peta.bab)
          if (judul[b.idBab] case final paket?)
            _KartuBab(bab: b, paket: paket, onBuka: () => onBuka(paket)),
      ],
    );
  }
}

/// Misalnya "8 dari 10 bab tuntas — 1 bab lagi menuju Siap Asesmen Ulang".
String teksProgres(PetaBab peta) {
  final awal = '${peta.jumlahBabTuntas} dari ${peta.jumlahBab} bab tuntas';
  if (peta.bab.any((b) => b.keadaan == KeadaanBab.wajibUlang)) {
    return '$awal — kerjakan dulu bab yang Wajib Ulang';
  }
  final lagi = peta.babLagiMenujuSiapAsesmenUlang;
  return lagi == 0
      ? '$awal — Siap Asesmen Ulang'
      : '$awal — $lagi bab lagi menuju Siap Asesmen Ulang';
}

GayaStatus gayaBab(KeadaanBab k) => switch (k) {
  KeadaanBab.tuntas => StatusJeniuzKids.babTuntas,
  KeadaanBab.wajibUlang => StatusJeniuzKids.babWajibUlang,
  KeadaanBab.siapDikerjakan => StatusJeniuzKids.babSiap,
};

class _KartuBab extends StatelessWidget {
  const _KartuBab({
    required this.bab,
    required this.paket,
    required this.onBuka,
  });

  final BabPeta bab;
  final BabPaket paket;
  final VoidCallback onBuka;

  @override
  Widget build(BuildContext context) {
    final skor = bab.skorBab;
    return Container(
      key: ValueKey('bab-${bab.nomorUrutBab}'),
      padding: const EdgeInsets.all(Ruang.r4),
      decoration: BoxDecoration(
        color: WarnaJeniuzKids.permukaan,
        borderRadius: const BorderRadius.all(RadiusJeniuzKids.besar),
        border: Border.all(
          color: bab.disarankan ? WarnaJeniuzKids.aksi : WarnaJeniuzKids.garis,
          width: bab.disarankan ? CincinFokus.tebal : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Ruang.r3,
        children: [
          Text(
            'Bab ${bab.nomorUrutBab}: ${paket.judulBab}',
            style: TeksAnak.tombol,
          ),
          Wrap(
            spacing: Ruang.r3,
            runSpacing: Ruang.r2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Lencana(gayaBab(bab.keadaan)),
              if (skor != null)
                Text('Skor terbaik ${skor.round()}', style: TeksAnak.label),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: bab.disarankan
                ? FilledButton.icon(
                    onPressed: onBuka,
                    icon: const Icon(IkonJeniuzKids.lanjut),
                    label: const Text('Mulai'),
                  )
                : OutlinedButton.icon(
                    onPressed: onBuka,
                    icon: const Icon(IkonJeniuzKids.lanjut),
                    label: Text(
                      bab.keadaan == KeadaanBab.siapDikerjakan
                          ? 'Kerjakan'
                          : 'Ulangi',
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
