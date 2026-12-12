import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../data/basis_data.dart';
import '../keadaan/profil_anak_aktif.dart';
import 'ganti_profil/lembar_ganti_profil.dart';

/// Layar 1: Latihan Anak untuk profil yang dibuka dengan PIN. Sapaan, tombol
/// Ganti Teman, dan antrean milik profil ini saja. Peta bab dan area soal
/// diisi tiket 35.
class LayarLatihanAnak extends ConsumerWidget {
  const LayarLatihanAnak({super.key, required this.profil});

  final BarisProfilAnak profil;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final antrean = ref.watch(antreanProfilAktifProvider).value ?? const [];
    final tertunda = antrean
        .where((a) => a.status == StatusAntrean.tertunda)
        .length;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Ruang.r6),
          children: [
            Row(
              spacing: Ruang.r4,
              children: [
                AvatarProfil(
                  avatar: avatarUntuk(profil.idSiswa),
                  inisial: profil.namaPanggilan,
                  ukuran: 72,
                ),
                Expanded(
                  child: Text(
                    'Halo, ${profil.namaPanggilan}!',
                    style: TeksAnak.judul,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Ruang.r2),
            Text(keteranganProfil(profil), style: TeksAnak.dasar),
            const SizedBox(height: Ruang.r4),
            Text(
              tertunda == 0
                  ? 'Semua latihanmu sudah terkirim.'
                  : '$tertunda latihan menunggu dikirim.',
              style: TeksAnak.dasar,
            ),
            const SizedBox(height: Ruang.r6),
            OutlinedButton.icon(
              onPressed: () => bukaLembarGantiProfil(context),
              icon: const Icon(IkonJeniuzKids.gantiTeman),
              label: const Text('Ganti Teman'),
            ),
            const SizedBox(height: Ruang.r4),
            TextButton.icon(
              onPressed: ref.read(idProfilAktifProvider.notifier).tutup,
              icon: const Icon(IkonJeniuzKids.keluar),
              label: const Text('Selesai, kembalikan ke pendamping'),
            ),
          ],
        ),
      ),
    );
  }
}
