import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../keadaan/profil.dart';
import '../../keadaan/sesi.dart';

/// Pemilih anak (wali) atau Siswa Binaan (Relawan TBM) di Layar 2. Bagian
/// lain membaca pilihannya dari `profilTerpilihProvider`. Daftarnya dari HP,
/// jadi tetap bisa dipakai offline.
class PemilihProfil extends ConsumerWidget {
  const PemilihProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilPendampingProvider).value ?? const [];
    if (profil.isEmpty) return const SizedBox.shrink();
    final terpilih = ref.watch(profilTerpilihProvider);
    final peran = ref.watch(sesiProvider.select((s) => s?.peran));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Ruang.r2,
      children: [
        Text(
          peran == Peran.relawanTbm ? 'Pilih Siswa Binaan' : 'Pilih anak',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Wrap(
          spacing: Ruang.r2,
          runSpacing: Ruang.r2,
          children: [
            for (final p in profil)
              ChoiceChip(
                label: Text(p.namaPanggilan),
                selected: p.idSiswa == terpilih?.idSiswa,
                onSelected: (_) =>
                    ref.read(pilihanProfilProvider.notifier).pilih(p.idSiswa),
              ),
          ],
        ),
      ],
    );
  }
}
