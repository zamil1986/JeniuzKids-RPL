@Tags(['integration'])
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/bantuan_sinkron.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-15 (PRD §11, §5.11, REQ-D06): siswa `AKTIF` → 422; siswa `LULUS` →
/// identitas menjadi pseudonim, PIN dan persetujuan terhapus, riwayat skor
/// tetap terhitung di agregat. Satu Jejak Perubahan `ANONIMISASI` oleh
/// kepala sekolah; sesudahnya status keanggotaannya tidak bisa diubah (422).
/// Juga dasbor sekolah (Layar 5): agregat per rombel tanpa peringkat siswa.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-15 Anonimisasi dan dasbor sekolah', (
    sessionBuilder,
    endpoints,
  ) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder kepsek;
    late TestSessionBuilder guru;
    late Siswa rina;
    const pathForm = 'form-fisik/rina.pdf';

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      kepsek = await bantuan.kepsek();
      guru = await bantuan.guru();
      rina = await siswaSeed(db, 'Rina');
      // Riwayat skor Rina, catatan pedagogis yang menyebut namanya, dan form
      // persetujuan fisik: seed tidak membuat ketiganya.
      final bab = await babSeed(db, 1, level: 'LEVEL_3');
      await RiwayatLatihan.db.insertRow(
        db,
        RiwayatLatihan(
          idPercobaanLokal: const Uuid().v4obj(),
          idSiswa: rina.id!,
          idBab: bab.id!,
          idPerangkat: 'hp-rina',
          skorLatihan: 90,
          isTuntas: true,
          waktuKerjaAsli: DateTime.now().toUtc(),
        ),
      );
      final idGuru = (await JejakPerubahan.db.findFirstRow(
        db,
        where: (j) => j.idSiswa.equals(rina.id!),
      ))!.idPenggunaPelaku;
      await RiwayatAsesmen.db.insertRow(
        db,
        RiwayatAsesmen(
          idSiswa: rina.id!,
          jenisAsesmen: 'ASESMEN_AWAL',
          idLevelRekomendasi: 'LEVEL_2',
          idLevelHasil: 'LEVEL_3',
          idGuruPenguji: idGuru,
          nilaiTotal: 78,
          keputusanAsesmen: 'PENETAPAN_LEVEL_AWAL',
          catatanPedagogisGuru: 'Rina Kartika lancar membaca cerita.',
          waktuMulai: DateTime.now().toUtc(),
        ),
      );
      final persetujuan = await PersetujuanWali.db.findFirstRow(
        db,
        where: (p) => p.idSiswa.equals(rina.id!),
      );
      if (persetujuan == null) {
        await PersetujuanWali.db.insertRow(
          db,
          PersetujuanWali(idSiswa: rina.id!, pathBuktiForm: pathForm),
        );
      } else {
        await PersetujuanWali.db.updateRow(
          db,
          persetujuan.copyWith(pathBuktiForm: pathForm),
        );
      }
      await db.storage.storeFile(
        storageId: storageAudio,
        path: pathForm,
        byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
      );
    });

    test('siswa AKTIF → 422, tidak ada yang berubah', () async {
      final budi = await siswaSeed(db, 'Budi');
      await expectLater(
        endpoints.rombelPdp.anonimkanSiswa(kepsek, budi.id!, budi.namaLengkap),
        melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
      );
      expect(
        (await Siswa.db.findById(db, budi.id!))!.namaLengkap,
        budi.namaLengkap,
      );
    });

    test('konfirmasi nama tidak cocok → 422, tidak ada yang berubah', () async {
      await expectLater(
        endpoints.rombelPdp.anonimkanSiswa(kepsek, rina.id!, 'Rina'),
        melemparGalat('ERR_KONFIRMASI_NAMA_TIDAK_COCOK', 422),
      );
      final sesudah = (await Siswa.db.findById(db, rina.id!))!;
      expect(sesudah.namaLengkap, 'Rina Kartika');
      expect(sesudah.dianonimkanPada, isNull);
    });

    test('Guru Kelas memanggil anonimkanSiswa → 403', () async {
      await expectLater(
        endpoints.rombelPdp.anonimkanSiswa(guru, rina.id!, 'Rina Kartika'),
        melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
      );
    });

    test('siswa LULUS → pseudonim; PIN, wali, persetujuan, form fisik, dan '
        'catatan pedagogis terhapus; riwayat skor tetap di agregat', () async {
      final sebelum = await endpoints.pelaporan.dasborSekolah(kepsek);

      final pseudonim = await endpoints.rombelPdp.anonimkanSiswa(
        kepsek,
        rina.id!,
        '  rina kartika ',
      );

      expect(pseudonim, matches(RegExp(r'^Siswa-[0-9A-F]{4}$')));
      final s = (await Siswa.db.findById(db, rina.id!))!;
      expect(s.namaLengkap, pseudonim);
      expect(s.namaPanggilan, pseudonim);
      expect(s.nisnLokal, isNot(rina.nisnLokal));
      expect(s.nisnLokal, startsWith('ANON-'));
      expect(s.tanggalLahir, isNull);
      expect(s.pinHash, isNull);
      expect(s.pinSalt, isNull);
      expect(s.idWali, isNull);
      expect(s.dianonimkanPada, isNotNull);
      expect(s.statusKeanggotaan, 'LULUS');
      expect(
        await PersetujuanWali.db.count(
          db,
          where: (p) => p.idSiswa.equals(rina.id!),
        ),
        0,
      );
      expect(
        await db.storage.fileExists(storageId: storageAudio, path: pathForm),
        isFalse,
      );
      final asesmen = await RiwayatAsesmen.db.find(
        db,
        where: (r) => r.idSiswa.equals(rina.id!),
      );
      expect(asesmen.single.nilaiTotal, 78);
      expect(asesmen.single.catatanPedagogisGuru, isNot(contains('Rina')));

      expect(
        await RiwayatLatihan.db.count(
          db,
          where: (r) => r.idSiswa.equals(rina.id!),
        ),
        1,
      );
      final sesudah = await endpoints.pelaporan.dasborSekolah(kepsek);
      expect(
        sesudah.metrik.jumlahPercobaanDiterima,
        sebelum.metrik.jumlahPercobaanDiterima,
      );
      final panel = sesudah.siswaKeluar.singleWhere(
        (k) => k.idSiswa == rina.id,
      );
      expect(panel.namaLengkap, pseudonim);
      expect(panel.sudahDianonimkan, isTrue);
      expect(panel.jejakTerakhir!.jenisPerubahan, 'ANONIMISASI');
    });

    test('satu jejak ANONIMISASI oleh kepala sekolah; sesudahnya status '
        'keanggotaan dan anonimisasi ulang → 422', () async {
      final mulai = DateTime.now().toUtc();
      await endpoints.rombelPdp.anonimkanSiswa(
        kepsek,
        rina.id!,
        'Rina Kartika',
      );

      final jejak = await JejakPerubahan.db.find(
        db,
        where: (j) =>
            j.idSiswa.equals(rina.id!) & j.jenisPerubahan.equals('ANONIMISASI'),
      );
      final idKepsek = (await Pengguna.db.findFirstRow(
        db,
        where: (p) => p.noHpAtauUsername.equals('kepsek_jlarem1'),
      ))!.id;
      expect(jejak, hasLength(1));
      expect(jejak.single.idPenggunaPelaku, idKepsek);
      expect(
        jejak.single.waktu.isBefore(mulai.subtract(const Duration(seconds: 5))),
        isFalse,
      );

      await expectLater(
        endpoints.rombelPdp.ubahStatusKeanggotaan(guru, rina.id!, 'AKTIF'),
        melemparGalat('ERR_SISWA_DIANONIMKAN', 422),
      );
      final pseudonim = (await Siswa.db.findById(db, rina.id!))!.namaLengkap;
      await expectLater(
        endpoints.rombelPdp.anonimkanSiswa(kepsek, rina.id!, pseudonim),
        melemparGalat('ERR_SISWA_DIANONIMKAN', 422),
      );
    });

    test('dasbor sekolah: Guru Kelas → 403', () async {
      await expectLater(
        endpoints.pelaporan.dasborSekolah(guru),
        melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
      );
    });

    test('dasbor sekolah: kuota, persetujuan, sebaran level, MD-02, MD-04, '
        'dan panel siswa Lulus/Pindah', () async {
      final dasbor = await endpoints.pelaporan.dasborSekolah(kepsek);

      final iA = dasbor.rombel.singleWhere((r) => r.namaRombel == 'Kelas I-A');
      final iiiA = dasbor.rombel.singleWhere(
        (r) => r.namaRombel == 'Kelas III-A',
      );
      expect(iA.jumlahSiswaAktif, 27);
      expect(iiiA.jumlahSiswaAktif, 26);
      expect(iA.kuotaMaksimal, 28);
      expect(iA.kuotaDipatuhi, isTrue);
      expect(iA.namaGuru, 'Ibu Siti Aminah, S.Pd.');
      for (final r in [iA, iiiA]) {
        expect(
          r.belumAsesmenAwal + r.jumlahLevel1 + r.jumlahLevel2 + r.jumlahLevel3,
          r.jumlahSiswaAktif,
        );
      }
      // Andi dan beberapa siswa I-A belum asesmen awal (seed); III-A sudah
      // semua.
      expect(
        iA.belumAsesmenAwal,
        await Siswa.db.count(
          db,
          where: (s) =>
              s.idRombel.equals(iA.idRombel) &
              s.statusBelajar.equals('BELUM_ASESMEN_AWAL'),
        ),
      );
      expect(iA.belumAsesmenAwal, greaterThan(0));
      expect(iiiA.belumAsesmenAwal, 0);
      // Siti disetujui (seed), jadi III-A punya persetujuan.
      expect(iiiA.jumlahDisetujui, greaterThan(0));
      expect(
        iiiA.persentasePersetujuan,
        closeTo(iiiA.jumlahDisetujui * 100 / 26, 0.01),
      );

      expect(
        dasbor.metrik.jumlahPercobaanDiterima,
        await RiwayatLatihan.db.count(db),
      );
      expect(dasbor.metrik.jumlahPerangkat, greaterThan(0));
      expect(dasbor.metrik.sinkronTerakhir, isNotNull);
      expect(
        dasbor.metrik.jumlahSiapAsesmenUlang,
        await Siswa.db.count(
          db,
          where: (s) =>
              s.statusBelajar.equals('SIAP_ASESMEN_ULANG') &
              s.statusKeanggotaan.equals('AKTIF'),
        ),
      );

      final panel = dasbor.siswaKeluar.singleWhere((k) => k.idSiswa == rina.id);
      expect(panel.namaLengkap, 'Rina Kartika');
      expect(panel.namaRombel, 'Kelas III-A');
      expect(panel.statusKeanggotaan, 'LULUS');
      expect(panel.sudahDianonimkan, isFalse);
      expect(panel.jejakTerakhir!.jenisPerubahan, 'LULUS');
      expect(panel.jejakTerakhir!.namaPelaku, 'Ibu Siti Aminah, S.Pd.');
      expect(dasbor.siswaKeluar, hasLength(1));
    });

    test('dasbor tidak memuat peringkat maupun skor per siswa', () async {
      final dasbor = await endpoints.pelaporan.dasborSekolah(kepsek);
      final json = jsonEncode(dasbor.toJson());
      final budi = await siswaSeed(db, 'Budi');

      expect(json, isNot(contains(budi.namaLengkap)));
      expect(json.toLowerCase(), isNot(contains('peringkat')));
      expect(json.toLowerCase(), isNot(contains('skor')));
      expect(json.toLowerCase(), isNot(contains('rank')));
    });
  });
}
