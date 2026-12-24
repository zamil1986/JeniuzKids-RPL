import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

/// Membaca status bab kiriman server (PRD §8.1) sebagai [StatusBab] domain,
/// mis. untuk `progresPerkiraan`. Bab yang tidak dikirim server memakai
/// [StatusBab.awal]. Arah sebaliknya ada di
/// `jeniuzkids_server/lib/src/status_bab.dart`.
extension StatusBabDariServer on StatusBabProfil {
  StatusBab keDomain() => StatusBab(
    skorBab: skorBab,
    skorAsesmenTerakhir: skorAsesmenTerakhir,
    isTuntas: isTuntas,
    sumberTuntas: switch (sumberTuntas) {
      null => null,
      final kode => SumberTuntas.dariKode(kode),
    },
    waktuRemedialDitetapkan: waktuRemedialDitetapkan,
  );
}
