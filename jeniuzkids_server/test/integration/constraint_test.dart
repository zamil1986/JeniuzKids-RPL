@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Test DB langsung untuk CHECK, constraint lintas kolom, dan partial unique
/// index yang ditulis tangan di `migrations/sql_tangan.sql` (PRD §7). Setiap
/// kasus memakai baris sah sebagai dasar, mengubah satu hal, lalu memeriksa
/// bahwa PostgreSQL menolaknya dengan constraint yang tepat.
void main() {
  withServerpod('SQL tangan PRD §7', (sessionBuilder, endpoints) {
    late Session session;
    late _Dasar d;

    setUp(() async {
      session = sessionBuilder.build();
      d = await _Dasar.buat(session);
    });

    group('level_pembelajaran', () {
      test('berisi tepat tiga level tetap', () async {
        final semua = await LevelPembelajaran.db.find(
          session,
          orderBy: (t) => t.urutanLevel,
        );

        expect(
          semua.map((l) => (l.idLevel, l.kodeJenjangBskap, l.urutanLevel)),
          [
            ('LEVEL_1', 'JENJANG_A', 1),
            ('LEVEL_2', 'JENJANG_B1_B3', 2),
            ('LEVEL_3', 'JENJANG_C', 3),
          ],
        );
        expect(semua.map((l) => l.syaratProgresLatihan).toSet(), {85.0});
        expect(semua.map((l) => l.syaratNilaiAsesmen).toSet(), {80.0});
      });

      test('level keempat ditolak', () async {
        await _ditolak(
          LevelPembelajaran.db.insertRow(
            session,
            LevelPembelajaran(
              idLevel: 'LEVEL_4',
              kodeJenjangBskap: 'JENJANG_C',
              namaLevelLapangan: 'Level 4',
              urutanLevel: 4,
            ),
          ),
          'chk_level_id_level',
        );
      });
    });

    group('pengguna', () {
      test('chk_pengguna_peran: peran di luar lima peran', () async {
        await _ditolak(
          Pengguna.db.insertRow(session, d.pengguna(peran: 'ADMIN')),
          'chk_pengguna_peran',
        );
      });

      test('chk_perangkat_rombel: perangkat kelas tanpa rombel', () async {
        await _ditolak(
          Pengguna.db.insertRow(session, d.pengguna(peran: 'PERANGKAT_KELAS')),
          'chk_perangkat_rombel',
        );
      });

      test('chk_perangkat_rombel: guru yang terikat rombel', () async {
        await _ditolak(
          Pengguna.db.insertRow(
            session,
            d.pengguna(peran: 'GURU_KELAS', idRombelPerangkat: d.rombel.id),
          ),
          'chk_perangkat_rombel',
        );
      });

      test('perangkat kelas dengan rombel diterima', () async {
        await Pengguna.db.insertRow(
          session,
          d.pengguna(peran: 'PERANGKAT_KELAS', idRombelPerangkat: d.rombel.id),
        );
      });
    });

    group('rombel', () {
      for (final (constraint, ubah) in <(String, Rombel Function(Rombel))>[
        ('chk_rombel_tingkat_kelas', (r) => r.copyWith(tingkatKelas: 7)),
        ('chk_rombel_kuota_maksimal', (r) => r.copyWith(kuotaMaksimal: 29)),
      ]) {
        test(constraint, () async {
          await _ditolak(
            Rombel.db.insertRow(session, ubah(d.rombelBaru())),
            constraint,
          );
        });
      }
    });

    group('siswa', () {
      for (final (constraint, ubah) in <(String, Siswa Function(Siswa))>[
        (
          'chk_siswa_status_belajar',
          (s) => s.copyWith(statusBelajar: 'LIBUR', idLevelAktif: 'LEVEL_1'),
        ),
        (
          'chk_siswa_id_level_aktif',
          (s) => s.copyWith(
            statusBelajar: 'BERLATIH',
            idLevelAktif: 'LEVEL_9',
          ),
        ),
        (
          'chk_siswa_persentase_progres',
          (s) => s.copyWith(persentaseProgres: 100.01),
        ),
        (
          'chk_siswa_gagal_beruntun',
          (s) => s.copyWith(jumlahGagalAsesmenBeruntun: -1),
        ),
        (
          'chk_siswa_status_keanggotaan',
          (s) => s.copyWith(statusKeanggotaan: 'KELUAR'),
        ),
        (
          'chk_asesmen_awal_level',
          (s) => s.copyWith(idLevelAktif: 'LEVEL_1'),
        ),
        (
          'chk_asesmen_awal_level',
          (s) => s.copyWith(statusBelajar: 'BERLATIH'),
        ),
        (
          'chk_anonim',
          (s) => s.copyWith(dianonimkanPada: DateTime.utc(2026, 12, 1)),
        ),
      ]) {
        test(constraint, () async {
          await _ditolak(
            Siswa.db.insertRow(session, ubah(d.siswaBaru())),
            constraint,
          );
        });
      }

      test('siswa lulus yang dianonimkan diterima', () async {
        await Siswa.db.insertRow(
          session,
          d.siswaBaru().copyWith(
            statusKeanggotaan: 'LULUS',
            dianonimkanPada: DateTime.utc(2026, 12, 1),
          ),
        );
      });
    });

    group('persetujuan_wali', () {
      for (final (constraint, ubah)
          in <(String, PersetujuanWali Function(PersetujuanWali))>[
            (
              'chk_persetujuan_status',
              (p) => p.copyWith(statusPersetujuan: 'DITOLAK'),
            ),
            (
              'chk_persetujuan_metode',
              (p) => p.copyWith(metodePersetujuan: 'LISAN'),
            ),
          ]) {
        test(constraint, () async {
          await _ditolak(
            PersetujuanWali.db.insertRow(
              session,
              ubah(PersetujuanWali(idSiswa: d.siswa.id!)),
            ),
            constraint,
          );
        });
      }
    });

    group('materi_bab', () {
      for (final (constraint, ubah)
          in <(String, MateriBab Function(MateriBab))>[
            ('chk_bab_id_level', (b) => b.copyWith(idLevel: 'LEVEL_0')),
            (
              'chk_bab_kategori_kompetensi',
              (b) => b.copyWith(kategoriKompetensi: 'SAINS'),
            ),
            ('chk_bab_nomor_urut', (b) => b.copyWith(nomorUrutBab: 0)),
            ('chk_bab_ambang_lulus', (b) => b.copyWith(ambangLulusBab: -1)),
            ('chk_bab_ukuran_paket', (b) => b.copyWith(ukuranPaketKb: 1537)),
            ('chk_bab_ukuran_paket', (b) => b.copyWith(ukuranPaketKb: 0)),
          ]) {
        test(constraint, () async {
          await _ditolak(
            MateriBab.db.insertRow(session, ubah(d.babBaru())),
            constraint,
          );
        });
      }
    });

    group('soal', () {
      for (final (constraint, ubah) in <(String, Soal Function(Soal))>[
        (
          'chk_soal_peruntukan',
          (s) => s.copyWith(peruntukanSoal: 'UJIAN'),
        ),
        (
          'chk_soal_jenis_kompetensi',
          (s) => s.copyWith(jenisKompetensiSoal: 'MENULIS'),
        ),
        ('chk_soal_kunci_jawaban', (s) => s.copyWith(kunciJawaban: 'D')),
        (
          'chk_bab_peruntukan',
          (s) => s.copyWith(peruntukanSoal: 'ASESMEN_AWAL'),
        ),
      ]) {
        test(constraint, () async {
          await _ditolak(
            Soal.db.insertRow(session, ubah(d.soalLatihan())),
            constraint,
          );
        });
      }

      test('chk_bab_peruntukan: soal latihan tanpa bab', () async {
        await _ditolak(
          Soal.db.insertRow(
            session,
            d.soalLatihan().copyWith(idBab: null),
          ),
          'chk_bab_peruntukan',
        );
      });
    });

    group('riwayat_latihan', () {
      test('chk_riwayat_latihan_skor', () async {
        await _ditolak(
          RiwayatLatihan.db.insertRow(
            session,
            RiwayatLatihan(
              idPercobaanLokal: const Uuid().v4obj(),
              idSiswa: d.siswa.id!,
              idBab: d.bab.id!,
              idPerangkat: 'android-test',
              skorLatihan: 101,
              isTuntas: true,
              waktuKerjaAsli: DateTime.utc(2026, 12, 1),
            ),
          ),
          'chk_riwayat_latihan_skor',
        );
      });
    });

    group('status_bab_siswa', () {
      final waktu = DateTime.utc(2026, 12, 1);
      for (final (constraint, ubah)
          in <(String, StatusBabSiswa Function(StatusBabSiswa))>[
            ('chk_status_bab_skor', (s) => s.copyWith(skorBab: 100.5)),
            (
              'chk_status_bab_sumber_tuntas',
              (s) => s.copyWith(sumberTuntas: 'GURU'),
            ),
            (
              'chk_remedial',
              (s) => s.copyWith(
                isTuntas: true,
                wajibUlangRemedial: true,
                waktuRemedialDitetapkan: waktu,
              ),
            ),
            (
              'chk_remedial_waktu',
              (s) => s.copyWith(wajibUlangRemedial: true),
            ),
            (
              'chk_remedial_waktu',
              (s) => s.copyWith(waktuRemedialDitetapkan: waktu),
            ),
          ]) {
        test(constraint, () async {
          await _ditolak(
            StatusBabSiswa.db.insertRow(
              session,
              ubah(StatusBabSiswa(idSiswa: d.siswa.id!, idBab: d.bab.id!)),
            ),
            constraint,
          );
        });
      }
    });

    group('sesi_asesmen_ulang', () {
      for (final (constraint, ubah)
          in <(String, SesiAsesmenUlang Function(SesiAsesmenUlang))>[
            (
              'chk_sesi_id_level_diuji',
              (s) => s.copyWith(idLevelDiuji: 'LEVEL_X'),
            ),
            ('chk_sesi_token', (s) => s.copyWith(token: '12a4')),
            ('chk_sesi_token', (s) => s.copyWith(token: '12345')),
            ('chk_sesi_status', (s) => s.copyWith(statusSesi: 'BATAL')),
          ]) {
        test(constraint, () async {
          await _ditolak(
            SesiAsesmenUlang.db.insertRow(
              session,
              ubah(d.sesi(d.rombel, '1234')),
            ),
            constraint,
          );
        });
      }

      test('uq_token_aktif: token aktif sama di rombel yang sama', () async {
        await SesiAsesmenUlang.db.insertRow(session, d.sesi(d.rombel, '4321'));

        await _ditolak(
          SesiAsesmenUlang.db.insertRow(
            session,
            d.sesi(d.rombel, '4321').copyWith(statusSesi: 'DIKERJAKAN'),
          ),
          'uq_token_aktif',
        );
      });

      test('token sama di rombel lain diizinkan', () async {
        final rombelLain = await Rombel.db.insertRow(session, d.rombelBaru());
        await SesiAsesmenUlang.db.insertRow(session, d.sesi(d.rombel, '4321'));

        await SesiAsesmenUlang.db.insertRow(
          session,
          d.sesi(rombelLain, '4321'),
        );
      });

      test(
        'token sama boleh dipakai lagi setelah sesi lama tidak aktif',
        () async {
          await SesiAsesmenUlang.db.insertRow(
            session,
            d.sesi(d.rombel, '4321').copyWith(statusSesi: 'DISAHKAN'),
          );

          await SesiAsesmenUlang.db.insertRow(
            session,
            d.sesi(d.rombel, '4321'),
          );
        },
      );
    });

    group('riwayat_asesmen', () {
      late SesiAsesmenUlang sesi;

      setUp(() async {
        sesi = await SesiAsesmenUlang.db.insertRow(
          session,
          d.sesi(d.rombel, '5555'),
        );
      });

      RiwayatAsesmen awal() => RiwayatAsesmen(
        idSiswa: d.siswa.id!,
        jenisAsesmen: 'ASESMEN_AWAL',
        idLevelRekomendasi: 'LEVEL_1',
        idLevelHasil: 'LEVEL_1',
        idGuruPenguji: d.guru.id!,
        skorDiagnostik: 70,
        nilaiTotal: 70,
        keputusanAsesmen: 'PENETAPAN_LEVEL_AWAL',
        waktuMulai: DateTime.utc(2026, 12, 1),
      );

      RiwayatAsesmen ulang() => RiwayatAsesmen(
        idSiswa: d.siswa.id!,
        jenisAsesmen: 'ASESMEN_ULANG',
        idSesi: sesi.id,
        idLevelDiuji: 'LEVEL_1',
        idLevelHasil: 'LEVEL_2',
        idGuruPenguji: d.guru.id!,
        rincianSkorPerBab: {d.bab.id!.uuid: 90.0},
        nilaiTotal: 90,
        keputusanAsesmen: 'NAIK_LEVEL',
        waktuMulai: DateTime.utc(2026, 12, 1),
      );

      test('asesmen awal dan asesmen ulang yang sah diterima', () async {
        await RiwayatAsesmen.db.insertRow(session, awal());
        await RiwayatAsesmen.db.insertRow(session, ulang());
      });

      for (final (constraint, ubah)
          in <(String, RiwayatAsesmen Function(RiwayatAsesmen))>[
            (
              'chk_asesmen_jenis_asesmen',
              (a) => a.copyWith(jenisAsesmen: 'ASESMEN_AKHIR'),
            ),
            (
              'chk_asesmen_level_rekomendasi',
              (a) => a.copyWith(idLevelRekomendasi: 'LEVEL_0'),
            ),
            (
              'chk_asesmen_level_hasil',
              (a) => a.copyWith(idLevelHasil: 'LEVEL_0'),
            ),
            ('chk_asesmen_nilai_total', (a) => a.copyWith(nilaiTotal: 100.01)),
            (
              'chk_asesmen_keputusan',
              (a) => a.copyWith(keputusanAsesmen: 'TINGGAL_KELAS'),
            ),
            ('chk_jenis', (a) => a.copyWith(idSesi: sesi.id)),
            ('chk_jenis', (a) => a.copyWith(idLevelDiuji: 'LEVEL_1')),
            ('chk_jenis', (a) => a.copyWith(idLevelRekomendasi: null)),
            (
              'chk_jenis',
              (a) => a.copyWith(
                idLevelHasil: null,
                catatanPedagogisGuru: 'Ada catatan',
              ),
            ),
            (
              'chk_override_bercatatan',
              (a) => a.copyWith(idLevelHasil: 'LEVEL_2'),
            ),
          ]) {
        test('asesmen awal: $constraint', () async {
          await _ditolak(
            RiwayatAsesmen.db.insertRow(session, ubah(awal())),
            constraint,
          );
        });
      }

      test('asesmen awal: override dengan catatan diterima', () async {
        await RiwayatAsesmen.db.insertRow(
          session,
          awal().copyWith(
            idLevelHasil: 'LEVEL_2',
            catatanPedagogisGuru: 'Anak lancar membaca kalimat pendek.',
          ),
        );
      });

      for (final (constraint, ubah)
          in <(String, RiwayatAsesmen Function(RiwayatAsesmen))>[
            (
              'chk_asesmen_level_diuji',
              (a) => a.copyWith(idLevelDiuji: 'LEVEL_0'),
            ),
            ('chk_jenis', (a) => a.copyWith(idSesi: null)),
            ('chk_jenis', (a) => a.copyWith(idLevelDiuji: null)),
            ('chk_jenis', (a) => a.copyWith(rincianSkorPerBab: null)),
          ]) {
        test('asesmen ulang: $constraint', () async {
          await _ditolak(
            RiwayatAsesmen.db.insertRow(session, ubah(ulang())),
            constraint,
          );
        });
      }
    });

    group('jejak_perubahan', () {
      test('chk_jejak_jenis_perubahan', () async {
        await _ditolak(
          JejakPerubahan.db.insertRow(
            session,
            JejakPerubahan(
              idSiswa: d.siswa.id!,
              jenisPerubahan: 'DIHAPUS',
              idPenggunaPelaku: d.guru.id!,
            ),
          ),
          'chk_jejak_jenis_perubahan',
        );
      });

      test('keempat jenis perubahan diterima', () async {
        for (final jenis in ['AKTIF', 'LULUS', 'PINDAH', 'ANONIMISASI']) {
          await JejakPerubahan.db.insertRow(
            session,
            JejakPerubahan(
              idSiswa: d.siswa.id!,
              jenisPerubahan: jenis,
              idPenggunaPelaku: d.guru.id!,
            ),
          );
        }
      });
    });
  });
}

Future<void> _ditolak(Future<Object?> insert, String constraint) async {
  await expectLater(
    insert,
    throwsA(
      isA<DatabaseQueryException>().having(
        (e) => e.constraintName,
        'constraintName',
        constraint,
      ),
    ),
  );
}

/// Baris sah minimal: satu guru, satu rombel, satu siswa, satu bab.
class _Dasar {
  _Dasar._(this.guru, this.rombel, this.siswa, this.bab);

  final Pengguna guru;
  final Rombel rombel;
  final Siswa siswa;
  final MateriBab bab;

  static var _urut = 0;
  static String _unik(String awalan) => '$awalan-${_urut++}';

  static Future<_Dasar> buat(Session session) async {
    final guru = await Pengguna.db.insertRow(
      session,
      _pengguna(peran: 'GURU_KELAS'),
    );
    final rombel = await Rombel.db.insertRow(session, _rombel(guru));
    final siswa = await Siswa.db.insertRow(session, _siswa(rombel));
    final bab = await MateriBab.db.insertRow(session, _bab());
    return _Dasar._(guru, rombel, siswa, bab);
  }

  static Pengguna _pengguna({
    required String peran,
    UuidValue? idRombelPerangkat,
  }) => Pengguna(
    namaLengkap: 'Pengguna Uji',
    noHpAtauUsername: _unik('pengguna'),
    passwordHash: 'hash',
    peran: peran,
    idRombelPerangkat: idRombelPerangkat,
  );

  static Rombel _rombel(Pengguna guru) => Rombel(
    namaRombel: 'Kelas I-A',
    tingkatKelas: 1,
    tahunAjaran: '2026/2027',
    idGuruWali: guru.id!,
  );

  static Siswa _siswa(Rombel rombel) => Siswa(
    nisnLokal: _unik('nisn'),
    namaLengkap: 'Siswa Uji',
    namaPanggilan: 'Uji',
    idRombel: rombel.id!,
  );

  static MateriBab _bab() => MateriBab(
    idLevel: 'LEVEL_1',
    kategoriKompetensi: 'LITERASI',
    nomorUrutBab: _urut++ + 1,
    judulBab: 'Bab Uji',
    ukuranPaketKb: 100,
  );

  Pengguna pengguna({required String peran, UuidValue? idRombelPerangkat}) =>
      _pengguna(peran: peran, idRombelPerangkat: idRombelPerangkat);

  Rombel rombelBaru() => _rombel(guru);
  Siswa siswaBaru() => _siswa(rombel);
  MateriBab babBaru() => _bab();

  Soal soalLatihan() => Soal(
    idBab: bab.id,
    peruntukanSoal: 'LATIHAN_BAB',
    jenisKompetensiSoal: 'DEKODE_KATA',
    pertanyaanTeks: 'Apa bunyi huruf ini?',
    opsiA: 'a',
    opsiB: 'b',
    opsiC: 'c',
    kunciJawaban: 'A',
  );

  SesiAsesmenUlang sesi(Rombel rombel, String token) => SesiAsesmenUlang(
    idSiswa: siswa.id!,
    idRombel: rombel.id!,
    idLevelDiuji: 'LEVEL_1',
    idGuruPembuat: guru.id!,
    token: token,
    kedaluwarsaPada: DateTime.utc(2026, 12, 1, 8),
  );
}
