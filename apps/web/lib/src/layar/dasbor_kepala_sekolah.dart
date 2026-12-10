import 'package:flutter/material.dart';

import '../akun/sesi.dart';
import 'kerangka_dasbor.dart';

/// Layar 5: Dasbor Kepala Sekolah. Isinya dibangun di irisan berikutnya.
class DasborKepalaSekolah extends StatelessWidget {
  const DasborKepalaSekolah({super.key, required this.sesi});

  final Sesi sesi;

  @override
  Widget build(BuildContext context) => KerangkaDasbor(
    judul: 'Dasbor Kepala Sekolah',
    sesi: sesi,
    isi: const IsiBelumTersedia('Ringkasan sekolah akan tampil di sini.'),
  );
}
