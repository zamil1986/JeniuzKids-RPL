import 'package:flutter/material.dart';

import '../akun/sesi.dart';
import 'kerangka_dasbor.dart';

/// Layar 3: Dasbor Guru. Isinya dibangun di irisan berikutnya (tiket 30, 39).
class DasborGuru extends StatelessWidget {
  const DasborGuru({super.key, required this.sesi});

  final Sesi sesi;

  @override
  Widget build(BuildContext context) => KerangkaDasbor(
    judul: 'Dasbor Guru',
    sesi: sesi,
    isi: const IsiBelumTersedia('Daftar siswa rombel akan tampil di sini.'),
  );
}
