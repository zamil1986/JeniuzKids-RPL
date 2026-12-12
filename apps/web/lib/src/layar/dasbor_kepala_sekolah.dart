import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../akun/sesi.dart';
import '../pesan_galat.dart';
import '../sekolah/layanan_sekolah.dart';
import 'isi_asinkron.dart';
import 'kerangka_dasbor.dart';
import 'kerangka_formulir.dart';
import 'status_keanggotaan.dart';

/// Layar 5: Dasbor Kepala Sekolah (PRD §9). Tabel agregat per rombel, panel
/// Metrik Dampak, dan panel siswa Lulus/Pindah dengan tombol Anonimkan. Tidak
/// ada skor atau urutan per siswa, jadi tidak ada peringkat.
class DasborKepalaSekolah extends ConsumerWidget {
  const DasborKepalaSekolah({super.key, required this.sesi});

  final Sesi sesi;

  @override
  Widget build(BuildContext context, WidgetRef ref) => KerangkaDasbor(
    judul: 'Dasbor Kepala Sekolah',
    sesi: sesi,
    isi: SingleChildScrollView(
      child: IsiAsinkron(
        nilai: ref.watch(dasborSekolahProvider),
        cobaLagi: () => ref.invalidate(dasborSekolahProvider),
        isi: (dasbor) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Ruang.r6,
          children: [
            _TabelRombel(dasbor.rombel),
            _PanelMetrik(dasbor.metrik),
            _PanelSiswaKeluar(dasbor.siswaKeluar),
          ],
        ),
      ),
    ),
  );
}

const _namaBulan = [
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

/// Tanggal pendek waktu setempat, mis. "3 Des 2026".
String tulisTanggal(DateTime waktu) {
  final t = waktu.toLocal();
  return '${t.day} ${_namaBulan[t.month - 1]} ${t.year}';
}

/// Persen dengan koma desimal, mis. "76,92%" atau "50%". Nilainya sudah
/// dibulatkan dua desimal oleh server.
String tulisPersen(double persen) => persen == persen.roundToDouble()
    ? '${persen.round()}%'
    : '${persen.toString().replaceAll('.', ',')}%';

/// "Ditandai Pindah oleh Ibu Siti Aminah, 3 Des 2026".
String tulisJejak(JejakRingkas jejak) {
  final aksi = switch (JenisPerubahan.dariKode(jejak.jenisPerubahan)) {
    JenisPerubahan.aktif => 'Dikembalikan ke Aktif',
    JenisPerubahan.lulus => 'Ditandai Lulus',
    JenisPerubahan.pindah => 'Ditandai Pindah',
    JenisPerubahan.anonimisasi => 'Dianonimkan',
  };
  return '$aksi oleh ${jejak.namaPelaku}, ${tulisTanggal(jejak.waktu)}';
}

class _Judul extends StatelessWidget {
  const _Judul(this.teks);

  final String teks;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(teks, style: Theme.of(context).textTheme.titleLarge),
  );
}

class _TabelRombel extends StatelessWidget {
  const _TabelRombel(this.rombel);

  final List<RombelSekolah> rombel;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Ruang.r3,
    children: [
      const _Judul('Ringkasan rombel'),
      if (rombel.isEmpty)
        const IsiBelumTersedia('Belum ada rombel di sekolah ini.')
      else
        Card(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Rombel')),
                DataColumn(label: Text('Guru Kelas')),
                DataColumn(label: Text('Siswa aktif / kuota')),
                DataColumn(label: Text('Persetujuan wali')),
                DataColumn(label: Text('Belum asesmen awal'), numeric: true),
                DataColumn(label: Text('Level 1'), numeric: true),
                DataColumn(label: Text('Level 2'), numeric: true),
                DataColumn(label: Text('Level 3'), numeric: true),
              ],
              rows: [
                for (final r in rombel)
                  DataRow(
                    cells: [
                      DataCell(Text('${r.namaRombel} (${r.tahunAjaran})')),
                      DataCell(Text(r.namaGuru)),
                      DataCell(
                        Text(
                          r.kuotaDipatuhi
                              ? '${r.jumlahSiswaAktif} / ${r.kuotaMaksimal}'
                              : '${r.jumlahSiswaAktif} / ${r.kuotaMaksimal} '
                                    '(melebihi kuota)',
                        ),
                      ),
                      DataCell(
                        Text(
                          '${r.jumlahDisetujui} dari ${r.jumlahSiswaAktif} '
                          '(${tulisPersen(r.persentasePersetujuan)})',
                        ),
                      ),
                      DataCell(Text('${r.belumAsesmenAwal}')),
                      DataCell(Text('${r.jumlahLevel1}')),
                      DataCell(Text('${r.jumlahLevel2}')),
                      DataCell(Text('${r.jumlahLevel3}')),
                    ],
                  ),
              ],
            ),
          ),
        ),
    ],
  );
}

/// MD-02 dan MD-04 dari data yang benar-benar ada di server, beserta
/// jaminannya (keputusan K8). Tidak ada angka ukur buatan.
class _PanelMetrik extends StatelessWidget {
  const _PanelMetrik(this.metrik);

  final MetrikDampak metrik;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final sinkron = switch (metrik.sinkronTerakhir) {
      null => 'Belum ada HP yang mengirim hasil latihan.',
      final waktu => 'Sinkron terakhir ${tulisTanggal(waktu)}.',
    };
    Widget butir(String judul, String angka, String jaminan) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Ruang.r1,
      children: [
        Text(judul, style: teks.titleMedium),
        Text(angka, style: teks.bodyLarge),
        Text(
          jaminan,
          style: teks.bodyMedium?.copyWith(color: WarnaJeniuzKids.tintaLembut),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r3,
      children: [
        const _Judul('Metrik Dampak'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Ruang.r4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Ruang.r4,
              children: [
                butir(
                  'Hasil latihan tidak hilang (MD-02)',
                  'Server sudah menerima ${metrik.jumlahPercobaanDiterima} '
                      'hasil latihan dari ${metrik.jumlahPerangkat} HP. '
                      '$sinkron',
                  'Setiap hasil latihan disimpan di HP sampai server '
                      'mengonfirmasi penerimaannya, dan hasil yang sama '
                      'tidak dihitung dua kali.',
                ),
                butir(
                  'Kesiapan asesmen ulang langsung terlihat (MD-04)',
                  'Saat ini ${metrik.jumlahSiapAsesmenUlang} siswa Siap '
                      'Asesmen Ulang.',
                  'Status belajar dihitung ulang di server saat hasil '
                      'latihan diterima, dalam penyimpanan yang sama.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PanelSiswaKeluar extends StatelessWidget {
  const _PanelSiswaKeluar(this.siswa);

  final List<SiswaKeluar> siswa;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Ruang.r3,
    children: [
      const _Judul('Siswa Lulus dan Pindah'),
      if (siswa.isEmpty)
        const IsiBelumTersedia('Belum ada siswa yang Lulus atau Pindah.')
      else
        for (final s in siswa) _KartuSiswaKeluar(s),
    ],
  );
}

class _KartuSiswaKeluar extends ConsumerStatefulWidget {
  const _KartuSiswaKeluar(this.siswa);

  final SiswaKeluar siswa;

  @override
  ConsumerState<_KartuSiswaKeluar> createState() => _KartuSiswaKeluarState();
}

class _KartuSiswaKeluarState extends ConsumerState<_KartuSiswaKeluar> {
  bool _memproses = false;

  Future<void> _anonimkan() async {
    final konfirmasi = await showDialog<String>(
      context: context,
      builder: (_) => _DialogAnonimkan(widget.siswa),
    );
    if (konfirmasi == null || !mounted) return;
    setState(() => _memproses = true);
    try {
      final pseudonim = await ref
          .read(layananSekolahProvider)
          .anonimkanSiswa(widget.siswa.idSiswa, konfirmasi);
      if (!mounted) return;
      ref.invalidate(dasborSekolahProvider);
      await tampilkanKabar(
        context,
        judul: 'Data sudah dianonimkan',
        isi:
            '${widget.siswa.namaLengkap} sekarang tercatat sebagai '
            '$pseudonim. Skornya tetap dihitung dalam statistik sekolah.',
      );
    } catch (galat) {
      if (!mounted) return;
      await tampilkanKabar(
        context,
        judul: 'Data belum dianonimkan',
        isi: pesanGalat(galat),
      );
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.siswa;
    final teks = Theme.of(context).textTheme;
    final status = labelKeanggotaan(
      StatusKeanggotaan.dariKode(s.statusKeanggotaan),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r2,
          children: [
            Text(s.namaLengkap, style: teks.titleMedium),
            Text(
              s.sudahDianonimkan
                  ? '${s.namaRombel} · $status · Sudah dianonimkan'
                  : '${s.namaRombel} · $status',
              style: teks.bodyMedium,
            ),
            if (s.jejakTerakhir case final jejak?)
              Text(
                tulisJejak(jejak),
                style: teks.bodyMedium?.copyWith(
                  color: WarnaJeniuzKids.tintaLembut,
                ),
              ),
            if (!s.sudahDianonimkan)
              FilledButton.icon(
                onPressed: _memproses ? null : _anonimkan,
                style: _gayaMerah,
                icon: const Icon(IkonJeniuzKids.anonimkan),
                label: Text(
                  'Anonimkan',
                  semanticsLabel: 'Anonimkan ${s.namaLengkap}',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Merah hanya untuk tombol Anonimkan (PRD §9).
final _gayaMerah = FilledButton.styleFrom(
  backgroundColor: WarnaJeniuzKids.galat,
  foregroundColor: WarnaJeniuzKids.padaGalat,
);

/// Konfirmasi dengan mengetik nama lengkap siswa; tombolnya aktif hanya bila
/// ketikan cocok. Mengembalikan ketikan itu, atau `null` bila dibatalkan.
class _DialogAnonimkan extends StatefulWidget {
  const _DialogAnonimkan(this.siswa);

  final SiswaKeluar siswa;

  @override
  State<_DialogAnonimkan> createState() => _DialogAnonimkanState();
}

class _DialogAnonimkanState extends State<_DialogAnonimkan> {
  final _nama = TextEditingController();

  @override
  void dispose() {
    _nama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cocok = cocokKonfirmasiNama(widget.siswa.namaLengkap, _nama.text);
    return AlertDialog(
      title: Text('Anonimkan ${widget.siswa.namaLengkap}?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r4,
          children: [
            const Text(
              'Nama, NISN, tanggal lahir, PIN, wali, persetujuan wali, dan '
              'catatan guru untuk siswa ini akan dihapus. Skornya tetap '
              'disimpan untuk statistik sekolah. Langkah ini tidak bisa '
              'dibatalkan.',
            ),
            Text(
              'Ketik nama lengkap "${widget.siswa.namaLengkap}" untuk '
              'melanjutkan.',
            ),
            TextField(
              controller: _nama,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Nama lengkap siswa',
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: cocok ? () => Navigator.pop(context, _nama.text) : null,
          style: _gayaMerah,
          child: const Text('Anonimkan selamanya'),
        ),
      ],
      actionsOverflowButtonSpacing: Ruang.r2,
    );
  }
}
