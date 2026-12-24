import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../data/basis_data.dart';
import '../../keadaan/klien.dart';
import '../../keadaan/profil.dart';
import '../../keadaan/sesi.dart';
import '../pesan_galat.dart';

/// Panel Persetujuan Wali untuk anak yang dipilih (PRD §5.9, §9 Layar 2),
/// khusus wali. Perubahan langsung dikirim ke server, jadi butuh sambungan;
/// HP baru diubah setelah server menerimanya.
class PanelPersetujuan extends ConsumerStatefulWidget {
  const PanelPersetujuan({super.key});

  @override
  ConsumerState<PanelPersetujuan> createState() => _PanelPersetujuanState();
}

class _PanelPersetujuanState extends ConsumerState<PanelPersetujuan> {
  bool _menyimpan = false;
  String? _galat;

  Future<void> _simpan(
    BarisProfilAnak profil,
    StatusPersetujuan status,
    bool izinBerbagiTbm,
  ) async {
    final idPendamping = ref.read(sesiProvider)?.idPengguna;
    if (idPendamping == null) return;
    setState(() {
      _menyimpan = true;
      _galat = null;
    });
    String? galat;
    try {
      await ref.read(manajerTokenProvider).restore();
      final hasil = await ref
          .read(klienProvider)
          .rombelPdp
          .simpanPersetujuanWali(
            UuidValue.fromString(profil.idSiswa),
            status.kode,
            izinBerbagiTbm,
          );
      await ref
          .read(simpananProfilProvider)
          .simpanPersetujuan(idPendamping, hasil);
    } on GalatJeniuzKids catch (g) {
      galat = g.pesan;
    } on Exception {
      galat =
          'Belum tersambung ke server. Persetujuan belum berubah; coba '
          'lagi saat HP tersambung.';
    }
    if (!mounted) return;
    setState(() {
      _menyimpan = false;
      _galat = galat;
    });
  }

  @override
  Widget build(BuildContext context) {
    final peran = ref.watch(sesiProvider.select((s) => s?.peran));
    final profil = ref.watch(profilTerpilihProvider);
    if (peran != Peran.wali || profil == null) return const SizedBox.shrink();
    final teks = Theme.of(context).textTheme;
    final nama = profil.namaPanggilan;
    final disetujui = profil.statusPersetujuan == StatusPersetujuan.disetujui;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Ruang.r2,
          children: [
            Text('Persetujuan untuk $nama', style: teks.titleLarge),
            if (profil.statusPersetujuan == StatusPersetujuan.menunggu)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Ruang.r2,
                children: [
                  const Icon(IkonJeniuzKids.info),
                  Expanded(
                    child: Text(
                      'Bapak/Ibu belum memberi persetujuan. $nama tetap bisa '
                      'belajar dan diasesmen guru. Relawan TBM baru bisa '
                      'mendampingi setelah Bapak/Ibu setuju dan memberi izin.',
                      style: teks.bodyMedium,
                    ),
                  ),
                ],
              ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: disetujui,
              onChanged: _menyimpan
                  ? null
                  : (setuju) => _simpan(
                      profil,
                      setuju == true
                          ? StatusPersetujuan.disetujui
                          : StatusPersetujuan.dicabut,
                      false,
                    ),
              title: Text(
                'Saya setuju data belajar $nama dipakai untuk pendampingan '
                'belajar.',
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: profil.izinBerbagiTbm,
              onChanged: _menyimpan || !disetujui
                  ? null
                  : (izin) =>
                        _simpan(profil, StatusPersetujuan.disetujui, izin),
              title: const Text('Izinkan Relawan TBM mendampingi'),
              subtitle: Text(
                'Relawan hanya melihat nama panggilan, kelas, level, progres, '
                'dan bab yang belum tuntas. Izin bisa dimatikan kapan saja.',
              ),
            ),
            if (_galat case final pesan?) PesanGalat(pesan),
          ],
        ),
      ),
    );
  }
}
