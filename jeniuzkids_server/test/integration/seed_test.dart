@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Seed SD Negeri Jlarem 1 (PRD §10; tiket 24).
void main() {
  setUpAll(pasangLayananAuthUji);
  final sekarang = DateTime.utc(2026, 12, 9, 8);

  withServerpod('pulihkanSeedJlarem', (sessionBuilder, endpoints) {
    late Session session;

    setUp(() async {
      session = sessionBuilder.build();
      await pulihkanSeedJlarem(session, sekarang: sekarang);
    });

    Future<Siswa> siswa(String namaPanggilan) async =>
        (await Siswa.db.findFirstRow(
          session,
          where: (t) => t.namaPanggilan.equals(namaPanggilan),
        ))!;

    Future<PersetujuanWali> persetujuan(Siswa s) async =>
        (await PersetujuanWali.db.findFirstRow(
          session,
          where: (t) => t.idSiswa.equals(s.id!),
        ))!;

    test('kelima akun demo bisa login', () async {
      const akun = {
        'guru_jlarem1': ('Guru123!', 'GURU_KELAS'),
        'wali_slamet': ('Wali123!', 'ORANG_TUA'),
        'relawan_tbm': ('Tbm1234!', 'RELAWAN_TBM'),
        'kepsek_jlarem1': ('Kepsek123!', 'KEPALA_SEKOLAH'),
        'perangkat_3a': ('Kelas3A!', 'PERANGKAT_KELAS'),
      };
      for (final MapEntry(key: username, value: (sandi, peran))
          in akun.entries) {
        final hasil = await endpoints.akun.login(
          sessionBuilder,
          username,
          sandi,
        );
        expect(hasil.peran, peran, reason: username);
      }
    });

    test('Perangkat Kelas terikat ke Kelas III-A', () async {
      final hasil = await endpoints.akun.login(
        sessionBuilder,
        'perangkat_3a',
        'Kelas3A!',
      );
      final rombel = await Rombel.db.findById(
        session,
        hasil.idRombelPerangkat!,
      );
      expect(rombel!.namaRombel, 'Kelas III-A');
    });

    test('rombel: I-A 27 aktif; III-A 26 aktif + 1 LULUS berjejak', () async {
      Future<Map<String, int>> keanggotaan(String namaRombel) async {
        final rombel = (await Rombel.db.findFirstRow(
          session,
          where: (t) => t.namaRombel.equals(namaRombel),
        ))!;
        final semua = await Siswa.db.find(
          session,
          where: (t) => t.idRombel.equals(rombel.id!),
        );
        final hasil = <String, int>{};
        for (final s in semua) {
          hasil.update(s.statusKeanggotaan, (n) => n + 1, ifAbsent: () => 1);
        }
        return hasil;
      }

      expect(await keanggotaan('Kelas I-A'), {'AKTIF': 27});
      expect(await keanggotaan('Kelas III-A'), {'AKTIF': 26, 'LULUS': 1});

      final lulus = (await Siswa.db.findFirstRow(
        session,
        where: (t) => t.statusKeanggotaan.equals('LULUS'),
      ))!;
      final jejak = await JejakPerubahan.db.find(
        session,
        where: (t) => t.idSiswa.equals(lulus.id!),
      );
      expect(jejak, hasLength(1));
      expect(jejak.single.jenisPerubahan, 'LULUS');
      final pelaku = await endpoints.akun.login(
        sessionBuilder,
        'guru_jlarem1',
        'Guru123!',
      );
      expect(pelaku.token.authUserId, jejak.single.idPenggunaPelaku);
    });

    test('Andi belum asesmen awal, persetujuan menunggu', () async {
      final andi = await siswa('Andi');
      expect(andi.statusBelajar, 'BELUM_ASESMEN_AWAL');
      expect(andi.idLevelAktif, isNull);
      expect((await persetujuan(andi)).statusPersetujuan, 'MENUNGGU');
      expect(
        verifikasiPin(
          pin: '1111',
          saltHex: andi.pinSalt!,
          hashHex: andi.pinHash!,
        ),
        isTrue,
      );
    });

    test('Budi: Level 1, 8/10 tuntas, progres 80,00, BERLATIH', () async {
      final budi = await siswa('Budi');
      expect(budi.idLevelAktif, 'LEVEL_1');
      expect(budi.statusBelajar, 'BERLATIH');
      expect(budi.persentaseProgres, 80.0);
      final statusBab = await StatusBabSiswa.db.find(
        session,
        where: (t) => t.idSiswa.equals(budi.id!),
      );
      expect(statusBab.where((b) => b.isTuntas), hasLength(8));
      expect(
        await RiwayatLatihan.db.count(
          session,
          where: (t) => t.idSiswa.equals(budi.id!),
        ),
        greaterThanOrEqualTo(8),
      );
      final p = await persetujuan(budi);
      expect(p.statusPersetujuan, 'DISETUJUI');
      expect(p.izinBerbagiTbm, isTrue);
      expect(
        verifikasiPin(
          pin: '1234',
          saltHex: budi.pinSalt!,
          hashHex: budi.pinHash!,
        ),
        isTrue,
      );
    });

    test('Budi belum punya latihan Bab 9 (tertunda di HP demo)', () async {
      final budi = await siswa('Budi');
      final bab9 = (await MateriBab.db.findFirstRow(
        session,
        where: (t) => t.idLevel.equals('LEVEL_1') & t.nomorUrutBab.equals(9),
      ))!;
      expect(
        await RiwayatLatihan.db.count(
          session,
          where: (t) => t.idSiswa.equals(budi.id!) & t.idBab.equals(bab9.id!),
        ),
        0,
      );
    });

    test('Citra: REMEDIAL_BAB Bab 4 dan 10, pendampingan aktif', () async {
      final citra = await siswa('Citra');
      expect(citra.idLevelAktif, 'LEVEL_1');
      expect(citra.statusBelajar, 'REMEDIAL_BAB');
      expect(citra.persentaseProgres, 80.0);
      expect(citra.jumlahGagalAsesmenBeruntun, 3);
      expect(citra.perluPendampinganKhusus, isTrue);

      final bab = {
        for (final b in await MateriBab.db.find(
          session,
          where: (t) => t.idLevel.equals('LEVEL_1'),
        ))
          b.id: b.nomorUrutBab,
      };
      final statusBab = await StatusBabSiswa.db.find(
        session,
        where: (t) => t.idSiswa.equals(citra.id!),
      );
      expect(
        [
          for (final s in statusBab)
            if (s.wajibUlangRemedial) bab[s.idBab],
        ]..sort(),
        [4, 10],
      );
      expect(statusBab.where((s) => s.isTuntas), hasLength(8));

      final p = await persetujuan(citra);
      expect(p.statusPersetujuan, 'DISETUJUI');
      expect(p.izinBerbagiTbm, isTrue);
    });

    test('Siti: Level 2 di Kelas III-A, bukan Siswa Binaan', () async {
      final siti = await siswa('Siti');
      expect(siti.idLevelAktif, 'LEVEL_2');
      expect(siti.statusBelajar, 'BERLATIH');
      final rombel = await Rombel.db.findById(session, siti.idRombel);
      expect(rombel!.namaRombel, 'Kelas III-A');
      final p = await persetujuan(siti);
      expect(p.statusPersetujuan, 'DISETUJUI');
      expect(p.izinBerbagiTbm, isFalse);
    });

    test('Siti punya materi Level 2: 10 bab, 10 + 3 soal per bab', () async {
      final siti = await siswa('Siti');
      final bab = await MateriBab.db.find(
        session,
        where: (t) => t.idLevel.equals(siti.idLevelAktif!),
        orderBy: (t) => t.nomorUrutBab,
      );
      expect([for (final b in bab) b.nomorUrutBab], [
        for (var n = 1; n <= 10; n++) n,
      ]);
      for (final b in bab) {
        final soal = await Soal.db.find(
          session,
          where: (t) => t.idBab.equals(b.id!),
        );
        expect(
          soal.where((s) => s.peruntukanSoal == 'LATIHAN_BAB'),
          hasLength(10),
        );
        expect(
          soal.where((s) => s.peruntukanSoal == 'ASESMEN_ULANG'),
          hasLength(3),
        );
      }
    });

    test('Budi dan Siti anak Pak Slamet', () async {
      final wali = await endpoints.akun.login(
        sessionBuilder,
        'wali_slamet',
        'Wali123!',
      );
      expect((await siswa('Budi')).idWali, wali.token.authUserId);
      expect((await siswa('Siti')).idWali, wali.token.authUserId);
    });

    test('konten Level 1–3 termuat beserta soal diagnostik', () async {
      for (final level in ['LEVEL_1', 'LEVEL_2', 'LEVEL_3']) {
        expect(
          await MateriBab.db.count(
            session,
            where: (t) => t.idLevel.equals(level),
          ),
          10,
          reason: level,
        );
      }
      expect(
        await Soal.db.count(
          session,
          where: (t) => t.peruntukanSoal.equals('LATIHAN_BAB'),
        ),
        300,
      );
      expect(
        await Soal.db.count(
          session,
          where: (t) => t.peruntukanSoal.equals('ASESMEN_ULANG'),
        ),
        90,
      );
      expect(
        await Soal.db.count(
          session,
          where: (t) => t.peruntukanSoal.equals('ASESMEN_AWAL'),
        ),
        15,
      );
    });

    test(
      'soal Level 1 dan diagnostik punya audio di storage private',
      () async {
        final babLevel1 = await MateriBab.db.find(
          session,
          where: (t) => t.idLevel.equals('LEVEL_1'),
        );
        final soal = await Soal.db.find(
          session,
          where: (t) =>
              t.idBab.inSet({for (final b in babLevel1) b.id!}) |
              t.peruntukanSoal.equals('ASESMEN_AWAL'),
        );
        expect(soal, hasLength(145));
        for (final s in soal) {
          final url = s.urlAudioPrompt;
          expect(url, matches(RegExp(r'^konten/audio/tts/[0-9a-f]{16}\.mp3$')));
          final isi = await session.storage.retrieveFile(
            storageId: storageAudio,
            path: url!,
          );
          expect(isi.lengthInBytes, inInclusiveRange(1, 50 * 1024));
        }
      },
    );

    test('dijalankan dua kali berturut-turut, hasilnya sama', () async {
      final pertama = await ringkasanSeed(session);
      await pulihkanSeedJlarem(session, sekarang: sekarang);
      final kedua = await ringkasanSeed(session);

      expect(kedua, pertama);
      expect(await Pengguna.db.count(session), 5);
    });
  });
}

/// Isi seed tanpa id acak dan hash bergaram, untuk membandingkan dua kali
/// seed.
Future<List<String>> ringkasanSeed(Session session) async {
  final pengguna = await Pengguna.db.find(session);
  final rombel = await Rombel.db.find(session);
  final siswa = await Siswa.db.find(session);
  final bab = await MateriBab.db.find(session);
  final namaBab = {for (final b in bab) b.id: '${b.idLevel}#${b.nomorUrutBab}'};
  final namaSiswa = {for (final s in siswa) s.id: s.nisnLokal};
  final statusBab = await StatusBabSiswa.db.find(session);
  final riwayat = await RiwayatLatihan.db.find(session);
  final persetujuan = await PersetujuanWali.db.find(session);
  final jejak = await JejakPerubahan.db.find(session);
  return [
    for (final p in pengguna) 'pengguna ${p.noHpAtauUsername} ${p.peran}',
    for (final r in rombel) 'rombel ${r.namaRombel} ${r.tahunAjaran}',
    for (final s in siswa)
      'siswa ${s.nisnLokal} ${s.namaPanggilan} ${s.statusKeanggotaan} '
          '${s.idLevelAktif} ${s.statusBelajar} ${s.persentaseProgres} '
          '${s.jumlahGagalAsesmenBeruntun} ${s.perluPendampinganKhusus}',
    for (final b in bab)
      'bab ${namaBab[b.id]} ${b.judulBab} ${b.ukuranPaketKb}',
    'soal ${await Soal.db.count(session)}',
    for (final s in statusBab)
      'status ${namaSiswa[s.idSiswa]} ${namaBab[s.idBab]} ${s.skorBab} '
          '${s.skorAsesmenTerakhir} ${s.isTuntas} ${s.sumberTuntas} '
          '${s.waktuRemedialDitetapkan}',
    for (final r in riwayat)
      'riwayat ${namaSiswa[r.idSiswa]} ${namaBab[r.idBab]} ${r.skorLatihan} '
          '${r.waktuKerjaAsli}',
    for (final p in persetujuan)
      'persetujuan ${namaSiswa[p.idSiswa]} ${p.statusPersetujuan} '
          '${p.izinBerbagiTbm}',
    for (final j in jejak) 'jejak ${namaSiswa[j.idSiswa]} ${j.jenisPerubahan}',
  ]..sort();
}
