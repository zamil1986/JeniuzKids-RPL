import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../keadaan/profil.dart';
import '../ganti_profil/lembar_ganti_profil.dart';

/// Pintu Layar 2 ke "Ganti Profil Anak": pendamping menyerahkan HP ke anak,
/// lalu anak memilih namanya dan mengetik PIN.
class TombolGantiProfil extends ConsumerWidget {
  const TombolGantiProfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilPendampingProvider).value ?? const [];
    if (profil.isEmpty) return const SizedBox.shrink();
    return FilledButton.icon(
      onPressed: () => bukaLembarGantiProfil(context),
      icon: const Icon(IkonJeniuzKids.gantiTeman),
      label: const Text('Ganti Profil Anak'),
    );
  }
}
