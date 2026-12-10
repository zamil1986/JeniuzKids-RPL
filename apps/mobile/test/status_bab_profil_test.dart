import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_mobile/data/status_bab_profil.dart';

/// JSON kiriman server (PRD §8.1), sama dengan yang dihasilkan di
/// `jeniuzkids_server/test/unit/status_bab_test.dart`; ubah keduanya bersama.
void main() {
  const idBab = 'b1000000-0000-4000-8000-000000000004';
  final contoh = {
    'tuntas lewat asesmen': (
      {
        'idBab': idBab,
        'skorBab': 60.0,
        'skorAsesmenTerakhir': 85.0,
        'isTuntas': true,
        'sumberTuntas': 'ASESMEN',
        'wajibUlangRemedial': false,
      },
      StatusBab(
        skorBab: 60,
        skorAsesmenTerakhir: 85,
        isTuntas: true,
        sumberTuntas: SumberTuntas.asesmen,
        waktuRemedialDitetapkan: null,
      ),
    ),
    'remedial': (
      {
        'idBab': idBab,
        'skorBab': 90.0,
        'skorAsesmenTerakhir': 55.0,
        'isTuntas': false,
        'wajibUlangRemedial': true,
        'waktuRemedialDitetapkan': '2026-12-01T03:00:00.000Z',
      },
      StatusBab(
        skorBab: 90,
        skorAsesmenTerakhir: 55,
        isTuntas: false,
        sumberTuntas: null,
        waktuRemedialDitetapkan: DateTime.utc(2026, 12, 1, 3),
      ),
    ),
    'belum pernah dilatih': (
      {'idBab': idBab, 'isTuntas': false, 'wajibUlangRemedial': false},
      StatusBab.awal,
    ),
  };

  contoh.forEach((nama, c) {
    final (json, domain) = c;
    test('$nama: kiriman server dibaca sebagai StatusBab', () {
      expect(StatusBabProfil.fromJson(json).keDomain(), domain);
    });
  });
}
