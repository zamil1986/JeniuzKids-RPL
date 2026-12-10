/// JeniuzKids Sekolah (`apps/web`): website Guru Kelas dan Kepala Sekolah.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import 'src/akun/sesi.dart';
import 'src/layar/dasbor_guru.dart';
import 'src/layar/dasbor_kepala_sekolah.dart';
import 'src/layar/layar_login.dart';

export 'src/akun/layanan_akun.dart';
export 'src/akun/sesi.dart';

/// Akar aplikasi: tema register Pendamping, lalu layar menurut sesi.
/// Tanpa sesi → Layar 0 (login); Guru Kelas → Layar 3; Kepala Sekolah →
/// Layar 5.
class AplikasiSekolah extends ConsumerWidget {
  const AplikasiSekolah({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesi = ref.watch(sesiProvider);
    return MaterialApp(
      title: 'JeniuzKids Sekolah',
      debugShowCheckedModeBanner: false,
      theme: temaJeniuzKids(Register.pendamping),
      home: switch (sesi) {
        null => const LayarLogin(),
        Sesi(peran: Peran.kepalaSekolah) => DasborKepalaSekolah(sesi: sesi),
        Sesi() => DasborGuru(sesi: sesi),
      },
    );
  }
}
