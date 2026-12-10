import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../rombel/layanan_rombel.dart';
import 'formulir_siswa.dart';
import 'kerangka_formulir.dart';

/// Tombol di Dasbor Guru untuk membuat akun Perangkat Kelas rombel ini.
class TombolPerangkatKelas extends StatelessWidget {
  const TombolPerangkatKelas(this.rombel, {super.key});

  final RingkasanRombel rombel;

  Future<void> _buka(BuildContext context) async {
    final username = await Navigator.push(
      context,
      MaterialPageRoute<String>(
        builder: (_) => FormulirPerangkatKelas(rombel: rombel),
      ),
    );
    if (username == null || !context.mounted) return;
    await tampilkanKabar(
      context,
      judul: 'Akun Perangkat Kelas siap',
      isi:
          'Buka aplikasi JeniuzKids di gawai sekolah, lalu masuk dengan '
          'username "$username" dan kata sandi yang baru dibuat.',
    );
  }

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: () => _buka(context),
    icon: const Icon(IkonJeniuzKids.perangkat),
    label: const Text('Perangkat Kelas'),
  );
}

/// Formulir akun Perangkat Kelas. Ditutup dengan username-nya bila berhasil.
class FormulirPerangkatKelas extends ConsumerStatefulWidget {
  const FormulirPerangkatKelas({super.key, required this.rombel});

  final RingkasanRombel rombel;

  @override
  ConsumerState<FormulirPerangkatKelas> createState() =>
      _FormulirPerangkatKelasState();
}

class _FormulirPerangkatKelasState
    extends ConsumerState<FormulirPerangkatKelas> {
  final _username = TextEditingController();
  final _sandi = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _sandi.dispose();
    super.dispose();
  }

  Future<void> _buat() async {
    final username = await ref
        .read(layananRombelProvider)
        .buatPerangkatKelas(
          widget.rombel.id,
          username: _username.text,
          kataSandi: _sandi.text,
        );
    if (mounted) Navigator.pop(context, username);
  }

  @override
  Widget build(BuildContext context) => KerangkaFormulir(
    judul: 'Perangkat Kelas',
    labelKirim: 'Buat Akun',
    kirim: _buat,
    isian: [
      Text(
        'Akun ini untuk gawai sekolah di ${widget.rombel.namaRombel}. '
        'Gunanya hanya untuk mengerjakan asesmen ulang dengan token.',
      ),
      TextFormField(
        controller: _username,
        textInputAction: TextInputAction.next,
        decoration: const InputDecoration(
          labelText: 'Username',
          helperText: 'Mis. perangkat_3a',
        ),
        validator: validatorDomain(
          rapikanUsername,
          'Isi tanpa spasi, paling panjang $panjangMaksUsername huruf.',
        ),
      ),
      IsianSandiAwal(
        controller: _sandi,
        label: 'Kata sandi',
        bantuan: 'Catat untuk masuk di gawai sekolah.',
      ),
    ],
  );
}
