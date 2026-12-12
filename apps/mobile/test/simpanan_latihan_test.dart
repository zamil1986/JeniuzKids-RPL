import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/simpanan_latihan.dart';

import 'bantuan_offline.dart';

/// AT-4 (PRD §11, REQ-F04/N-01) di drift: percobaan latihan offline masuk
/// Antrean Tertunda dengan UUID v4 dan waktu kerja asli dari jam HP.
void main() {
  late JeniuzKidsOfflineDb db;
  const idWali = '11111111-2222-4333-8444-555555555555';
  final senin = DateTime.utc(2026, 12, 7, 8, 15);

  setUp(() => db = JeniuzKidsOfflineDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<PercobaanLatihan> simpan(List<String?> jawaban) =>
      SimpananLatihan(db).simpan(
        idSiswa: idBudi,
        idPendamping: idWali,
        idBab: 'bab-9',
        jawaban: jawaban,
        kunci: const ['A', 'B', 'C'],
        waktuKerjaAsli: senin,
      );

  test('AT-4: percobaan masuk antrean TERTUNDA dengan UUID v4 dan '
      'waktu_kerja_asli', () async {
    final p = await simpan(const ['A', 'B', 'A']);

    final baris = await db.select(db.antreanLatihan).get();
    expect(baris, hasLength(1));
    final a = baris.single;
    expect(isUuidV4(a.idPercobaanLokal), isTrue, reason: a.idPercobaanLokal);
    expect(a.idPercobaanLokal, p.idPercobaanLokal);
    // Drift menyimpan detik epoch dan membacanya sebagai waktu lokal: momennya
    // sama.
    expect(a.waktuKerjaAsli.toUtc(), senin);
    expect(a.status, StatusAntrean.tertunda);
    expect(a.idSiswa, idBudi);
    expect(a.idPendamping, idWali);
    expect(a.idBab, 'bab-9');
    expect(a.skor, 66.67);
    expect(a.kodeTolak, isNull);
  });

  test('pengulangan tanpa batas: setiap percobaan baris baru dengan UUID '
      'berbeda', () async {
    for (var i = 0; i < 3; i++) {
      await simpan(const ['A', 'B', 'C']);
    }
    final baris = await db.select(db.antreanLatihan).get();
    expect(baris, hasLength(3));
    expect({for (final b in baris) b.idPercobaanLokal}, hasLength(3));
  });
}
