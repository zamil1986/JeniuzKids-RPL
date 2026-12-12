import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../asesmen/layanan_asesmen_awal.dart';
import '../../pemutar_suara.dart';
import '../../rombel/layanan_rombel.dart';
import '../isi_asinkron.dart';
import '../kerangka_dasbor.dart';
import '../kerangka_formulir.dart';
import '../keterangan_level.dart';
import 'isian_catatan_pedagogis.dart';
import 'isian_observasi_lisan.dart';
import 'kartu_soal_diagnostik.dart';

/// Tombol di baris siswa aktif yang belum asesmen awal (slot Dasbor Guru).
Widget? tombolAsesmenAwal(RingkasanRombel rombel, SiswaRombel siswa) =>
    siswa.statusKeanggotaan == StatusKeanggotaan.aktif.kode &&
        siswa.statusBelajar == StatusBelajar.belumAsesmenAwal.kode
    ? _TombolAsesmenAwal(siswa)
    : null;

class _TombolAsesmenAwal extends ConsumerWidget {
  const _TombolAsesmenAwal(this.siswa);

  final SiswaRombel siswa;

  Future<void> _buka(BuildContext context, WidgetRef ref) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute<HasilAsesmenAwal>(
        builder: (_) => LayarAsesmenAwal(siswa: siswa),
      ),
    );
    if (hasil == null || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${siswa.namaPanggilan} sekarang di '
          '${labelLevel(Level.dariKode(hasil.idLevelAktif))} dan sudah bisa '
          'berlatih.',
        ),
      ),
    );
    muatUlangDasborGuru(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OutlinedButton.icon(
    onPressed: () => _buka(context, ref),
    icon: const Icon(IkonJeniuzKids.ujiAsesmenAwal),
    label: Text(
      'Asesmen Awal',
      semanticsLabel: 'Asesmen Awal ${siswa.namaLengkap}',
    ),
  );
}

/// Layar 4 bagian asesmen awal (PRD §5.2, §9): Observasi Lisan, soal
/// diagnostik, rekomendasi level, lalu pengesahan. Ditutup dengan
/// [HasilAsesmenAwal] bila disahkan.
class LayarAsesmenAwal extends ConsumerWidget {
  const LayarAsesmenAwal({super.key, required this.siswa});

  final SiswaRombel siswa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nilai = ref.watch(soalDiagnostikProvider);
    if (nilai.value case final soal? when soal.isNotEmpty) {
      return _FormulirAsesmenAwal(siswa: siswa, soal: soal);
    }
    return Scaffold(
      appBar: bilahKembali(context, 'Asesmen Awal ${siswa.namaPanggilan}'),
      body: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: IsiAsinkron(
          nilai: nilai,
          cobaLagi: () => ref.invalidate(soalDiagnostikProvider),
          isi: (_) => const IsiBelumTersedia(
            'Soal diagnostik belum tersedia di server.',
          ),
        ),
      ),
    );
  }
}

class _FormulirAsesmenAwal extends ConsumerStatefulWidget {
  const _FormulirAsesmenAwal({required this.siswa, required this.soal});

  final SiswaRombel siswa;
  final List<SoalDiagnostik> soal;

  @override
  ConsumerState<_FormulirAsesmenAwal> createState() =>
      _FormulirAsesmenAwalState();
}

class _FormulirAsesmenAwalState extends ConsumerState<_FormulirAsesmenAwal> {
  final _waktuMulai = DateTime.now().toUtc();
  final _observasi = <IndikatorObservasiLisan, double>{};
  final _jawaban = <UuidValue, String>{};
  final _catatan = TextEditingController();

  /// `null` = mengikuti rekomendasi.
  Level? _pilihan;

  @override
  void dispose() {
    _catatan.dispose();
    super.dispose();
  }

  double get _skorDiagnostik => skorAsesmenBab(
    jawaban: {
      for (final MapEntry(:key, :value) in _jawaban.entries) key.uuid: value,
    },
    kunci: {for (final s in widget.soal) s.id.uuid: s.kunciJawaban},
  );

  /// `null` selama Observasi Lisan belum lengkap.
  double? get _skorAwal => switch (hitungSkorAwal(
    observasiLisan: [..._observasi.values],
    skorDiagnostik: _skorDiagnostik,
  )) {
    Berhasil(:final isi) => isi,
    Gagal() => null,
  };

  Future<void> _sahkan(Level level) async {
    final hasil = await ref
        .read(layananAsesmenAwalProvider)
        .sahkan(
          idSiswa: widget.siswa.id,
          observasi: _observasi,
          jawaban: _jawaban,
          level: level,
          catatan: _catatan.text,
          waktuMulai: _waktuMulai,
        );
    if (mounted) Navigator.pop(context, hasil);
  }

  Future<void> _cobaTutup() async {
    final kosong =
        _observasi.isEmpty && _jawaban.isEmpty && _catatan.text.isEmpty;
    final tutup =
        kosong ||
        await konfirmasiTutup(
          context,
          'Penilaian ${widget.siswa.namaPanggilan} belum disahkan dan akan '
          'hilang.',
        );
    if (tutup && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Menjaga pemutar tetap hidup selama layar ini terbuka.
    ref.watch(pemutarSuaraProvider);
    final teks = Theme.of(context).textTheme;
    final skorAwal = _skorAwal;
    final rekomendasi = skorAwal == null ? null : rekomendasiLevel(skorAwal);
    final level = _pilihan ?? rekomendasi;
    final bisaSahkan =
        rekomendasi != null &&
        level != null &&
        periksaPengesahanAsesmenAwal(
          levelRekomendasi: rekomendasi,
          levelDipilih: level,
          catatanPedagogis: _catatan.text,
        ) is! Gagal;
    return PopScope<HasilAsesmenAwal>(
      canPop: false,
      onPopInvokedWithResult: (sudahTutup, _) {
        if (!sudahTutup) _cobaTutup();
      },
      child: KerangkaFormulir(
        judul: 'Asesmen Awal ${widget.siswa.namaPanggilan}',
        labelKirim: level == null ? 'Sahkan' : 'Sahkan ${labelLevel(level)}',
        bisaKirim: bisaSahkan,
        kirim: () => _sahkan(level!),
        isian: [
          IsianObservasiLisan(
            skor: _observasi,
            onBerubah: (indikator, skor) =>
                setState(() => _observasi[indikator] = skor),
          ),
          const Divider(),
          Text('Soal diagnostik', style: teks.titleLarge),
          const Text(
            'Ketuk jawaban yang dipilih anak. Soal yang tidak dijawab dihitung '
            'salah. Ketuk sekali lagi untuk membatalkan pilihan.',
          ),
          for (final (i, s) in widget.soal.indexed)
            KartuSoalDiagnostik(
              key: ValueKey(s.id),
              nomor: i + 1,
              soal: s,
              jawaban: _jawaban[s.id],
              onBerubah: (jawaban) => setState(() {
                if (jawaban == null) {
                  _jawaban.remove(s.id);
                } else {
                  _jawaban[s.id] = jawaban;
                }
              }),
            ),
          const Divider(),
          Semantics(
            liveRegion: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Ruang.r1,
              children: [
                Text('Saran level', style: teks.titleLarge),
                if (skorAwal == null)
                  const Text(
                    'Isi ketiga penilaian membaca lisan dulu. Saran level '
                    'akan muncul di sini.',
                  )
                else ...[
                  Text(labelLevel(rekomendasi), style: teks.headlineMedium),
                  Text('Skor awal ${tulisSkor(skorAwal)}'),
                ],
                Text(
                  'Skor soal diagnostik ${tulisSkor(_skorDiagnostik)} '
                  '(${_jawaban.length} dari ${widget.soal.length} soal '
                  'terjawab)',
                ),
              ],
            ),
          ),
          if (rekomendasi != null) ...[
            const Text('Level yang Anda sahkan'),
            Wrap(
              spacing: Ruang.r2,
              runSpacing: Ruang.r1,
              children: [
                for (final l in Level.values)
                  ChoiceChip(
                    label: Text(labelLevel(l)),
                    labelStyle: teks.bodyMedium,
                    selectedColor: WarnaJeniuzKids.aksiLembut,
                    selected: l == level,
                    onSelected: (_) => setState(() => _pilihan = l),
                  ),
              ],
            ),
          ],
          IsianCatatanPedagogis(
            pengatur: _catatan,
            onBerubah: () => setState(() {}),
            alasanWajib: level == rekomendasi
                ? null
                : 'Levelnya berbeda dari saran. Tulis alasannya.',
          ),
        ],
      ),
    );
  }
}
