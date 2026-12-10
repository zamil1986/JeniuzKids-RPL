import 'package:flutter/material.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

/// Label level siswa, mis. "Level 2"; [level] `null` = belum asesmen awal.
String labelLevel(Level? level) =>
    level == null ? 'Belum Asesmen Awal' : 'Level ${level.urutan}';

/// Level aktif siswa, `null` selama belum asesmen awal.
Level? levelSiswa(SiswaRombel siswa) => switch (siswa.idLevelAktif) {
  null => null,
  final kode => Level.dariKode(kode),
};

/// "Level 1, Progres Level 80%". Level tidak diberi warna.
class KeteranganLevel extends StatelessWidget {
  const KeteranganLevel(this.rombel, this.siswa, {super.key});

  final RingkasanRombel rombel;
  final SiswaRombel siswa;

  @override
  Widget build(BuildContext context) {
    final level = levelSiswa(siswa);
    return Text(
      level == null
          ? labelLevel(null)
          : '${labelLevel(level)}, Progres Level '
                '${_persen(siswa.persentaseProgres)}%',
    );
  }

  static String _persen(double p) =>
      p == p.roundToDouble() ? '${p.round()}' : '$p'.replaceAll('.', ',');
}
