import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import 'keadaan/profil_anak_aktif.dart';
import 'keadaan/sesi.dart';
import 'keadaan/sinkronisasi.dart';
import 'layar/layar_dasbor_pendamping.dart';
import 'layar/layar_latihan_anak.dart';
import 'layar/layar_login.dart';
import 'layar/layar_perangkat_kelas.dart';

/// JeniuzKids (`apps/mobile`). Layar ditentukan oleh sesi, bukan oleh tumpukan
/// rute, sehingga tidak ada jalan pintas ke layar peran lain.
class JeniuzKidsApp extends StatelessWidget {
  const JeniuzKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JeniuzKids',
      debugShowCheckedModeBanner: false,
      theme: temaJeniuzKids(Register.pendamping),
      home: const _LayarMenurutPeran(),
    );
  }
}

class _LayarMenurutPeran extends ConsumerWidget {
  const _LayarMenurutPeran();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesi = ref.watch(sesiProvider);
    final profilAktif = ref.watch(profilAktifProvider);
    // Sinkronisasi otomatis tetap hidup di Layar 1 maupun Layar 2.
    ref.listen(sinkronisasiProvider, (_, _) {});
    return switch (sesi?.peran) {
      null => const LayarLogin(),
      Peran.perangkatKelas => Theme(
          data: temaJeniuzKids(Register.anak),
          child: const LayarPerangkatKelas(),
        ),
      // Sesi hanya dibuat untuk peran aplikasi ini (lihat SesiNotifier).
      // Profil Anak terbuka hanya setelah PIN-nya benar (Layar 0).
      _ when profilAktif != null => Theme(
          data: temaJeniuzKids(Register.anak),
          child: LayarLatihanAnak(profil: profilAktif),
        ),
      _ => const LayarDasborPendamping(),
    };
  }
}
