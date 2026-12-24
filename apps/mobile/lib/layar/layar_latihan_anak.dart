import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart' show BabPaket;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../data/basis_data.dart';
import '../keadaan/jaringan.dart';
import '../keadaan/latihan.dart';
import '../keadaan/profil_anak_aktif.dart';
import 'ganti_profil/lembar_ganti_profil.dart';
import 'latihan/peta_bab_anak.dart';
import 'latihan/sesi_latihan.dart';

/// Layar 1: Latihan Anak untuk profil yang dibuka dengan PIN (PRD §9).
/// Sapaan, lencana level, indikator Online/Offline, Ganti Teman, progres
/// perkiraan, peta bab, dan area soal. Semuanya berjalan dari HP tanpa
/// jaringan.
class LayarLatihanAnak extends ConsumerStatefulWidget {
  const LayarLatihanAnak({super.key, required this.profil});

  final BarisProfilAnak profil;

  @override
  ConsumerState<LayarLatihanAnak> createState() => _LayarLatihanAnakState();
}

class _LayarLatihanAnakState extends ConsumerState<LayarLatihanAnak> {
  BabPaket? _babTerbuka;

  @override
  void didUpdateWidget(LayarLatihanAnak lama) {
    super.didUpdateWidget(lama);
    // Ganti Teman: latihan yang setengah jalan milik anak lain ditutup.
    if (lama.profil.idSiswa != widget.profil.idSiswa) _babTerbuka = null;
  }

  @override
  Widget build(BuildContext context) {
    final paket = ref.watch(paketProfilAktifProvider);
    final bab = _babTerbuka;
    final isiPaket = paket.value;
    return Scaffold(
      body: SafeArea(
        // Paling banyak sekitar 10 bab: cukup satu kolom yang digulir.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Ruang.r6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (bab != null && isiPaket != null)
                SesiLatihan(
                  key: ValueKey(bab.id),
                  idSiswa: widget.profil.idSiswa,
                  bab: bab,
                  paket: isiPaket,
                  onSelesai: () => setState(() => _babTerbuka = null),
                )
              else ...[
                _Kepala(profil: widget.profil),
                const SizedBox(height: Ruang.r6),
                switch (paket) {
                  AsyncData(value: null) || AsyncError() => Text(
                    'Latihan belum ada di HP ini. Minta pendamping mengunduh '
                    'paket di dasbor.',
                    style: TeksAnak.dasar,
                  ),
                  AsyncData(value: final p?) => _Peta(
                    bab: p.isi.bab,
                    onBuka: (b) => setState(() => _babTerbuka = b),
                  ),
                  _ => const SizedBox.shrink(),
                },
                const SizedBox(height: Ruang.r6),
                OutlinedButton.icon(
                  onPressed: () => bukaLembarGantiProfil(context),
                  icon: const Icon(IkonJeniuzKids.gantiTeman),
                  label: const Text('Ganti Teman'),
                ),
                const SizedBox(height: Ruang.r4),
                TextButton.icon(
                  onPressed: ref.read(idProfilAktifProvider.notifier).tutup,
                  icon: const Icon(IkonJeniuzKids.keluar),
                  label: const Text('Selesai, kembalikan ke pendamping'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Peta extends ConsumerWidget {
  const _Peta({required this.bab, required this.onBuka});

  final List<BabPaket> bab;
  final ValueChanged<BabPaket> onBuka;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peta = ref.watch(petaBabProfilAktifProvider);
    if (peta == null) return const SizedBox.shrink();
    return PetaBabAnak(peta: peta, bab: bab, onBuka: onBuka);
  }
}

/// Sapaan, lencana level dan jenjang, indikator Online/Offline, dan jumlah
/// latihan yang belum terkirim.
class _Kepala extends ConsumerWidget {
  const _Kepala({required this.profil});

  final BarisProfilAnak profil;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final antrean = ref.watch(antreanProfilAktifProvider).value ?? const [];
    final tertunda = antrean
        .where((a) => a.status == StatusAntrean.tertunda)
        .length;
    final tersambung = ref.watch(tersambungProvider).value ?? false;
    final level = profil.levelAktif;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Ruang.r3,
      children: [
        Row(
          spacing: Ruang.r4,
          children: [
            AvatarProfil(
              avatar: avatarUntuk(profil.idSiswa),
              inisial: profil.namaPanggilan,
              ukuran: 72,
            ),
            Expanded(
              child: Text(
                'Halo, ${profil.namaPanggilan}!',
                style: TeksAnak.judul,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: Ruang.r3,
          runSpacing: Ruang.r2,
          children: [
            if (level != null) _LencanaLevel(level),
            Lencana(
              tersambung ? StatusJeniuzKids.online : StatusJeniuzKids.offline,
            ),
          ],
        ),
        Text(
          tertunda == 0
              ? 'Semua latihanmu sudah terkirim.'
              : '$tertunda latihan menunggu dikirim.',
          style: TeksAnak.dasar,
        ),
      ],
    );
  }
}

/// Level dan jenjang tidak diberi warna status (packages/tampilan README).
class _LencanaLevel extends StatelessWidget {
  const _LencanaLevel(this.level);

  final Level level;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: Ruang.r3,
      vertical: Ruang.r1,
    ),
    decoration: BoxDecoration(
      color: WarnaJeniuzKids.permukaanRedup,
      borderRadius: const BorderRadius.all(RadiusJeniuzKids.penuh),
      border: Border.all(color: WarnaJeniuzKids.garis),
    ),
    child: Text(
      'Level ${level.urutan} · ${_jenjang(level.jenjangBskap)}',
      style: TeksAnak.label.copyWith(color: WarnaJeniuzKids.tinta),
    ),
  );
}

String _jenjang(JenjangBskap j) => switch (j) {
  JenjangBskap.jenjangA => 'Jenjang A',
  JenjangBskap.jenjangB1B3 => 'Jenjang B1–B3',
  JenjangBskap.jenjangC => 'Jenjang C',
};
