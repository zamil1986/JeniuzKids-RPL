import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../materi/layanan_materi.dart';
import 'formulir_soal.dart';
import 'isi_asinkron.dart';
import 'kelola_bab.dart';
import 'kerangka_formulir.dart';
import 'keterangan_level.dart';

/// Mengambil bab [idBab] lalu membuka [FormulirBab] untuk mengubahnya.
class FormulirUbahBab extends ConsumerWidget {
  const FormulirUbahBab({super.key, required this.idBab});

  final UuidValue idBab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nilai = ref.watch(detailBabProvider(idBab));
    if (nilai.value case final awal?) {
      return FormulirBab(
        awal: awal,
        level: Level.dariKode(awal.bab.idLevel),
        nomorUsulan: awal.bab.nomorUrutBab,
      );
    }
    return Scaffold(
      appBar: bilahKembali(context, 'Ubah Bab'),
      body: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: IsiAsinkron(
          nilai: nilai,
          cobaLagi: () => ref.invalidate(detailBabProvider(idBab)),
          isi: (_) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

/// Formulir bab beserta semua soalnya. Bab baru dan perubahan bab baru
/// tersimpan saat "Simpan Bab"; perubahan soal yang sudah ada langsung
/// tersimpan dari [FormulirSoal]. Ditutup dengan [BabLengkap] bila berhasil.
class FormulirBab extends ConsumerStatefulWidget {
  const FormulirBab({
    super.key,
    this.awal,
    required this.level,
    required this.nomorUsulan,
  });

  /// `null` = bab baru.
  final BabLengkap? awal;
  final Level level;
  final int nomorUsulan;

  @override
  ConsumerState<FormulirBab> createState() => _FormulirBabState();
}

class _FormulirBabState extends ConsumerState<FormulirBab> {
  late final _nomor = TextEditingController(text: '${widget.nomorUsulan}');
  late final _judul = TextEditingController(text: widget.awal?.bab.judulBab);
  late final _teksBacaan = TextEditingController(
    text: widget.awal?.bab.teksBacaan,
  );
  late Level _level = widget.level;
  late Kompetensi _kompetensi = switch (widget.awal) {
    null => Kompetensi.literasi,
    final awal => Kompetensi.dariKode(awal.bab.kategoriKompetensi),
  };
  late final Map<PeruntukanSoal, List<IsianSoal>> _soal = {
    for (final p in [PeruntukanSoal.latihanBab, PeruntukanSoal.asesmenUlang])
      p: [
        for (final s in widget.awal?.soal ?? const <IsianSoal>[])
          if (s.peruntukanSoal == p.kode) s,
      ],
  };

  /// Isi bab saat dibuka, untuk mengenali perubahan yang belum disimpan.
  late final String _babAwal;

  /// Ada soal yang ditambah, dihapus, atau diubah tanpa tersimpan di server.
  bool _soalBerubah = false;

  @override
  void initState() {
    super.initState();
    _babAwal = '${_isian().toJson()}';
  }

  @override
  void dispose() {
    _nomor.dispose();
    _judul.dispose();
    _teksBacaan.dispose();
    super.dispose();
  }

  IsianBab _isian() => IsianBab(
    id: widget.awal?.bab.id,
    idLevel: _level.kode,
    kategoriKompetensi: _kompetensi.kode,
    nomorUrutBab: int.tryParse(_nomor.text) ?? 0,
    judulBab: _judul.text,
    teksBacaan: _teksBacaan.text.isEmpty ? null : _teksBacaan.text,
  );

  Future<void> _simpan() async {
    final hasil = await ref.read(layananMateriProvider).simpanBab(_isian(), [
      for (final daftar in _soal.values) ...daftar,
    ]);
    if (mounted) Navigator.pop(context, hasil);
  }

  Future<void> _bukaSoal(PeruntukanSoal untuk, [int? indeks]) async {
    final daftar = _soal[untuk]!;
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute<IsianSoal>(
        builder: (_) => FormulirSoal(
          awal: indeks == null ? null : daftar[indeks],
          peruntukan: untuk,
          nomor: (indeks ?? daftar.length) + 1,
          level: _level,
        ),
      ),
    );
    if (hasil == null || !mounted) return;
    setState(() {
      if (indeks == null) {
        daftar.add(hasil);
      } else {
        daftar[indeks] = hasil;
      }
      // Soal ber-id sudah disimpan FormulirSoal.
      if (hasil.id == null) _soalBerubah = true;
    });
  }

  void _hapusSoal(PeruntukanSoal untuk, int indeks) => setState(() {
    _soal[untuk]!.removeAt(indeks);
    _soalBerubah = true;
  });

  Future<void> _cobaTutup() async {
    final berubah = _soalBerubah || '${_isian().toJson()}' != _babAwal;
    final tutup =
        !berubah ||
        await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Tutup tanpa menyimpan?'),
                content: const Text(
                  'Perubahan bab ini belum disimpan dan akan hilang.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Tutup'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Lanjut Mengisi'),
                  ),
                ],
              ),
            ) ==
            true;
    if (tutup && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => PopScope<BabLengkap>(
    canPop: false,
    onPopInvokedWithResult: (sudahTutup, _) {
      if (!sudahTutup) _cobaTutup();
    },
    child: KerangkaFormulir(
      judul: widget.awal == null ? 'Tambah Bab' : 'Ubah Bab',
      labelKirim: 'Simpan Bab',
      kirim: _simpan,
      isian: [
        DropdownButtonFormField<Level>(
          initialValue: _level,
          decoration: const InputDecoration(labelText: 'Level'),
          items: [
            for (final l in Level.values)
              DropdownMenuItem(value: l, child: Text(labelLevel(l))),
          ],
          onChanged: (l) => setState(() => _level = l!),
        ),
        DropdownButtonFormField<Kompetensi>(
          initialValue: _kompetensi,
          decoration: const InputDecoration(labelText: 'Kompetensi'),
          items: [
            for (final k in Kompetensi.values)
              DropdownMenuItem(value: k, child: Text(labelKompetensi(k))),
          ],
          onChanged: (k) => setState(() => _kompetensi = k!),
        ),
        TextFormField(
          controller: _nomor,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'Nomor bab'),
          validator: (isian) =>
              (int.tryParse(isian ?? '') ?? 0) < 1 ? 'Isi nomor bab.' : null,
        ),
        TextFormField(
          controller: _judul,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'Judul bab'),
          validator: validatorTeksMateri(
            'Isi judul bab, paling panjang $panjangMaksJudulBab huruf.',
            panjangMaks: panjangMaksJudulBab,
          ),
        ),
        TextFormField(
          controller: _teksBacaan,
          maxLines: null,
          decoration: const InputDecoration(
            labelText: 'Teks bacaan',
            helperText: 'Boleh kosong',
          ),
          validator: validatorDomain(periksaIstilahKlinis, pesanIstilahKlinis),
        ),
        for (final untuk in _soal.keys) _bagianSoal(context, untuk),
      ],
    ),
  );

  Widget _bagianSoal(BuildContext context, PeruntukanSoal untuk) {
    final daftar = _soal[untuk]!;
    final latihan = untuk == PeruntukanSoal.latihanBab;
    final maks = latihan ? jumlahSoalLatihanPerBab : maksSoalAsesmenUlangPerBab;
    final pemahamanIsi = daftar
        .where(
          (s) => s.jenisKompetensiSoal == JenisKompetensiSoal.pemahamanIsi.kode,
        )
        .length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r2,
      children: [
        Text(
          latihan
              ? 'Soal latihan (${daftar.length} dari $maks)'
              : 'Soal asesmen ulang (${daftar.length}, perlu '
                    '$minSoalAsesmenUlangPerBab sampai $maks)',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        if (latihan && _kompetensi == Kompetensi.literasi)
          Text(
            'Bab Literasi butuh paling sedikit $persenMinPemahamanIsi% soal '
            'Pemahaman Isi. Sekarang ada $pemahamanIsi.',
          ),
        if (daftar.isNotEmpty)
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final (i, s) in daftar.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    onTap: () => _bukaSoal(untuk, i),
                    title: Text(
                      '${i + 1}. ${s.pertanyaanTeks}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      [
                        labelJenisSoal(
                          JenisKompetensiSoal.dariKode(s.jenisKompetensiSoal),
                        ),
                        if (_level == Level.level1 && s.kunciAudio == null)
                          'belum ada rekaman suara',
                      ].join(', '),
                    ),
                    trailing: IconButton(
                      onPressed: () => _hapusSoal(untuk, i),
                      icon: const Icon(IkonJeniuzKids.hapus),
                      tooltip: latihan
                          ? 'Hapus soal latihan ${i + 1}'
                          : 'Hapus soal asesmen ulang ${i + 1}',
                    ),
                  ),
                ],
              ],
            ),
          ),
        if (daftar.length < maks)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () => _bukaSoal(untuk),
              icon: const Icon(IkonJeniuzKids.tambah),
              label: Text(
                latihan ? 'Tambah soal latihan' : 'Tambah soal asesmen ulang',
              ),
            ),
          ),
      ],
    );
  }
}
