import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/status_bab.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

final _idSiswa = UuidValue.fromString('a0000000-0000-4000-8000-000000000001');
final _idBab = UuidValue.fromString('b1000000-0000-4000-8000-000000000004');
final _dipasang = DateTime.utc(2026, 12, 1, 3);

/// Tiga keadaan bab: tuntas, remedial, dan belum pernah disentuh, dengan
/// bentuk JSON yang dibaca HP (PRD §8.1). JSON yang sama dibaca kembali di
/// `apps/mobile/test/status_bab_profil_test.dart`; ubah keduanya bersama.
final _contoh = [
  (
    nama: 'tuntas lewat asesmen',
    baris: StatusBabSiswa(
      idSiswa: _idSiswa,
      idBab: _idBab,
      skorBab: 60,
      skorAsesmenTerakhir: 85,
      isTuntas: true,
      sumberTuntas: 'ASESMEN',
      wajibUlangRemedial: false,
    ),
    domain: StatusBab(
      skorBab: 60,
      skorAsesmenTerakhir: 85,
      isTuntas: true,
      sumberTuntas: SumberTuntas.asesmen,
      waktuRemedialDitetapkan: null,
    ),
    json: {
      'idBab': 'b1000000-0000-4000-8000-000000000004',
      'skorBab': 60.0,
      'skorAsesmenTerakhir': 85.0,
      'isTuntas': true,
      'sumberTuntas': 'ASESMEN',
      'wajibUlangRemedial': false,
    },
  ),
  (
    nama: 'remedial',
    baris: StatusBabSiswa(
      idSiswa: _idSiswa,
      idBab: _idBab,
      skorBab: 90,
      skorAsesmenTerakhir: 55,
      isTuntas: false,
      wajibUlangRemedial: true,
      waktuRemedialDitetapkan: _dipasang,
    ),
    domain: StatusBab(
      skorBab: 90,
      skorAsesmenTerakhir: 55,
      isTuntas: false,
      sumberTuntas: null,
      waktuRemedialDitetapkan: _dipasang,
    ),
    json: {
      'idBab': 'b1000000-0000-4000-8000-000000000004',
      'skorBab': 90.0,
      'skorAsesmenTerakhir': 55.0,
      'isTuntas': false,
      'wajibUlangRemedial': true,
      'waktuRemedialDitetapkan': '2026-12-01T03:00:00.000Z',
    },
  ),
  (
    nama: 'belum pernah dilatih',
    baris: StatusBabSiswa(idSiswa: _idSiswa, idBab: _idBab),
    domain: StatusBab.awal,
    json: {
      'idBab': 'b1000000-0000-4000-8000-000000000004',
      'isTuntas': false,
      'wajibUlangRemedial': false,
    },
  ),
];

void main() {
  for (final (:nama, :baris, :domain, :json) in _contoh) {
    test('$nama: baris status_bab_siswa dibaca sebagai StatusBab', () {
      expect(baris.keDomain(), domain);
    });

    test('$nama: StatusBab dikirim ke HP dengan semua fieldnya', () {
      final kirim = domain.keProfil(_idBab).toJson()..remove('__className__');

      expect(kirim, json);
    });
  }
}
