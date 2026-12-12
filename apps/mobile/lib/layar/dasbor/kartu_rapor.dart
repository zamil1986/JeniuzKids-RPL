import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../keadaan/klien.dart';
import '../../keadaan/profil.dart';
import '../../keadaan/sesi.dart';
import '../pesan_galat.dart';

/// Tab rapor anak terpilih di Layar 2, khusus wali (PRD §9, tiket 43): tabel
/// bab dengan Skor Bab dan status, lalu riwayat asesmen dengan Nilai Total
/// dan catatan guru. Hanya data anak itu, tanpa peringkat. Rapor dibaca dari
/// `pelaporan.raporSiswa` saat wali memintanya, jadi butuh sambungan.
class KartuRapor extends ConsumerStatefulWidget {
  const KartuRapor({super.key});

  @override
  ConsumerState<KartuRapor> createState() => _KartuRaporState();
}

class _KartuRaporState extends ConsumerState<KartuRapor> {
  /// Rapor terakhir yang dimuat; hanya ditampilkan untuk anak yang sama.
  RaporSiswa? _rapor;
  String? _idDimuat;
  bool _memuat = false;
  String? _galat;

  Future<void> _muat(String idSiswa) async {
    setState(() {
      _memuat = true;
      _galat = null;
      _idDimuat = idSiswa;
      _rapor = null;
    });
    RaporSiswa? rapor;
    String? galat;
    try {
      await ref.read(manajerTokenProvider).restore();
      rapor = await ref
          .read(klienProvider)
          .pelaporan
          .raporSiswa(UuidValue.fromString(idSiswa));
    } on GalatJeniuzKids catch (g) {
      galat = g.pesan;
    } on Exception {
      galat =
          'Belum tersambung ke server. Rapor hanya bisa dibuka saat HP '
          'tersambung.';
    }
    // Wali sudah memilih anak lain selama menunggu.
    if (!mounted || _idDimuat != idSiswa) return;
    setState(() {
      _memuat = false;
      _rapor = rapor;
      _galat = galat;
    });
  }

  @override
  Widget build(BuildContext context) {
    final peran = ref.watch(sesiProvider.select((s) => s?.peran));
    final profil = ref.watch(profilTerpilihProvider);
    if (peran != Peran.wali || profil == null) return const SizedBox.shrink();
    final teks = Theme.of(context).textTheme;
    final untukAnakIni = _idDimuat == profil.idSiswa;
    final rapor = untukAnakIni ? _rapor : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r3,
          children: [
            Text('Rapor ${profil.namaPanggilan}', style: teks.titleLarge),
            if (rapor == null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FilledButton.icon(
                  onPressed: _memuat && untukAnakIni
                      ? null
                      : () => _muat(profil.idSiswa),
                  icon: const Icon(IkonJeniuzKids.literasi),
                  label: const Text('Lihat rapor'),
                ),
              ),
            if (untukAnakIni && _memuat) const LinearProgressIndicator(),
            if (untukAnakIni && _galat != null) PesanGalat(_galat!),
            if (rapor != null) ..._isiRapor(context, rapor),
          ],
        ),
      ),
    );
  }

  List<Widget> _isiRapor(BuildContext context, RaporSiswa rapor) {
    final teks = Theme.of(context).textTheme;
    final catatan = [
      for (final a in rapor.riwayatAsesmen)
        if (a.catatanPedagogis case final isi?)
          'Catatan guru, ${tulisTanggal(a.waktuPengesahan)}: $isi',
    ];
    return [
      Text(
        rapor.idLevelAktif == null
            ? 'Belum ada level: menunggu asesmen awal guru.'
            : '${labelLevel(rapor.idLevelAktif!)}, Progres Level '
                  '${tulisAngka(rapor.persentaseProgres)}%',
        style: teks.bodyLarge,
      ),
      Text(
        labelStatusBelajar(StatusBelajar.dariKode(rapor.statusBelajar)),
        style: teks.bodyMedium,
      ),
      Text('Bab', style: teks.titleMedium),
      if (rapor.bab.isEmpty)
        Text('Belum ada bab untuk dilatih.', style: teks.bodyMedium)
      else
        _Gulir(
          child: DataTable(
            key: const ValueKey('tabel-bab-rapor'),
            columns: const [
              DataColumn(label: Text('Bab')),
              DataColumn(label: Text('Kompetensi')),
              DataColumn(label: Text('Skor Bab'), numeric: true),
              DataColumn(label: Text('Status')),
            ],
            rows: [
              for (final b in rapor.bab)
                DataRow(
                  cells: [
                    DataCell(Text('Bab ${b.nomorUrutBab} ${b.judulBab}')),
                    DataCell(
                      Text(
                        labelKompetensi(
                          Kompetensi.dariKode(b.kategoriKompetensi),
                        ),
                      ),
                    ),
                    DataCell(
                      Text(b.skorBab == null ? '-' : tulisAngka(b.skorBab!)),
                    ),
                    DataCell(_lencanaBab(b)),
                  ],
                ),
            ],
          ),
        ),
      Text('Riwayat asesmen', style: teks.titleMedium),
      if (rapor.riwayatAsesmen.isEmpty)
        Text('Belum ada asesmen yang disahkan guru.', style: teks.bodyMedium)
      else
        _Gulir(
          child: DataTable(
            key: const ValueKey('tabel-riwayat-rapor'),
            columns: const [
              DataColumn(label: Text('Tanggal')),
              DataColumn(label: Text('Asesmen')),
              DataColumn(label: Text('Hasil')),
              DataColumn(label: Text('Nilai Total'), numeric: true),
            ],
            rows: [
              for (final a in rapor.riwayatAsesmen)
                DataRow(
                  cells: [
                    DataCell(Text(tulisTanggal(a.waktuPengesahan))),
                    DataCell(
                      Text(
                        a.jenisAsesmen == 'ASESMEN_AWAL'
                            ? 'Asesmen Awal'
                            : 'Asesmen Ulang',
                      ),
                    ),
                    DataCell(Text(labelHasilAsesmen(a))),
                    DataCell(Text(tulisAngka(a.nilaiTotal))),
                  ],
                ),
            ],
          ),
        ),
      for (final c in catatan) Text(c, style: teks.bodyMedium),
    ];
  }
}

/// Tabel lebih lebar dari layar HP digeser ke samping, bukan terpotong.
class _Gulir extends StatelessWidget {
  const _Gulir({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      SingleChildScrollView(scrollDirection: Axis.horizontal, child: child);
}

Widget _lencanaBab(BabRapor b) {
  if (b.isTuntas) return const Lencana(StatusJeniuzKids.babTuntas);
  if (b.wajibUlangRemedial) {
    return const Lencana(StatusJeniuzKids.babWajibUlang);
  }
  return Lencana(
    StatusJeniuzKids.babSiap,
    label: b.skorBab == null ? 'Belum dikerjakan' : 'Belum tuntas',
  );
}

/// "Level 1" dari `Level.kode`.
String labelLevel(String kode) => 'Level ${Level.dariKode(kode).urutan}';

String labelStatusBelajar(StatusBelajar status) => switch (status) {
  StatusBelajar.belumAsesmenAwal => 'Menunggu asesmen awal',
  StatusBelajar.berlatih => 'Berlatih',
  StatusBelajar.siapAsesmenUlang => StatusJeniuzKids.siapAsesmenUlang.label,
  StatusBelajar.remedialBab => StatusJeniuzKids.remedialBab.label,
  StatusBelajar.lulusFase => StatusJeniuzKids.lulusFase.label,
};

String labelKompetensi(Kompetensi k) => switch (k) {
  Kompetensi.literasi => 'Literasi',
  Kompetensi.numerasi => 'Numerasi',
};

/// Keputusan asesmen dalam kalimat pendek, mis. "Naik ke Level 2".
String labelHasilAsesmen(AsesmenRapor a) {
  final hasil = a.idLevelHasil == null ? null : labelLevel(a.idLevelHasil!);
  return switch (KeputusanAsesmen.dariKode(a.keputusanAsesmen)) {
    KeputusanAsesmen.penetapanLevelAwal => 'Level awal: $hasil',
    KeputusanAsesmen.naikLevel => 'Naik ke $hasil',
    KeputusanAsesmen.lulusFase => StatusJeniuzKids.lulusFase.label,
    KeputusanAsesmen.tetapPadaLevelRemedial =>
      'Tetap di $hasil, ${StatusJeniuzKids.remedialBab.label}',
  };
}

/// Angka gaya Indonesia tanpa nol berlebih: 80 → "80", 42.5 → "42,5".
String tulisAngka(double nilai) {
  final dibulatkan = bulatkanDuaDesimal(nilai);
  if (dibulatkan == dibulatkan.truncateToDouble()) {
    return '${dibulatkan.toInt()}';
  }
  var teks = dibulatkan.toStringAsFixed(2);
  if (teks.endsWith('0')) teks = teks.substring(0, teks.length - 1);
  return teks.replaceAll('.', ',');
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

/// Tanggal pendek menurut jam HP, mis. "20 Jul 2026".
String tulisTanggal(DateTime waktu) {
  final t = waktu.toLocal();
  return '${t.day} ${_bulan[t.month - 1]} ${t.year}';
}
