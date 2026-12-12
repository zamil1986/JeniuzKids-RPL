@Tags(['integration'])
library;

import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_asesmen.dart';
import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'bantuan_sinkron.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Soal diagnostik dan pengesahan asesmen awal (PRD §5.2, §8; tiket 31).
/// Kasus AT-2 ada di `test/acceptance/at02_pengesahan_asesmen_awal_test.dart`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Asesmen awal', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa andi;
    late TestSessionBuilder guru;

    Future<HasilAsesmenAwal> sahkan({
      TestSessionBuilder? sebagai,
      UuidValue? idSiswa,
      Map<String, double>? observasi,
      List<JawabanSesi> jawaban = const [],
      String level = 'LEVEL_1',
      DateTime? waktuMulai,
    }) => endpoints.asesmen.sahkanAsesmenAwal(
      sebagai ?? guru,
      idSiswa: idSiswa ?? andi.id!,
      skorObservasiLisan: observasi ?? observasiUji(40, 30, 20),
      jawabanDiagnostik: jawaban,
      idLevelDipilih: level,
      waktuMulai: waktuMulai ?? DateTime.now().toUtc(),
    );

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      andi = await siswaSeed(db, 'Andi');
      guru = await bantuan.guru();
    });

    test('guru mengambil 15 soal diagnostik beserta rekaman suaranya', () async {
      final soal = await endpoints.asesmen.soalDiagnostik(guru);

      expect(soal, hasLength(15));
      expect(soal.every((s) => s.adaAudio), isTrue);
      final audio = await endpoints.asesmen.audioDiagnostik(
        guru,
        soal.first.id,
      );
      expect(
        formatBerkasSoal(Uint8List.sublistView(audio)),
        FormatBerkasSoal.mp3,
      );
    });

    test('audioDiagnostik hanya untuk soal diagnostik', () async {
      final soalBab = await Soal.db.findFirstRow(
        db,
        where: (s) => s.peruntukanSoal.equals('ASESMEN_ULANG'),
      );
      for (final id in [soalBab!.id!, const Uuid().v4obj()]) {
        await expectLater(
          () => endpoints.asesmen.audioDiagnostik(guru, id),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      }
    });

    test('pengesahan mencatat riwayat dan menyiapkan status semua bab level '
        'itu', () async {
      final mulai = DateTime.now().toUtc().subtract(const Duration(minutes: 2));
      final soal = await endpoints.asesmen.soalDiagnostik(guru);

      // Rata-rata observasi 30; 3 dari 15 benar = 20; 12 + 12 = 24.
      final hasil = await sahkan(
        jawaban: jawabanUji(soal, benar: 3),
        waktuMulai: mulai,
      );

      expect(hasil.skorAwal, 24);
      final riwayat = (await RiwayatAsesmen.db.find(db)).single;
      expect(riwayat.idSiswa, andi.id);
      expect(riwayat.jenisAsesmen, 'ASESMEN_AWAL');
      expect(riwayat.keputusanAsesmen, 'PENETAPAN_LEVEL_AWAL');
      expect(riwayat.skorObservasiLisan, observasiUji(40, 30, 20));
      expect(riwayat.skorDiagnostik, 20);
      expect(riwayat.nilaiTotal, 24);
      expect(riwayat.idLevelRekomendasi, 'LEVEL_1');
      expect(riwayat.idLevelHasil, 'LEVEL_1');
      expect(riwayat.catatanPedagogisGuru, isNull);
      expect(
        riwayat.waktuPengesahan.difference(riwayat.waktuMulai).inMinutes,
        2,
      );
      final penguji = await Pengguna.db.findById(db, riwayat.idGuruPenguji);
      expect(penguji!.noHpAtauUsername, 'guru_jlarem1');

      final status = await StatusBabSiswa.db.find(
        db,
        where: (s) => s.idSiswa.equals(andi.id!),
      );
      final bab = [for (var i = 1; i <= 10; i++) await babSeed(db, i)];
      expect({for (final s in status) s.idBab}, {for (final b in bab) b.id});
      expect(status, hasLength(10));
      expect(status.any((s) => s.isTuntas || s.wajibUlangRemedial), isFalse);
      final siswa = await siswaSeed(db, 'Andi');
      expect(siswa.persentaseProgres, 0);
      expect(siswa.pinHash, andi.pinHash);
    });

    test('jam gawai guru yang terlalu cepat tidak membuat lama asesmen '
        'negatif', () async {
      await sahkan(
        waktuMulai: DateTime.now().toUtc().add(const Duration(hours: 1)),
      );

      final riwayat = (await RiwayatAsesmen.db.find(db)).single;
      expect(riwayat.waktuMulai, riwayat.waktuPengesahan);
    });

    test('siswa yang sudah disahkan tidak bisa diasesmen awal lagi', () async {
      await sahkan();

      await expectLater(
        sahkan,
        melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
      );
      expect(await RiwayatAsesmen.db.count(db), 1);
    });

    test('siswa yang tidak AKTIF → 422', () async {
      await Siswa.db.updateRow(db, andi.copyWith(statusKeanggotaan: 'PINDAH'));

      await expectLater(
        sahkan,
        melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
      );
    });

    test('observasi, jawaban, atau level yang tidak sah → 422', () async {
      final soal = await endpoints.asesmen.soalDiagnostik(guru);
      final satu = JawabanSesi(idSoal: soal.first.id, jawaban: 'A');

      await expectLater(
        () => sahkan(observasi: {'kelancaran_dekode_kata': 70}),
        melemparGalat('ERR_OBSERVASI_WAJIB', 422),
      );
      await expectLater(
        () => sahkan(observasi: observasiUji(101, 0, 0)),
        melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
      );
      for (final jawaban in [
        [satu, satu],
        [satu.copyWith(jawaban: 'D')],
        [satu.copyWith(idSoal: const Uuid().v4obj())],
      ]) {
        await expectLater(
          () => sahkan(jawaban: jawaban),
          melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
        );
      }
      await expectLater(
        () => sahkan(level: 'LEVEL_4'),
        melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
      );
      expect((await siswaSeed(db, 'Andi')).idLevelAktif, isNull);
    });

    test('wali, relawan, kepala sekolah, dan Perangkat Kelas → 403', () async {
      final soal = await endpoints.asesmen.soalDiagnostik(guru);
      for (final akun in [
        await bantuan.wali(),
        await bantuan.relawan(),
        await bantuan.kepsek(),
        await bantuan.perangkat3A(),
      ]) {
        for (final panggil in <Future<Object?> Function()>[
          () => endpoints.asesmen.soalDiagnostik(akun),
          () => endpoints.asesmen.audioDiagnostik(akun, soal.first.id),
          () => sahkan(sebagai: akun),
        ]) {
          await expectLater(
            panggil,
            melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
          );
        }
      }
    });

    test('guru yang bukan pengampu rombel siswa, atau siswa yang tidak ada '
        '→ 403', () async {
      await buatAkun(
        db,
        namaLengkap: 'Guru Lain',
        username: 'guru.lain',
        kataSandi: 'rahasia123',
        peran: Peran.guruKelas,
      );
      final lain = await bantuan.sebagai('guru.lain', 'rahasia123');

      await expectLater(
        () => sahkan(sebagai: lain),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
      await expectLater(
        () => sahkan(idSiswa: const Uuid().v4obj()),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
    });
  });
}
