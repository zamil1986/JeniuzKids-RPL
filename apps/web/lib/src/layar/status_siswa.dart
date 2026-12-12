/// Lencana status dan "terakhir sinkron" seorang siswa di Dasbor Guru
/// (PRD §9 Layar 3, tiket 39). Status tidak pernah berwarna merah: merah
/// hanya untuk galat sistem.
library;

import 'package:flutter/material.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// "Remedial Bab 4 dan 10"; tanpa nomor cukup "Remedial Bab".
String labelRemedialBab(List<int> nomorBab) => switch (nomorBab) {
  [] => StatusJeniuzKids.remedialBab.label,
  [final satu] => '${StatusJeniuzKids.remedialBab.label} $satu',
  [...final awal, final akhir] =>
    '${StatusJeniuzKids.remedialBab.label} ${awal.join(', ')}'
        '${awal.length > 1 ? ',' : ''} dan $akhir',
};

/// Lencana status belajar siswa dan penanda Perlu Pendampingan Khusus.
/// `null` bila siswa sedang Berlatih tanpa penanda. Tombol Buat Token untuk
/// Siap Asesmen Ulang dipasang tiket 42 di `slotTombolSiswa`.
class LencanaStatusSiswa extends StatelessWidget {
  const LencanaStatusSiswa._(this.siswa);

  final SiswaRombel siswa;

  static Widget? baru(RingkasanRombel rombel, SiswaRombel siswa) {
    final ada = _lencana(siswa);
    return ada.isEmpty ? null : LencanaStatusSiswa._(siswa);
  }

  static List<Lencana> _lencana(SiswaRombel siswa) => [
    ?switch (StatusBelajar.dariKode(siswa.statusBelajar)) {
      StatusBelajar.belumAsesmenAwal => const Lencana(
        StatusJeniuzKids.ujiAsesmenAwal,
      ),
      StatusBelajar.siapAsesmenUlang => const Lencana(
        StatusJeniuzKids.siapAsesmenUlang,
      ),
      StatusBelajar.remedialBab => Lencana(
        StatusJeniuzKids.remedialBab,
        label: labelRemedialBab(siswa.nomorBabRemedial),
      ),
      StatusBelajar.lulusFase => const Lencana(StatusJeniuzKids.lulusFase),
      StatusBelajar.berlatih => null,
    },
    if (siswa.perluPendampinganKhusus)
      const Lencana(StatusJeniuzKids.perluPendampinganKhusus),
  ];

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: Ruang.r2,
    runSpacing: Ruang.r1,
    children: _lencana(siswa),
  );
}

const _bulan = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

/// "12 Des 2026, 09.05" menurut jam peramban.
String labelWaktuSinkron(DateTime waktu) {
  final t = waktu.toLocal();
  String duaAngka(int n) => '$n'.padLeft('00'.length, '0');
  return '${t.day} ${_bulan[t.month - 1]} ${t.year}, '
      '${duaAngka(t.hour)}.${duaAngka(t.minute)}';
}

/// Kolom "terakhir sinkron" per perangkat pendamping, terbaru dulu (urutan
/// dari server).
class KeteranganSinkron extends StatelessWidget {
  const KeteranganSinkron(this.rombel, this.siswa, {super.key});

  final RingkasanRombel rombel;
  final SiswaRombel siswa;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final perangkat = [
      for (final p in siswa.sinkronPerangkat)
        '${p.idPerangkat} ${labelWaktuSinkron(p.terakhirSinkron)}',
    ];
    return Text(
      perangkat.isEmpty
          ? 'Belum pernah sinkron'
          : 'Terakhir sinkron: ${perangkat.join('; ')}',
      style: teks.bodySmall?.copyWith(color: WarnaJeniuzKids.tintaLembut),
    );
  }
}
