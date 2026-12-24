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
export 'src/akun/penyimpanan_sesi.dart';
export 'src/akun/sesi.dart';
export 'src/asesmen/layanan_asesmen_awal.dart';
export 'src/asesmen/layanan_asesmen_ulang.dart';
export 'src/demo/mode_demo.dart';
export 'src/klien.dart';
export 'src/materi/layanan_materi.dart';
export 'src/materi/pemilih_berkas.dart';
export 'src/pemutar_suara.dart';
export 'src/rombel/layanan_rombel.dart';
export 'src/sekolah/layanan_sekolah.dart';

/// Akar aplikasi: tema register Pendamping, lalu layar menurut sesi.
/// Sesi tersimpan sedang dipulihkan → layar memuat; tanpa sesi → Layar 0
/// (login); Guru Kelas → Layar 3; Kepala Sekolah → Layar 5.
class AplikasiSekolah extends ConsumerWidget {
  const AplikasiSekolah({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(sesiProvider);
    return MaterialApp(
      title: 'JeniuzKids Sekolah',
      debugShowCheckedModeBanner: false,
      theme: temaJeniuzKids(Register.pendamping),
      home: switch (status.value) {
        _ when status.isLoading => const _LayarMemuat(),
        null => const LayarLogin(),
        final Sesi sesi when sesi.peran == Peran.kepalaSekolah =>
          DasborKepalaSekolah(sesi: sesi),
        final Sesi sesi => DasborGuru(sesi: sesi),
      },
    );
  }
}

class _LayarMemuat extends StatelessWidget {
  const _LayarMemuat();

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}
