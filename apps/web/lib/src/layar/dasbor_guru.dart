import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../akun/sesi.dart';
import '../pesan_galat.dart';
import '../rombel/layanan_rombel.dart';
import 'formulir_rombel.dart';
import 'formulir_siswa.dart';
import 'kerangka_dasbor.dart';
import 'kerangka_formulir.dart';
import 'keterangan_level.dart';
import 'pesan_galat.dart';
import 'slot_dasbor_guru.dart';
import 'status_keanggotaan.dart';

/// Layar 3: Dasbor Guru (PRD §9). Header rombel, tombol, tab filter, dan
/// daftar siswa. Tombol dan keterangan tambahan didaftarkan di
/// `slot_dasbor_guru.dart`.
class DasborGuru extends ConsumerStatefulWidget {
  const DasborGuru({super.key, required this.sesi});

  final Sesi sesi;

  @override
  ConsumerState<DasborGuru> createState() => _DasborGuruState();
}

class _DasborGuruState extends ConsumerState<DasborGuru> {
  /// Rombel yang dipilih; `null` = yang pertama.
  UuidValue? _idRombel;

  Future<void> _buatRombel() async {
    final baru = await Navigator.push(
      context,
      MaterialPageRoute<RingkasanRombel>(
        builder: (_) => const FormulirRombel(),
      ),
    );
    if (baru == null || !mounted) return;
    setState(() => _idRombel = baru.id);
    muatUlangDasborGuru(ref);
  }

  @override
  Widget build(BuildContext context) => KerangkaDasbor(
    judul: 'Dasbor Guru',
    sesi: widget.sesi,
    isi: SingleChildScrollView(
      child: _IsiAsinkron(
        nilai: ref.watch(daftarRombelProvider),
        cobaLagi: () => ref.invalidate(daftarRombelProvider),
        isi: _isi,
      ),
    ),
  );

  Widget _isi(List<RingkasanRombel> rombel) {
    final tombolBuat = TextButton.icon(
      onPressed: _buatRombel,
      icon: const Icon(IkonJeniuzKids.tambah),
      label: const Text('Buat Rombel'),
    );
    if (rombel.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Ruang.r4,
        children: [
          const IsiBelumTersedia(
            'Anda belum punya rombel. Buat rombel dulu, lalu daftarkan '
            'siswanya.',
          ),
          Align(alignment: Alignment.centerLeft, child: tombolBuat),
        ],
      );
    }
    final terpilih = rombel.firstWhere(
      (r) => r.id == _idRombel,
      orElse: () => rombel.first,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        if (rombel.length > 1)
          DropdownButtonFormField<UuidValue>(
            key: ValueKey(terpilih.id),
            initialValue: terpilih.id,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Rombel'),
            items: [
              for (final r in rombel)
                DropdownMenuItem(
                  value: r.id,
                  child: Text(
                    '${r.namaRombel} (${r.tahunAjaran})',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (id) => setState(() => _idRombel = id),
          ),
        // Kunci per rombel: tab filter kembali ke Semua saat rombel berganti.
        _PanelRombel(
          key: ValueKey((terpilih.id, 'panel')),
          rombel: terpilih,
          tombolBuatRombel: tombolBuat,
        ),
      ],
    );
  }
}

/// Tab filter daftar siswa.
enum _Filter {
  semua('Semua'),
  belumAsesmenAwal('Belum Asesmen Awal'),
  level1('Level 1', Level.level1),
  level2('Level 2', Level.level2),
  level3('Level 3', Level.level3);

  const _Filter(this.label, [this.level]);
  final String label;
  final Level? level;

  bool cocok(SiswaRombel s) => this == semua || levelSiswa(s) == level;
}

class _PanelRombel extends ConsumerStatefulWidget {
  const _PanelRombel({
    super.key,
    required this.rombel,
    required this.tombolBuatRombel,
  });

  final RingkasanRombel rombel;
  final Widget tombolBuatRombel;

  @override
  ConsumerState<_PanelRombel> createState() => _PanelRombelState();
}

class _PanelRombelState extends ConsumerState<_PanelRombel> {
  _Filter _filter = _Filter.semua;

  RingkasanRombel get _rombel => widget.rombel;

  Future<void> _daftarkanSiswa() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute<HasilPendaftaranSiswa>(
        builder: (_) => FormulirSiswa(rombel: _rombel),
      ),
    );
    if (hasil == null || !mounted) return;
    muatUlangDasborGuru(ref);
    final wali = hasil.siswa.namaWali;
    await tampilkanKabar(
      context,
      judul: '${hasil.siswa.namaPanggilan} sudah terdaftar',
      isi: hasil.waliSudahPunyaAkun
          ? 'Siswa ditautkan ke akun $wali yang sudah ada. Kata sandi akun '
                'itu tidak berubah. Bila nama walinya salah, periksa lagi '
                'username yang tadi diisi.'
          : 'Akun untuk $wali sudah dibuat. Berikan username dan kata '
                'sandinya kepada wali.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final nilaiSiswa = ref.watch(daftarSiswaProvider(_rombel.id));
    final penuh =
        periksaKuotaRombel([
              for (final s in nilaiSiswa.value ?? const <SiswaRombel>[])
                StatusKeanggotaan.dariKode(s.statusKeanggotaan),
            ], kuotaMaksimal: _rombel.kuotaMaksimal)
            is Gagal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_rombel.namaRombel, style: teks.titleLarge),
            Text(
              '${_rombel.jumlahSiswaAktif} / ${_rombel.kuotaMaksimal} '
              'siswa aktif',
              style: teks.headlineMedium,
            ),
            Text(
              'Tahun ajaran ${_rombel.tahunAjaran}',
              style: teks.bodySmall?.copyWith(
                color: WarnaJeniuzKids.tintaLembut,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: Ruang.r2,
          runSpacing: Ruang.r2,
          children: [
            FilledButton.icon(
              onPressed: penuh ? null : _daftarkanSiswa,
              icon: const Icon(IkonJeniuzKids.tambah),
              label: const Text('Daftarkan Siswa'),
            ),
            for (final tombol in slotTombolRombel) tombol(_rombel),
            widget.tombolBuatRombel,
          ],
        ),
        if (penuh)
          Text(
            'Rombel sudah penuh: paling banyak ${_rombel.kuotaMaksimal} '
            'siswa aktif.',
          ),
        Wrap(
          spacing: Ruang.r2,
          runSpacing: Ruang.r1,
          children: [
            for (final f in _Filter.values)
              ChoiceChip(
                label: Text(f.label),
                labelStyle: teks.bodyMedium,
                selectedColor: WarnaJeniuzKids.aksiLembut,
                selected: f == _filter,
                onSelected: (_) => setState(() => _filter = f),
              ),
          ],
        ),
        _IsiAsinkron(
          nilai: nilaiSiswa,
          cobaLagi: () => ref.invalidate(daftarSiswaProvider(_rombel.id)),
          isi: _daftarSiswa,
        ),
      ],
    );
  }

  Widget _daftarSiswa(List<SiswaRombel> semua) {
    bool aktif(SiswaRombel s) =>
        s.statusKeanggotaan == StatusKeanggotaan.aktif.kode;
    final tampil = semua.where(_filter.cocok).toList();
    final siswaAktif = tampil.where(aktif).toList();
    final bukanAktif = tampil.where((s) => !aktif(s)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Ruang.r4,
      children: [
        if (siswaAktif.isEmpty)
          IsiBelumTersedia(
            _filter == _Filter.semua
                ? 'Belum ada siswa aktif di rombel ini.'
                : 'Tidak ada siswa aktif di "${_filter.label}".',
          )
        else
          _KartuSiswa(rombel: _rombel, siswa: siswaAktif),
        if (bukanAktif.isNotEmpty) ...[
          Text(
            'Sudah lulus atau pindah',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          _KartuSiswa(rombel: _rombel, siswa: bukanAktif),
        ],
      ],
    );
  }
}

class _KartuSiswa extends StatelessWidget {
  const _KartuSiswa({required this.rombel, required this.siswa});

  final RingkasanRombel rombel;
  final List<SiswaRombel> siswa;

  @override
  Widget build(BuildContext context) => Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, s) in siswa.indexed) ...[
          if (i > 0) const Divider(height: 1),
          _BarisSiswa(key: ValueKey(s.id), rombel: rombel, siswa: s),
        ],
      ],
    ),
  );
}

/// Satu siswa: nama dan keterangan di kiri, tombol di kanan; di HP tombol
/// turun ke bawah.
class _BarisSiswa extends StatelessWidget {
  const _BarisSiswa({super.key, required this.rombel, required this.siswa});

  final RingkasanRombel rombel;
  final SiswaRombel siswa;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final keanggotaan = StatusKeanggotaan.dariKode(siswa.statusKeanggotaan);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Ruang.r4,
        vertical: Ruang.r3,
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: Ruang.r4,
        runSpacing: Ruang.r1,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: Ruang.r1,
            children: [
              Text(siswa.namaLengkap, style: teks.titleLarge),
              Text(
                [
                  if (keanggotaan != StatusKeanggotaan.aktif)
                    labelKeanggotaan(keanggotaan),
                  'NISN ${siswa.nisnLokal}',
                  if (siswa.namaWali case final wali?) 'Wali: $wali',
                ].join(', '),
                style: teks.bodySmall?.copyWith(
                  color: WarnaJeniuzKids.tintaLembut,
                ),
              ),
              Wrap(
                spacing: Ruang.r2,
                runSpacing: Ruang.r1,
                children: [
                  for (final bagian in slotKeteranganSiswa)
                    ?bagian(rombel, siswa),
                ],
              ),
            ],
          ),
          Wrap(
            spacing: Ruang.r2,
            runSpacing: Ruang.r1,
            children: [
              for (final bagian in slotTombolSiswa) ?bagian(rombel, siswa),
            ],
          ),
        ],
      ),
    );
  }
}

/// Isi dari server: memuat, pesan galat dengan "Coba lagi", atau data. Data
/// lama tetap tampil selama dimuat ulang, juga bila muat ulangnya gagal.
class _IsiAsinkron<T> extends StatelessWidget {
  const _IsiAsinkron({
    required this.nilai,
    required this.cobaLagi,
    required this.isi,
  });

  final AsyncValue<T> nilai;
  final VoidCallback cobaLagi;
  final Widget Function(T data) isi;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Ruang.r4,
    children: [
      if (nilai.hasError && !nilai.isLoading) ...[
        PesanGalat(pesanGalat(nilai.error!)),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: cobaLagi,
            icon: const Icon(IkonJeniuzKids.sinkronkan),
            label: const Text('Coba lagi'),
          ),
        ),
      ],
      if (nilai.hasValue)
        isi(nilai.requireValue)
      else if (nilai.isLoading)
        const Center(child: CircularProgressIndicator()),
    ],
  );
}
