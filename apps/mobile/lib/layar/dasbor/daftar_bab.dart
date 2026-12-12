import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart' show BabPaket;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../data/basis_data.dart';
import '../../data/simpanan_paket.dart';
import '../../data/status_bab_profil.dart';
import '../../keadaan/klien.dart';
import '../../keadaan/paket.dart';
import '../../keadaan/profil.dart';
import '../../keadaan/sesi.dart';
import '../ganti_profil/lembar_ganti_profil.dart';
import 'kartu_rapor.dart' show labelKompetensi;

/// Paket level aktif anak yang dipilih di Layar 2; `null` bila belum
/// diunduh.
final _paketTerpilihProvider = FutureProvider<PaketTersimpan?>((ref) async {
  final level = ref.watch(profilTerpilihProvider.select((p) => p?.levelAktif));
  if (level == null) return null;
  ref.watch(
    paketTersimpanProvider.select((p) => p.value?[level]?.folderBerkas),
  );
  return ref.watch(simpananPaketProvider).baca(level);
});

/// Antrean latihan anak yang dipilih, milik akun yang masuk saja.
final _antreanTerpilihProvider = StreamProvider<List<BarisAntreanLatihan>>((
  ref,
) {
  final idPendamping = ref.watch(sesiProvider.select((s) => s?.idPengguna));
  final idSiswa = ref.watch(profilTerpilihProvider.select((p) => p?.idSiswa));
  if (idPendamping == null || idSiswa == null) return Stream.value(const []);
  final db = ref.watch(basisDataProvider);
  return (db.select(db.antreanLatihan)..where(
        (a) => a.idPendamping.equals(idPendamping) & a.idSiswa.equals(idSiswa),
      ))
      .watch();
});

/// Daftar bab level aktif anak yang dipilih (PRD §9 Layar 2): kompetensi,
/// Skor Bab, status kiriman, lencana Wajib Ulang, dan "Dampingi Latihan".
/// Skor dan status bab adalah perkiraan HP: status server ditambah percobaan
/// yang belum ditolak, dihitung dengan fungsi domain yang sama seperti
/// Layar 1.
class DaftarBab extends ConsumerWidget {
  const DaftarBab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilTerpilihProvider);
    if (profil == null || profil.levelAktif == null) {
      return const SizedBox.shrink();
    }
    final paket = ref.watch(_paketTerpilihProvider).value;
    final antrean = ref.watch(_antreanTerpilihProvider).value ?? const [];
    final teks = Theme.of(context).textTheme;

    final judul = Text('Bab ${profil.namaPanggilan}', style: teks.titleLarge);
    if (paket == null || paket.isi.bab.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(Ruang.r4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Ruang.r2,
            children: [
              judul,
              Text(
                'Daftar bab tampil setelah Paket Offline '
                'Level ${profil.levelAktif!.urutan} diunduh.',
                style: teks.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }

    final bab = [...paket.isi.bab]
      ..sort((a, b) => a.nomorUrutBab.compareTo(b.nomorUrutBab));
    final status = statusBabPerkiraan(
      ambangLulusBabLevelAktif: {
        for (final b in bab) b.id.uuid: b.ambangLulusBab,
      },
      statusBabServer: {
        for (final s in profil.statusBab) s.idBab.uuid: s.keDomain(),
      },
      antreanTertunda: [
        for (final a in antrean)
          if (a.status != StatusAntrean.ditolak)
            PercobaanTertunda(
              idBab: a.idBab,
              skor: a.skor,
              waktuKerjaAsli: a.waktuKerjaAsli.toUtc(),
            ),
      ],
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Ruang.r4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Ruang.r2,
          children: [
            judul,
            for (final b in bab)
              _BarisBab(
                bab: b,
                status: status[b.id.uuid] ?? StatusBab.awal,
                antrean: [
                  for (final a in antrean)
                    if (a.idBab == b.id.uuid) a.status,
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _BarisBab extends StatelessWidget {
  const _BarisBab({
    required this.bab,
    required this.status,
    required this.antrean,
  });

  final BabPaket bab;
  final StatusBab status;

  /// Status setiap percobaan bab ini di HP.
  final List<StatusAntrean> antrean;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skor = status.skorBab;
    final tertunda = antrean.where((s) => s == StatusAntrean.tertunda).length;
    final kompetensi = labelKompetensi(
      Kompetensi.dariKode(bab.kategoriKompetensi),
    );
    return Container(
      key: ValueKey('bab-${bab.id.uuid}'),
      padding: const EdgeInsets.symmetric(vertical: Ruang.r2),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: WarnaJeniuzKids.garis)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Ruang.r2,
        children: [
          Text(
            '$kompetensi · Bab ${bab.nomorUrutBab}: ${bab.judulBab}',
            style: teks.titleMedium,
          ),
          Text(
            skor == null ? 'Belum dikerjakan' : 'Skor Bab ${skor.round()}',
            style: teks.bodyMedium,
          ),
          Wrap(
            spacing: Ruang.r2,
            runSpacing: Ruang.r2,
            children: [
              if (status.isTuntas) const Lencana(StatusJeniuzKids.babTuntas),
              if (status.wajibUlangRemedial)
                const Lencana(StatusJeniuzKids.babWajibUlang),
              if (tertunda > 0)
                Lencana(
                  StatusJeniuzKids.tertunda,
                  label: '$tertunda percobaan tertunda',
                )
              else if (antrean.contains(StatusAntrean.diterima))
                const Lencana(
                  StatusJeniuzKids.diterima,
                  label: 'Diterima server',
                ),
            ],
          ),
          OutlinedButton.icon(
            onPressed: () => bukaLembarGantiProfil(context),
            icon: const Icon(IkonJeniuzKids.lanjut),
            label: const Text('Dampingi Latihan'),
          ),
        ],
      ),
    );
  }
}
