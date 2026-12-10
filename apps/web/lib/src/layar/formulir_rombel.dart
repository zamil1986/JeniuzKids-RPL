import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../rombel/layanan_rombel.dart';
import 'kerangka_formulir.dart';

/// Formulir Buat Rombel. Ditutup dengan `RingkasanRombel` bila berhasil.
class FormulirRombel extends ConsumerStatefulWidget {
  const FormulirRombel({super.key});

  @override
  ConsumerState<FormulirRombel> createState() => _FormulirRombelState();
}

class _FormulirRombelState extends ConsumerState<FormulirRombel> {
  final _nama = TextEditingController();
  final _tahunAjaran = TextEditingController();
  int? _tingkatKelas;

  @override
  void dispose() {
    _nama.dispose();
    _tahunAjaran.dispose();
    super.dispose();
  }

  Future<void> _buat() async {
    final rombel = await ref
        .read(layananRombelProvider)
        .buatRombel(
          namaRombel: _nama.text,
          tingkatKelas: _tingkatKelas!,
          tahunAjaran: _tahunAjaran.text,
        );
    if (mounted) Navigator.pop(context, rombel);
  }

  @override
  Widget build(BuildContext context) => KerangkaFormulir(
    judul: 'Buat Rombel',
    labelKirim: 'Buat Rombel',
    kirim: _buat,
    isian: [
      TextFormField(
        controller: _nama,
        textInputAction: TextInputAction.next,
        decoration: const InputDecoration(
          labelText: 'Nama rombel',
          helperText: 'Mis. Kelas III-A',
        ),
        validator: validatorDomain(
          (s) => rapikanTeksWajib(s, panjangMaks: panjangMaksNamaRombel),
          'Isi nama rombel, paling panjang $panjangMaksNamaRombel huruf.',
        ),
      ),
      DropdownButtonFormField<int>(
        decoration: const InputDecoration(labelText: 'Tingkat kelas'),
        items: [
          for (var i = tingkatKelasMin; i <= tingkatKelasMaks; i++)
            DropdownMenuItem(value: i, child: Text('Kelas $i')),
        ],
        onChanged: (nilai) => _tingkatKelas = nilai,
        validator: (nilai) => nilai == null ? 'Pilih tingkat kelas.' : null,
      ),
      TextFormField(
        controller: _tahunAjaran,
        decoration: const InputDecoration(
          labelText: 'Tahun ajaran',
          helperText: 'Mis. 2026/2027',
        ),
        validator: validatorDomain(
          (s) => periksaTahunAjaran(s.trim()),
          'Tulis seperti 2026/2027.',
        ),
      ),
    ],
  );
}
