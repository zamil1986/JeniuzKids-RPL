/// Latihan Anak (Layar 1): Paket Offline level aktif, peta bab perkiraan, dan
/// penyimpanan percobaan ke Antrean Tertunda. Semuanya dari HP, tanpa server.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../data/basis_data.dart';
import '../data/simpanan_latihan.dart';
import '../data/simpanan_paket.dart';
import '../data/status_bab_profil.dart';
import 'klien.dart';
import 'paket.dart';
import 'profil_anak_aktif.dart';

final simpananLatihanProvider = Provider<SimpananLatihan>(
  (ref) => SimpananLatihan(ref.watch(basisDataProvider)),
);

/// Paket level aktif profil yang terbuka; `null` bila belum diunduh. Dibaca
/// ulang setelah paket level itu diunduh ulang.
final paketProfilAktifProvider = FutureProvider<PaketTersimpan?>((ref) async {
  final level = ref.watch(profilAktifProvider.select((p) => p?.levelAktif));
  if (level == null) return null;
  ref.watch(
    paketTersimpanProvider.select((p) => p.value?[level]?.folderBerkas),
  );
  return ref.watch(simpananPaketProvider).baca(level);
});

/// Peta bab perkiraan profil yang terbuka: status bab server ditambah
/// percobaan di antrean HP yang tidak ditolak. Percobaan yang sudah
/// diterima ikut dihitung karena status bab di HP baru diperbarui saat
/// profil disegarkan; menerapkannya lagi tidak mengubah hasil (high-water
/// mark, ADR-0003). `null` selama paket atau antrean belum terbaca.
final petaBabProfilAktifProvider = Provider<PetaBab?>((ref) {
  final profil = ref.watch(profilAktifProvider);
  final paket = ref.watch(paketProfilAktifProvider).value;
  final antrean = ref.watch(antreanProfilAktifProvider).value;
  if (profil == null || paket == null || antrean == null) return null;
  if (paket.isi.bab.isEmpty) return null;
  return petaBab(
    babLevelAktif: [
      for (final b in paket.isi.bab)
        BabLevelAktif(
          idBab: b.id.uuid,
          nomorUrutBab: b.nomorUrutBab,
          ambangLulusBab: b.ambangLulusBab,
        ),
    ],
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
});
