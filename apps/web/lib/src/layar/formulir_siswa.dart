import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../rombel/layanan_rombel.dart';
import '../rombel/tanggal.dart';
import 'kerangka_formulir.dart';

/// Formulir Daftarkan Siswa (PRD §5.1). Tidak meminta email atau no. HP
/// siswa. Ditutup dengan [HasilPendaftaranSiswa] bila berhasil.
class FormulirSiswa extends ConsumerStatefulWidget {
  const FormulirSiswa({super.key, required this.rombel});

  final RingkasanRombel rombel;

  @override
  ConsumerState<FormulirSiswa> createState() => _FormulirSiswaState();
}

class _FormulirSiswaState extends ConsumerState<FormulirSiswa> {
  final _namaLengkap = TextEditingController();
  final _namaPanggilan = TextEditingController();
  final _nisn = TextEditingController();
  final _tanggalLahir = TextEditingController();
  final _pin = TextEditingController();
  final _usernameWali = TextEditingController();
  final _namaWali = TextEditingController();
  final _sandiWali = TextEditingController();
  bool _waliPunyaAkun = false;

  @override
  void dispose() {
    for (final c in [
      _namaLengkap,
      _namaPanggilan,
      _nisn,
      _tanggalLahir,
      _pin,
      _usernameWali,
      _namaWali,
      _sandiWali,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _daftarkan() async {
    final hasil = await ref
        .read(layananRombelProvider)
        .daftarkanSiswa(
          widget.rombel.id,
          DataSiswaBaru(
            namaLengkap: _namaLengkap.text,
            namaPanggilan: _namaPanggilan.text,
            nisnLokal: _nisn.text,
            tanggalLahir: bacaTanggal(_tanggalLahir.text)!,
            pin: _pin.text,
            usernameWali: _usernameWali.text,
            namaWali: _waliPunyaAkun ? null : _namaWali.text,
            kataSandiWali: _waliPunyaAkun ? null : _sandiWali.text,
          ),
        );
    if (mounted) Navigator.pop(context, hasil);
  }

  String? _periksaTanggal(String? isian) {
    final tanggal = bacaTanggal(isian ?? '');
    if (tanggal == null) return 'Tulis seperti 17-05-2019.';
    return periksaTanggalLahir(tanggal, sekarang: DateTime.now().toUtc())
            is Gagal
        ? 'Tanggal lahir tidak boleh sesudah hari ini.'
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final judulBagian = Theme.of(context).textTheme.titleLarge;
    return KerangkaFormulir(
      judul: 'Daftarkan Siswa',
      labelKirim: 'Daftarkan',
      kirim: _daftarkan,
      isian: [
        Text('Siswa ${widget.rombel.namaRombel}', style: judulBagian),
        TextFormField(
          controller: _namaLengkap,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'Nama lengkap'),
          validator: validatorDomain(
            (s) => rapikanTeksWajib(s, panjangMaks: panjangMaksNamaLengkap),
            'Isi nama lengkap, paling panjang $panjangMaksNamaLengkap huruf.',
          ),
        ),
        TextFormField(
          controller: _namaPanggilan,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'Nama panggilan'),
          validator: validatorDomain(
            (s) => rapikanTeksWajib(s, panjangMaks: panjangMaksNamaPanggilan),
            'Isi nama panggilan, paling panjang '
            '$panjangMaksNamaPanggilan huruf.',
          ),
        ),
        TextFormField(
          controller: _nisn,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'NISN'),
          validator: validatorDomain(
            (s) => rapikanTeksWajib(s, panjangMaks: panjangMaksNisn),
            'Isi NISN, paling panjang $panjangMaksNisn angka atau huruf.',
          ),
        ),
        TextFormField(
          controller: _tanggalLahir,
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Tanggal lahir',
            helperText: 'Tanggal-bulan-tahun, mis. 17-05-2019',
          ),
          validator: _periksaTanggal,
        ),
        TextFormField(
          controller: _pin,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(panjangPinProfil),
          ],
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'PIN Profil',
            helperText: '$panjangPinProfil angka, beri tahu anak dan walinya',
          ),
          validator: validatorDomain(
            periksaPinProfil,
            'PIN Profil harus $panjangPinProfil angka.',
          ),
        ),
        Text('Wali', style: judulBagian),
        CheckboxListTile(
          value: _waliPunyaAkun,
          onChanged: (nilai) => setState(() => _waliPunyaAkun = nilai ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          title: const Text('Wali sudah punya akun'),
        ),
        TextFormField(
          controller: _usernameWali,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Username atau no. HP wali',
          ),
          validator: validatorDomain(
            rapikanUsername,
            'Isi tanpa spasi, paling panjang $panjangMaksUsername huruf.',
          ),
        ),
        if (!_waliPunyaAkun) ...[
          TextFormField(
            controller: _namaWali,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Nama wali'),
            validator: validatorDomain(
              (s) => rapikanTeksWajib(s, panjangMaks: panjangMaksNamaLengkap),
              'Isi nama wali, paling panjang $panjangMaksNamaLengkap huruf.',
            ),
          ),
          IsianSandiAwal(
            controller: _sandiWali,
            label: 'Kata sandi awal wali',
            bantuan: 'Catat lalu berikan kepada wali.',
          ),
        ],
      ],
    );
  }
}

/// Kata sandi awal akun yang dibuat guru. Sengaja terbaca, karena guru harus
/// menyampaikannya ke pemilik akun.
class IsianSandiAwal extends StatelessWidget {
  const IsianSandiAwal({
    super.key,
    required this.controller,
    required this.label,
    required this.bantuan,
  });

  final TextEditingController controller;
  final String label;
  final String bantuan;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    autocorrect: false,
    enableSuggestions: false,
    decoration: InputDecoration(labelText: label, helperText: bantuan),
    validator: validatorDomain(
      periksaKataSandi,
      'Pakai paling sedikit $panjangMinKataSandi huruf atau angka.',
    ),
  );
}
