import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../materi/layanan_materi.dart';
import 'isian_berkas.dart';
import 'kerangka_formulir.dart';

const pesanIstilahKlinis =
    'Teks memuat istilah diagnosis. Ganti dengan kata lain.';

/// Validator teks wajib bab dan soal: [pesan] bila kosong atau terlalu
/// panjang, [pesanIstilahKlinis] bila memuat istilah klinis (PRD §5.12).
FormFieldValidator<String> validatorTeksMateri(
  String pesan, {
  int? panjangMaks,
}) =>
    (isian) => rapikanTeksWajib(isian ?? '', panjangMaks: panjangMaks) is Gagal
    ? pesan
    : periksaIstilahKlinis(isian ?? '') is Gagal
    ? pesanIstilahKlinis
    : null;

String labelJenisSoal(JenisKompetensiSoal jenis) => switch (jenis) {
  JenisKompetensiSoal.dekodeKata => 'Membaca Kata',
  JenisKompetensiSoal.pemahamanIsi => 'Pemahaman Isi',
  JenisKompetensiSoal.hitungDasar => 'Hitung Dasar',
  JenisKompetensiSoal.ceritaKontekstual => 'Soal Cerita',
};

/// Formulir satu soal. Soal yang sudah tersimpan ([awal] ber-id) langsung
/// disimpan ke server, yang memeriksa ulang seluruh babnya; soal lain hanya
/// dikembalikan ke formulir bab. Ditutup dengan [IsianSoal].
class FormulirSoal extends ConsumerStatefulWidget {
  const FormulirSoal({
    super.key,
    this.awal,
    required this.peruntukan,
    required this.nomor,
    required this.level,
  });

  /// `null` = soal baru.
  final IsianSoal? awal;
  final PeruntukanSoal peruntukan;
  final int nomor;

  /// Level bab di formulir; soal Level 1 wajib punya rekaman suara.
  final Level level;

  @override
  ConsumerState<FormulirSoal> createState() => _FormulirSoalState();
}

class _FormulirSoalState extends ConsumerState<FormulirSoal> {
  late final _pertanyaan = TextEditingController(
    text: widget.awal?.pertanyaanTeks,
  );
  late final _teksAudio = TextEditingController(
    text: widget.awal?.teksAudioPrompt,
  );
  late final Map<String, TextEditingController> _opsi = {
    for (final (huruf, teks) in [
      ('A', widget.awal?.opsiA),
      ('B', widget.awal?.opsiB),
      ('C', widget.awal?.opsiC),
    ])
      huruf: TextEditingController(text: teks),
  };
  late JenisKompetensiSoal? _jenis = switch (widget.awal) {
    null => null,
    final awal => JenisKompetensiSoal.dariKode(awal.jenisKompetensiSoal),
  };
  late String? _kunci = widget.awal?.kunciJawaban;
  late String? _audio = widget.awal?.kunciAudio;
  late String? _ilustrasi = widget.awal?.kunciIlustrasi;

  bool get _sudahTersimpan => widget.awal?.id != null;

  @override
  void dispose() {
    _pertanyaan.dispose();
    _teksAudio.dispose();
    for (final c in _opsi.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    final soal = IsianSoal(
      id: widget.awal?.id,
      peruntukanSoal: widget.peruntukan.kode,
      jenisKompetensiSoal: _jenis!.kode,
      pertanyaanTeks: _pertanyaan.text.trim(),
      teksAudioPrompt: _teksAudio.text.trim().isEmpty
          ? null
          : _teksAudio.text.trim(),
      kunciAudio: _audio,
      kunciIlustrasi: _ilustrasi,
      opsiA: _opsi['A']!.text.trim(),
      opsiB: _opsi['B']!.text.trim(),
      opsiC: _opsi['C']!.text.trim(),
      kunciJawaban: _kunci!,
    );
    if (_sudahTersimpan) {
      await ref.read(layananMateriProvider).simpanSoal(soal);
    }
    if (mounted) Navigator.pop(context, soal);
  }

  String? _periksaOpsi(String huruf, String? isian) {
    final galat = validatorTeksMateri(
      'Isi pilihan $huruf, paling panjang $panjangMaksOpsi huruf.',
      panjangMaks: panjangMaksOpsi,
    )(isian);
    if (galat != null) return galat;
    final kembar =
        periksaOpsiBerbeda(_opsi['A']!.text, _opsi['B']!.text, _opsi['C']!.text)
            is Gagal;
    return kembar && huruf == daftarKunciJawaban.last
        ? 'Ketiga pilihan jawaban harus berbeda.'
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final nama = widget.peruntukan == PeruntukanSoal.latihanBab
        ? 'Soal Latihan ${widget.nomor}'
        : 'Soal Asesmen Ulang ${widget.nomor}';
    return KerangkaFormulir(
      judul: nama,
      labelKirim: _sudahTersimpan ? 'Simpan Soal' : 'Masukkan ke Bab',
      kirim: _simpan,
      isian: [
        Text(
          _sudahTersimpan
              ? 'Perubahan soal ini langsung tersimpan di server.'
              : 'Soal ini baru tersimpan setelah Anda menekan Simpan Bab.',
        ),
        DropdownButtonFormField<JenisKompetensiSoal>(
          initialValue: _jenis,
          decoration: const InputDecoration(labelText: 'Jenis soal'),
          items: [
            for (final j in JenisKompetensiSoal.values)
              DropdownMenuItem(value: j, child: Text(labelJenisSoal(j))),
          ],
          onChanged: (j) => _jenis = j,
          validator: (j) => j == null ? 'Pilih jenis soal.' : null,
        ),
        TextFormField(
          controller: _pertanyaan,
          maxLines: null,
          decoration: const InputDecoration(labelText: 'Pertanyaan'),
          validator: validatorTeksMateri('Isi pertanyaannya.'),
        ),
        for (final MapEntry(key: huruf, value: pengatur) in _opsi.entries)
          TextFormField(
            controller: pengatur,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: 'Pilihan $huruf'),
            validator: (isian) => _periksaOpsi(huruf, isian),
          ),
        DropdownButtonFormField<String>(
          initialValue: _kunci,
          decoration: const InputDecoration(labelText: 'Jawaban benar'),
          items: [
            for (final k in daftarKunciJawaban)
              DropdownMenuItem(value: k, child: Text('Pilihan $k')),
          ],
          onChanged: (k) => _kunci = k,
          validator: (k) => k == null ? 'Pilih jawaban yang benar.' : null,
        ),
        TextFormField(
          controller: _teksAudio,
          maxLines: null,
          decoration: const InputDecoration(
            labelText: 'Teks yang dibacakan',
            helperText: 'Isi rekaman suara. Boleh kosong.',
          ),
          validator: validatorDomain(periksaIstilahKlinis, pesanIstilahKlinis),
        ),
        IsianBerkas(
          jenis: JenisBerkasSoal.audio,
          awal: _audio,
          wajib: widget.level == Level.level1,
          onBerubah: (kunci) => _audio = kunci,
        ),
        IsianBerkas(
          jenis: JenisBerkasSoal.ilustrasi,
          awal: _ilustrasi,
          onBerubah: (kunci) => _ilustrasi = kunci,
        ),
      ],
    );
  }
}
