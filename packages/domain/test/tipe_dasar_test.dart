import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  group('Level', () {
    test('urutan dan Jenjang BSKAP (CONTEXT.md, PRD §7)', () {
      expect(
        [for (final l in Level.values) (l.kode, l.urutan, l.jenjangBskap.kode)],
        [
          ('LEVEL_1', 1, 'JENJANG_A'),
          ('LEVEL_2', 2, 'JENJANG_B1_B3'),
          ('LEVEL_3', 3, 'JENJANG_C'),
        ],
      );
    });

    test('dibaca kembali dari kode DB', () {
      expect(Level.dariKode('LEVEL_2'), Level.level2);
    });

    test('kode tak dikenal ditolak', () {
      expect(() => Level.dariKode('LEVEL_4'), throwsArgumentError);
    });

    test('kode kosong (belum asesmen awal) dibaca sebagai null', () {
      expect(Level.dariKodeOpsional(null), isNull);
      expect(Level.dariKodeOpsional('LEVEL_3'), Level.level3);
    });

    test('level berikutnya; Level 3 tidak punya', () {
      expect(Level.level1.berikutnya, Level.level2);
      expect(Level.level2.berikutnya, Level.level3);
      expect(Level.level3.berikutnya, isNull);
    });
  });

  group('kode enum sama dengan CHECK di PRD §7', () {
    test('Kompetensi', () {
      expect(Kompetensi.values.map((e) => e.kode), ['LITERASI', 'NUMERASI']);
      expect(Kompetensi.dariKode('NUMERASI'), Kompetensi.numerasi);
    });

    test('StatusBelajar', () {
      expect(StatusBelajar.values.map((e) => e.kode), [
        'BELUM_ASESMEN_AWAL',
        'BERLATIH',
        'SIAP_ASESMEN_ULANG',
        'REMEDIAL_BAB',
        'LULUS_FASE',
      ]);
      expect(StatusBelajar.dariKode('REMEDIAL_BAB'), StatusBelajar.remedialBab);
    });

    test('SumberTuntas', () {
      expect(SumberTuntas.values.map((e) => e.kode), ['LATIHAN', 'ASESMEN']);
      expect(SumberTuntas.dariKode('ASESMEN'), SumberTuntas.asesmen);
    });

    test('StatusKeanggotaan', () {
      expect(StatusKeanggotaan.values.map((e) => e.kode), [
        'AKTIF',
        'LULUS',
        'PINDAH',
      ]);
      expect(StatusKeanggotaan.dariKode('PINDAH'), StatusKeanggotaan.pindah);
    });

    test('StatusPersetujuan', () {
      expect(StatusPersetujuan.values.map((e) => e.kode), [
        'MENUNGGU',
        'DISETUJUI',
        'DICABUT',
      ]);
      expect(StatusPersetujuan.dariKode('DICABUT'), StatusPersetujuan.dicabut);
    });

    test('Peran: lima peran, Wali tersimpan sebagai ORANG_TUA', () {
      expect(Peran.values.map((e) => e.kode), [
        'GURU_KELAS',
        'ORANG_TUA',
        'RELAWAN_TBM',
        'KEPALA_SEKOLAH',
        'PERANGKAT_KELAS',
      ]);
      expect(Peran.dariKode('ORANG_TUA'), Peran.wali);
    });

    test('kode tak dikenal ditolak di semua enum', () {
      expect(() => Kompetensi.dariKode('IPA'), throwsArgumentError);
      expect(() => Peran.dariKode('ADMIN'), throwsArgumentError);
    });
  });
}
