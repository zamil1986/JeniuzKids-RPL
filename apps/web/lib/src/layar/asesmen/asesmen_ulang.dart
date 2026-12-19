import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../asesmen/layanan_asesmen_ulang.dart';
import '../../pesan_galat.dart';
import '../../rombel/layanan_rombel.dart';
import '../kelola_bab.dart';
import '../kerangka_formulir.dart';
import '../keterangan_level.dart';
import '../pesan_galat.dart';
import 'isian_catatan_pedagogis.dart';
import 'isian_observasi_lisan.dart';

/// Tombol asesmen ulang di baris siswa aktif (slot Dasbor Guru): "Tinjau
/// Asesmen Ulang" bila sesi terakhirnya sudah dibuka Perangkat Kelas (agar
/// bisa ditemukan lagi setelah halaman dimuat ulang), selain itu "Buat
/// Token" untuk siswa Siap Asesmen Ulang.
Widget? tombolAsesmenUlang(RingkasanRombel rombel, SiswaRombel siswa) {
  if (siswa.statusKeanggotaan != StatusKeanggotaan.aktif.kode) return null;
  final sesi = siswa.sesiAsesmenTerakhir;
  if (sesi != null &&
      {
        StatusSesi.dikerjakan.kode,
        StatusSesi.dikirim.kode,
      }.contains(sesi.statusSesi)) {
    return _TombolAsesmenUlang(siswa, idSesiBerjalan: sesi.idSesi);
  }
  return siswa.statusBelajar == StatusBelajar.siapAsesmenUlang.kode
      ? _TombolAsesmenUlang(siswa)
      : null;
}

class _TombolAsesmenUlang extends ConsumerStatefulWidget {
  const _TombolAsesmenUlang(this.siswa, {this.idSesiBerjalan});

  final SiswaRombel siswa;
  final UuidValue? idSesiBerjalan;

  @override
  ConsumerState<_TombolAsesmenUlang> createState() =>
      _TombolAsesmenUlangState();
}

class _TombolAsesmenUlangState extends ConsumerState<_TombolAsesmenUlang> {
  bool _memproses = false;

  Future<void> _buka() async {
    final siswa = widget.siswa;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    TokenSesiAsesmen? token;
    if (widget.idSesiBerjalan == null) {
      setState(() => _memproses = true);
      try {
        token = await ref.read(layananAsesmenUlangProvider).buatToken(siswa.id);
      } catch (galat) {
        messenger.showSnackBar(SnackBar(content: Text(pesanGalat(galat))));
        return;
      } finally {
        if (mounted) setState(() => _memproses = false);
      }
    }
    final hasil = await navigator.push(
      MaterialPageRoute<HasilAsesmenUlang>(
        builder: (_) => LayarAsesmenUlang(
          siswa: siswa,
          idSesi: token?.idSesi ?? widget.idSesiBerjalan!,
          token: token,
        ),
      ),
    );
    if (hasil != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(kabarPengesahan(siswa, hasil))),
      );
    }
    muatUlangDasborGuru(ref);
  }

  @override
  Widget build(BuildContext context) {
    final lanjut = widget.idSesiBerjalan != null;
    final label = lanjut ? 'Tinjau Asesmen Ulang' : 'Buat Token';
    return OutlinedButton.icon(
      onPressed: _memproses ? null : _buka,
      icon: Icon(lanjut ? IkonJeniuzKids.lanjut : IkonJeniuzKids.tambah),
      label: Text(
        _memproses ? 'Membuat token…' : label,
        semanticsLabel: '$label ${widget.siswa.namaLengkap}',
      ),
    );
  }
}

/// Kabar di dasbor sesudah pengesahan.
String kabarPengesahan(SiswaRombel siswa, HasilAsesmenUlang hasil) {
  final keputusan = switch (KeputusanAsesmen.dariKode(hasil.keputusanAsesmen)) {
    KeputusanAsesmen.naikLevel =>
      'naik ke ${labelLevel(Level.dariKode(hasil.idLevelAktifBaru))}',
    KeputusanAsesmen.lulusFase => 'Lulus Fase',
    _ =>
      hasil.daftarBabRemedial.isEmpty
          ? 'belum lulus, tanpa bab remedial'
          : 'Remedial Bab',
  };
  final pendampingan = hasil.perluPendampinganKhusus
      ? ' $teksPerluPendampinganKhusus.'
      : '';
  return 'Asesmen ulang ${siswa.namaPanggilan} disahkan: $keputusan.'
      '$pendampingan';
}

String _labelBab(SkorBabSesi bab) =>
    '${labelKompetensi(Kompetensi.dariKode(bab.kategoriKompetensi))} '
    'Bab ${bab.nomorUrutBab}';

/// Layar 4 bagian asesmen ulang (PRD §5.6, §5.7, §9): token besar dengan
/// hitung mundur, status sesi lewat polling, lalu Observasi Lisan (Level 1),
/// rincian skor per bab, Nilai Total, catatan, dan pengesahan. Ditutup
/// dengan [HasilAsesmenUlang] bila disahkan.
///
/// [token] `null` bila layar dibuka lagi untuk sesi yang sudah berjalan:
/// server tidak mengirim ulang tokennya.
class LayarAsesmenUlang extends ConsumerStatefulWidget {
  const LayarAsesmenUlang({
    super.key,
    required this.siswa,
    required this.idSesi,
    this.token,
  });

  final SiswaRombel siswa;
  final UuidValue idSesi;
  final TokenSesiAsesmen? token;

  @override
  ConsumerState<LayarAsesmenUlang> createState() => _LayarAsesmenUlangState();
}

class _LayarAsesmenUlangState extends ConsumerState<LayarAsesmenUlang> {
  late UuidValue _idSesi = widget.idSesi;
  late TokenSesiAsesmen? _token = widget.token;
  TinjauanSesiAsesmen? _tinjauan;
  String? _galat;
  bool _membuatToken = false;
  Timer? _periksa;
  Timer? _detik;

  final _observasi = <IndikatorObservasiLisan, double>{};
  final _catatan = TextEditingController();

  StatusSesi? get _status => switch (_tinjauan?.statusSesi) {
    null => null,
    final kode => StatusSesi.dariKode(kode),
  };

  @override
  void initState() {
    super.initState();
    _mulaiPeriksa();
    _detik = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_status == StatusSesi.menunggu) setState(() {});
    });
  }

  @override
  void dispose() {
    _periksa?.cancel();
    _detik?.cancel();
    _catatan.dispose();
    super.dispose();
  }

  void _mulaiPeriksa() {
    _periksa?.cancel();
    _periksaSekarang();
    _periksa = Timer.periodic(jedaPeriksaSesi, (_) => _periksaSekarang());
  }

  Future<void> _periksaSekarang() async {
    final idSesi = _idSesi;
    try {
      final tinjauan = await ref
          .read(layananAsesmenUlangProvider)
          .tinjauan(idSesi);
      if (!mounted || idSesi != _idSesi) return;
      setState(() {
        _tinjauan = tinjauan;
        _galat = null;
      });
      // Hanya Menunggu dan Dikerjakan yang masih bisa berubah sendiri.
      if (!StatusSesi.dariKode(tinjauan.statusSesi).aktif) _periksa?.cancel();
    } catch (galat) {
      if (mounted) setState(() => _galat = pesanGalat(galat));
    }
  }

  Future<void> _buatTokenBaru() async {
    setState(() => _membuatToken = true);
    try {
      final token = await ref
          .read(layananAsesmenUlangProvider)
          .buatToken(widget.siswa.id);
      if (!mounted) return;
      setState(() {
        _token = token;
        _idSesi = token.idSesi;
        _tinjauan = null;
      });
      _mulaiPeriksa();
    } catch (galat) {
      if (mounted) setState(() => _galat = pesanGalat(galat));
    } finally {
      if (mounted) setState(() => _membuatToken = false);
    }
  }

  Future<void> _cobaTutup() async {
    final kosong = _observasi.isEmpty && _catatan.text.isEmpty;
    final tutup =
        kosong ||
        await konfirmasiTutup(
          context,
          'Penilaian ${widget.siswa.namaPanggilan} belum disahkan dan akan '
          'hilang. Jawaban siswa tetap tersimpan.',
        );
    if (tutup && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final judul = 'Asesmen Ulang ${widget.siswa.namaPanggilan}';
    final tinjauan = _tinjauan;
    if (tinjauan != null && _status == StatusSesi.dikirim) {
      return PopScope<HasilAsesmenUlang>(
        canPop: false,
        onPopInvokedWithResult: (sudahTutup, _) {
          if (!sudahTutup) _cobaTutup();
        },
        child: _FormulirPengesahan(
          judul: judul,
          siswa: widget.siswa,
          tinjauan: tinjauan,
          observasi: _observasi,
          catatan: _catatan,
          ubah: () => setState(() {}),
        ),
      );
    }
    return Scaffold(
      appBar: bilahKembali(context, judul),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Ruang.r4),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: LebarIsi.formulir),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Ruang.r4,
                children: [
                  _LangkahSesi(_status),
                  ..._isiMenurutStatus(context),
                  if (_galat case final pesan?) PesanGalat(pesan),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _isiMenurutStatus(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final token = _token;
    switch (_status) {
      case null:
        return [
          if (_galat == null) const Center(child: CircularProgressIndicator()),
        ];
      case StatusSesi.menunggu:
        return [
          Text('Menunggu siswa memasukkan token', style: teks.titleLarge),
          if (token != null) ...[
            Text(
              'Minta ${widget.siswa.namaPanggilan} mengetik token ini di '
              'Perangkat Kelas.',
            ),
            Semantics(
              label: 'Token ${token.token.split('').join(' ')}',
              excludeSemantics: true,
              child: Text(
                token.token,
                textAlign: TextAlign.center,
                style: teks.displayLarge,
              ),
            ),
            Text(
              _sisaWaktu(token.kedaluwarsaPada),
              textAlign: TextAlign.center,
            ),
          ] else ...[
            const Text(
              'Token tidak bisa ditampilkan lagi. Buat token baru bila siswa '
              'belum memasukkannya.',
            ),
            _tombolTokenBaru(),
          ],
        ];
      case StatusSesi.dikerjakan:
        return [
          Text('Siswa sedang mengerjakan soal', style: teks.titleLarge),
          const Text(
            'Tunggu sampai jawaban terkirim dari Perangkat Kelas. Layar ini '
            'diperbarui sendiri.',
          ),
        ];
      case StatusSesi.kedaluwarsa:
        return [
          Text('Token sudah tidak berlaku', style: teks.titleLarge),
          const Text(
            'Token tidak dimasukkan dalam 60 menit, atau sudah diganti token '
            'yang lebih baru.',
          ),
          _tombolTokenBaru(),
        ];
      case StatusSesi.disahkan:
        return [
          Text('Asesmen ulang ini sudah disahkan', style: teks.titleLarge),
        ];
      case StatusSesi.dikirim:
        return const [];
    }
  }

  Widget _tombolTokenBaru() => Align(
    alignment: Alignment.centerLeft,
    child: FilledButton.icon(
      onPressed: _membuatToken ? null : _buatTokenBaru,
      icon: const Icon(IkonJeniuzKids.sinkronkan),
      label: Text(_membuatToken ? 'Membuat token…' : 'Buat Token Baru'),
    ),
  );

  String _sisaWaktu(DateTime kedaluwarsaPada) {
    final sisa = kedaluwarsaPada.difference(DateTime.now().toUtc());
    if (sisa <= Duration.zero) return 'Waktu token sudah habis';
    // Dibulatkan ke atas: "60 menit" sesaat setelah token dibuat.
    final menit =
        (sisa + const Duration(minutes: 1) - const Duration(microseconds: 1))
            .inMinutes;
    return 'Berlaku $menit menit lagi';
  }
}

/// Menunggu → Dikerjakan → Dikirim; langkah yang sudah lewat bercentang.
class _LangkahSesi extends StatelessWidget {
  const _LangkahSesi(this.status);

  final StatusSesi? status;

  static const _langkah = [
    (StatusSesi.menunggu, 'Menunggu'),
    (StatusSesi.dikerjakan, 'Dikerjakan'),
    (StatusSesi.dikirim, 'Dikirim'),
  ];

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final sekarang = switch (status) {
      StatusSesi.disahkan => _langkah.length,
      final s => _langkah.indexWhere((l) => l.$1 == s),
    };
    return Semantics(
      liveRegion: true,
      child: Wrap(
        spacing: Ruang.r4,
        runSpacing: Ruang.r2,
        children: [
          for (final (i, (_, label)) in _langkah.indexed)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Ruang.r1,
              children: [
                Icon(
                  i < sekarang
                      ? IkonJeniuzKids.centang
                      : i == sekarang
                      ? IkonJeniuzKids.waktu
                      : IkonJeniuzKids.lanjut,
                  color: i == sekarang
                      ? WarnaJeniuzKids.aksi
                      : WarnaJeniuzKids.tintaLembut,
                ),
                Text(
                  label,
                  style: i == sekarang ? teks.titleMedium : teks.bodyMedium,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Isian sesudah jawaban dikirim: Observasi Lisan (Level 1), skor per bab,
/// Nilai Total, perkiraan keputusan, catatan, dan tombol pengesahan.
class _FormulirPengesahan extends ConsumerWidget {
  const _FormulirPengesahan({
    required this.judul,
    required this.siswa,
    required this.tinjauan,
    required this.observasi,
    required this.catatan,
    required this.ubah,
  });

  final String judul;
  final SiswaRombel siswa;
  final TinjauanSesiAsesmen tinjauan;
  final Map<IndikatorObservasiLisan, double> observasi;
  final TextEditingController catatan;
  final VoidCallback ubah;

  Level get _level => Level.dariKode(tinjauan.idLevelDiuji);

  /// `null` selama Observasi Lisan Level 1 belum lengkap.
  double? get _nilaiTotal {
    if (tinjauan.skorPerBab.isEmpty) return null;
    return switch (hitungNilaiTotal(
      level: _level,
      skorPerBab: [for (final b in tinjauan.skorPerBab) b.skor],
      observasiLisan: [...observasi.values],
    )) {
      Berhasil(:final isi) => isi,
      Gagal() => null,
    };
  }

  Future<void> _sahkan(BuildContext context, WidgetRef ref) async {
    final hasil = await ref
        .read(layananAsesmenUlangProvider)
        .sahkan(
          tinjauan.idSesi,
          observasi: _level == Level.level1 ? observasi : const {},
          catatan: catatan.text,
        );
    if (context.mounted) Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teks = Theme.of(context).textTheme;
    final nilaiTotal = _nilaiTotal;
    final lulus =
        nilaiTotal != null && isLulusAsesmenUlang(nilaiTotal: nilaiTotal);
    final remedial = [
      for (final b in tinjauan.skorPerBab)
        if (isBabRemedialAsesmenUlang(skor: b.skor)) b,
    ];
    final berikutnya = _level.berikutnya;
    final labelKirim = switch (nilaiTotal) {
      null => 'Sahkan',
      _ when lulus && berikutnya != null =>
        'Sahkan Naik ke ${labelLevel(berikutnya)}',
      _ when lulus => 'Sahkan Lulus Fase',
      _ when remedial.isNotEmpty => 'Sahkan Remedial Bab',
      _ => 'Sahkan Belum Lulus',
    };
    return KerangkaFormulir(
      judul: judul,
      labelKirim: labelKirim,
      bisaKirim:
          nilaiTotal != null && periksaIstilahKlinis(catatan.text) is! Gagal,
      kirim: () => _sahkan(context, ref),
      isian: [
        const _LangkahSesi(StatusSesi.dikirim),
        if (_level == Level.level1) ...[
          IsianObservasiLisan(
            skor: observasi,
            onBerubah: (indikator, skor) {
              observasi[indikator] = skor;
              ubah();
            },
          ),
          const Divider(),
        ],
        Text('Skor per bab', style: teks.titleLarge),
        if (tinjauan.skorPerBab.isEmpty)
          const Text('Belum ada soal asesmen ulang di level ini.'),
        for (final b in tinjauan.skorPerBab)
          Row(
            spacing: Ruang.r2,
            children: [
              Expanded(child: Text('${_labelBab(b)}: ${b.judulBab}')),
              Text(tulisSkor(b.skor), style: teks.titleMedium),
            ],
          ),
        const Divider(),
        Semantics(
          liveRegion: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Ruang.r1,
            children: [
              if (nilaiTotal == null)
                const Text('Isi ketiga penilaian membaca lisan dulu.')
              else ...[
                Text(
                  'Nilai Total ${tulisSkor(nilaiTotal)}',
                  style: teks.headlineMedium,
                ),
                Text(
                  lulus
                      ? berikutnya == null
                            ? 'Lulus. ${siswa.namaPanggilan} menyelesaikan '
                                  '${labelLevel(_level)} (Lulus Fase).'
                            : 'Lulus. ${siswa.namaPanggilan} naik ke '
                                  '${labelLevel(berikutnya)}.'
                      : remedial.isEmpty
                      ? 'Belum lulus. Semua bab tuntas, jadi token asesmen '
                            'ulang berikutnya bisa langsung dibuat.'
                      : 'Belum lulus. Remedial Bab: '
                            '${remedial.map(_labelBab).join(', ')}.',
                ),
              ],
            ],
          ),
        ),
        IsianCatatanPedagogis(pengatur: catatan, onBerubah: ubah),
      ],
    );
  }
}
