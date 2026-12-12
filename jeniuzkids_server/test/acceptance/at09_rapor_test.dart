@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-9 bagian rapor (PRD §11, REQ-N02) dan `pelaporan.raporSiswa` (PRD §8,
/// tiket 43): wali meminta rapor anak lain → 403; Perangkat Kelas → 403;
/// Relawan TBM hanya atribut minimal §5.9; rapor tanpa peringkat. Seed: wali
/// Budi dan Siti; binaan TBM Budi dan Citra; guru memegang I-A dan III-A;
/// tidak ada `riwayat_asesmen`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-9 Rapor siswa', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
    });

    Future<RaporSiswa> rapor(TestSessionBuilder sesi, String nama) async =>
        endpoints.pelaporan.raporSiswa(sesi, (await siswaSeed(db, nama)).id!);

    Future<Pengguna> akun(String username) async =>
        (await Pengguna.db.findFirstRow(
          db,
          where: (p) => p.noHpAtauUsername.equals(username),
        ))!;

    group('AT-9: akses ditolak', () {
      test('wali meminta rapor anak lain → 403', () async {
        await expectLater(
          rapor(await bantuan.wali(), 'Citra'),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('Perangkat Kelas meminta rapor siswa rombelnya → 403', () async {
        await expectLater(
          rapor(await bantuan.perangkat3A(), 'Siti'),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });

      test('Kepala Sekolah tidak membuka rapor individu → 403', () async {
        await expectLater(
          rapor(await bantuan.kepsek(), 'Budi'),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });

      test('Relawan TBM meminta siswa yang bukan binaan → 403', () async {
        await expectLater(
          rapor(await bantuan.relawan(), 'Siti'),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('guru meminta rapor siswa rombel lain → 403', () async {
        await buatAkun(
          db,
          namaLengkap: 'Guru Lain',
          username: 'guru.lain',
          kataSandi: 'rahasia123',
          peran: Peran.guruKelas,
        );
        await expectLater(
          rapor(await bantuan.sebagai('guru.lain', 'rahasia123'), 'Budi'),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('id siswa yang tidak ada → 403, bukan 404', () async {
        await expectLater(
          endpoints.pelaporan.raporSiswa(
            await bantuan.wali(),
            const Uuid().v4obj(),
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });
    });

    test('wali: rapor Budi berisi level, progres, dan Skor Bab', () async {
      final r = await rapor(await bantuan.wali(), 'Budi');

      expect(r.namaPanggilan, 'Budi');
      expect(r.namaRombel, 'Kelas I-A');
      expect(r.idLevelAktif, 'LEVEL_1');
      expect(r.statusBelajar, 'BERLATIH');
      expect(r.persentaseProgres, 80);
      expect(r.terbatas, isFalse);
      expect(
        [for (final b in r.bab) b.nomorUrutBab],
        [
          1, 2, 3, 4, 5, 6, 7, 8, 9, 10, //
        ],
      );
      expect(
        [for (final b in r.bab) b.skorBab],
        [
          90, 80, 100, 90, 80, 90, 100, 80, null, 50, //
        ],
      );
      expect(
        [for (final b in r.bab) b.isTuntas],
        [
          ...List.filled(8, true),
          false,
          false,
        ],
      );
      // Seed tidak membuat riwayat asesmen.
      expect(r.riwayatAsesmen, isEmpty);
    });

    test('guru: rapor Citra di rombelnya menandai bab Wajib Ulang', () async {
      final r = await rapor(await bantuan.guru(), 'Citra');

      expect(r.statusBelajar, 'REMEDIAL_BAB');
      expect(
        [
          for (final b in r.bab)
            if (b.wajibUlangRemedial) b.nomorUrutBab,
        ],
        [4, 10],
      );
    });

    test('wali tetap bisa membuka rapor anaknya yang sudah Lulus', () async {
      final siti = await siswaSeed(db, 'Siti');
      await Siswa.db.updateRow(
        db,
        siti.copyWith(statusKeanggotaan: StatusKeanggotaan.lulus.kode),
      );
      final r = await rapor(await bantuan.wali(), 'Siti');
      expect(r.idLevelAktif, 'LEVEL_2');
    });

    test('riwayat asesmen: terbaru dulu, dengan Nilai Total dan catatan; '
        'catatan kosong sesudah anonimisasi tidak dikirim', () async {
      final budi = await siswaSeed(db, 'Budi');
      final guru = await akun('guru_jlarem1');
      final awal = DateTime.utc(2026, 7, 20, 8);
      await RiwayatAsesmen.db.insertRow(
        db,
        RiwayatAsesmen(
          idSiswa: budi.id!,
          jenisAsesmen: 'ASESMEN_AWAL',
          idLevelRekomendasi: 'LEVEL_1',
          idLevelHasil: 'LEVEL_1',
          idGuruPenguji: guru.id!,
          skorDiagnostik: 40,
          nilaiTotal: 42.5,
          keputusanAsesmen: 'PENETAPAN_LEVEL_AWAL',
          catatanPedagogisGuru: 'Budi sudah mengenal huruf vokal.',
          waktuMulai: awal,
          waktuPengesahan: awal.add(const Duration(minutes: 30)),
        ),
      );
      final sesi = await _sesiDisahkan(db, budi, guru);
      await RiwayatAsesmen.db.insertRow(
        db,
        RiwayatAsesmen(
          idSiswa: budi.id!,
          jenisAsesmen: 'ASESMEN_ULANG',
          idSesi: sesi.id,
          idLevelDiuji: 'LEVEL_1',
          idLevelHasil: 'LEVEL_1',
          idGuruPenguji: guru.id!,
          rincianSkorPerBab: const {},
          nilaiTotal: 70,
          keputusanAsesmen: 'TETAP_PADA_LEVEL_REMEDIAL',
          catatanPedagogisGuru: '',
          waktuMulai: awal.add(const Duration(days: 60)),
          waktuPengesahan: awal.add(const Duration(days: 60, minutes: 40)),
        ),
      );

      final r = await rapor(await bantuan.wali(), 'Budi');

      expect(
        [for (final a in r.riwayatAsesmen) a.keputusanAsesmen],
        [
          'TETAP_PADA_LEVEL_REMEDIAL',
          'PENETAPAN_LEVEL_AWAL',
        ],
      );
      final [ulang, pertama] = r.riwayatAsesmen;
      expect(ulang.jenisAsesmen, 'ASESMEN_ULANG');
      expect(ulang.idLevelDiuji, 'LEVEL_1');
      expect(ulang.nilaiTotal, 70);
      expect(ulang.catatanPedagogis, isNull);
      expect(pertama.nilaiTotal, 42.5);
      expect(pertama.idLevelDiuji, isNull);
      expect(pertama.idLevelHasil, 'LEVEL_1');
      expect(pertama.catatanPedagogis, 'Budi sudah mengenal huruf vokal.');
      expect(
        pertama.waktuPengesahan,
        awal.add(const Duration(minutes: 30)),
      );
    });

    test('Relawan TBM: hanya atribut minimal §5.9, tanpa Skor Bab, '
        'catatan, maupun Nilai Total', () async {
      final budi = await siswaSeed(db, 'Budi');
      await RiwayatAsesmen.db.insertRow(
        db,
        RiwayatAsesmen(
          idSiswa: budi.id!,
          jenisAsesmen: 'ASESMEN_AWAL',
          idLevelRekomendasi: 'LEVEL_1',
          idLevelHasil: 'LEVEL_1',
          idGuruPenguji: (await akun('guru_jlarem1')).id!,
          nilaiTotal: 42.5,
          keputusanAsesmen: 'PENETAPAN_LEVEL_AWAL',
          catatanPedagogisGuru: 'Catatan rahasia guru.',
          waktuMulai: DateTime.utc(2026, 7, 20),
        ),
      );

      final r = await rapor(await bantuan.relawan(), 'Budi');

      expect(r.terbatas, isTrue);
      expect(r.persentaseProgres, 80);
      expect([for (final b in r.bab) b.nomorUrutBab], [9, 10]);
      expect([for (final b in r.bab) b.skorBab], [null, null]);
      expect(r.riwayatAsesmen, isEmpty);
      final teks = r.toJson().toString();
      for (final terlarang in [
        'Budi Raharjo',
        'Catatan rahasia',
        '42.5',
        'nilaiTotal',
        'skorBab',
      ]) {
        expect(teks, isNot(contains(terlarang)));
      }
    });

    test(
      'rapor tanpa peringkat maupun perbandingan dengan siswa lain',
      () async {
        final r = await rapor(await bantuan.guru(), 'Budi');
        final json = r.toJson();

        expect(json.keys.toSet()..remove('__className__'), {
          'idSiswa',
          'namaPanggilan',
          'namaRombel',
          'idLevelAktif',
          'statusBelajar',
          'persentaseProgres',
          'terbatas',
          'bab',
          'riwayatAsesmen',
        });
        expect(
          {
            for (final b in r.bab) ...b.toJson().keys,
          }..remove('__className__'),
          {
            'idBab',
            'kategoriKompetensi',
            'nomorUrutBab',
            'judulBab',
            'skorBab',
            'isTuntas',
            'wajibUlangRemedial',
          },
        );
        // Tidak ada nama siswa lain di rapor Budi.
        final teks = json.toString();
        for (final lain in ['Andi', 'Siti', 'Citra', 'Rina']) {
          expect(teks, isNot(contains(lain)));
        }
      },
    );
  });
}

/// Sesi asesmen ulang yang sudah disahkan, syarat `chk_jenis` untuk baris
/// `ASESMEN_ULANG`.
Future<SesiAsesmenUlang> _sesiDisahkan(
  Session db,
  Siswa siswa,
  Pengguna guru,
) {
  final mulai = DateTime.utc(2026, 9, 18, 8);
  return SesiAsesmenUlang.db.insertRow(
    db,
    SesiAsesmenUlang(
      idSiswa: siswa.id!,
      idRombel: siswa.idRombel,
      idLevelDiuji: 'LEVEL_1',
      idGuruPembuat: guru.id!,
      token: '4321',
      kedaluwarsaPada: mulai.add(masaBerlakuTokenSesi),
      statusSesi: 'DISAHKAN',
      jawaban: const [],
      waktuMulai: mulai,
      waktuDikirim: mulai.add(const Duration(minutes: 20)),
    ),
  );
}
