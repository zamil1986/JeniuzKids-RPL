/// `pelaporan.dasborSekolah` (PRD §2, §8, §9 Layar 5; REQ-F10 minimal).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/peran.dart';
import '../generated/protocol.dart';

/// Agregat semua rombel sekolah, Metrik Dampak MD-02 dan MD-04, dan siswa
/// Lulus/Pindah beserta Jejak Perubahan terakhirnya. Hanya Kepala Sekolah.
/// Setiap tabel dibaca sekali untuk semua rombel, tanpa query per siswa.
Future<DasborSekolah> dasborSekolah(Session session) async {
  await identitasPengguna(session, {Peran.kepalaSekolah});

  final rombel = await Rombel.db.find(
    session,
    orderByList: (r) => [
      r.tahunAjaran.desc(),
      r.tingkatKelas.asc(),
      r.namaRombel.asc(),
    ],
  );
  final siswa = await Siswa.db.find(
    session,
    orderByList: (s) => [s.namaLengkap.asc(), s.id.asc()],
  );
  final persetujuan = {
    for (final p in await PersetujuanWali.db.find(session))
      p.idSiswa: StatusPersetujuan.dariKode(p.statusPersetujuan),
  };
  final keluar = [
    for (final s in siswa)
      if (s.statusKeanggotaan != StatusKeanggotaan.aktif.kode) s,
  ];
  // Urut dari yang paling awal, sehingga jejak terbaru menimpa yang lama.
  final jejak = {
    for (final j in await JejakPerubahan.db.find(
      session,
      where: (j) => j.idSiswa.inSet({for (final s in keluar) s.id!}),
      orderBy: (j) => j.waktu,
    ))
      j.idSiswa: j,
  };
  final nama = {
    for (final p in await Pengguna.db.find(
      session,
      where: (p) => p.id.inSet({
        for (final r in rombel) r.idGuruWali,
        for (final j in jejak.values) j.idPenggunaPelaku,
      }),
    ))
      p.id!: p.namaLengkap,
  };
  final namaRombel = {for (final r in rombel) r.id!: r.namaRombel};

  return DasborSekolah(
    rombel: [
      for (final r in rombel)
        _rombelSekolah(
          r,
          namaGuru: nama[r.idGuruWali] ?? '',
          agregat: agregatRombel([
            for (final s in siswa)
              if (s.idRombel == r.id)
                FaktaSiswaSekolah(
                  keanggotaan: StatusKeanggotaan.dariKode(s.statusKeanggotaan),
                  levelAktif: switch (s.idLevelAktif) {
                    null => null,
                    final kode => Level.dariKode(kode),
                  },
                  persetujuan: persetujuan[s.id],
                ),
          ], kuotaMaksimal: r.kuotaMaksimal),
        ),
    ],
    metrik: await _metrik(session, siswa),
    siswaKeluar: [
      for (final s in keluar)
        SiswaKeluar(
          idSiswa: s.id!,
          namaLengkap: s.namaLengkap,
          namaRombel: namaRombel[s.idRombel] ?? '',
          statusKeanggotaan: s.statusKeanggotaan,
          sudahDianonimkan: s.dianonimkanPada != null,
          jejakTerakhir: switch (jejak[s.id]) {
            null => null,
            final j => JejakRingkas(
              jenisPerubahan: j.jenisPerubahan,
              namaPelaku: nama[j.idPenggunaPelaku] ?? '',
              waktu: j.waktu,
            ),
          },
        ),
    ]..sort((a, b) => a.namaRombel.compareTo(b.namaRombel)),
  );
}

RombelSekolah _rombelSekolah(
  Rombel r, {
  required String namaGuru,
  required AgregatRombel agregat,
}) => RombelSekolah(
  idRombel: r.id!,
  namaRombel: r.namaRombel,
  tingkatKelas: r.tingkatKelas,
  tahunAjaran: r.tahunAjaran,
  namaGuru: namaGuru,
  kuotaMaksimal: agregat.kuotaMaksimal,
  jumlahSiswaAktif: agregat.jumlahAktif,
  kuotaDipatuhi: agregat.kuotaDipatuhi,
  jumlahDisetujui: agregat.jumlahDisetujui,
  persentasePersetujuan: agregat.persentasePersetujuan,
  belumAsesmenAwal: agregat.belumAsesmenAwal,
  jumlahLevel1: agregat.jumlahPerLevel[Level.level1]!,
  jumlahLevel2: agregat.jumlahPerLevel[Level.level2]!,
  jumlahLevel3: agregat.jumlahPerLevel[Level.level3]!,
);

/// MD-02 dan MD-04 dari data yang benar-benar tersimpan (keputusan K8).
/// Riwayat latihan siswa yang sudah dianonimkan tetap dihitung.
Future<MetrikDampak> _metrik(Session session, List<Siswa> siswa) async {
  final baris = (await session.db.unsafeQuery(
    'SELECT COUNT(*), COUNT(DISTINCT "id_perangkat"), '
    'MAX("waktu_sinkron_server") FROM "riwayat_latihan"',
  )).single;
  return MetrikDampak(
    jumlahPercobaanDiterima: baris[0] as int,
    jumlahPerangkat: baris[1] as int,
    sinkronTerakhir: (baris[2] as DateTime?)?.toUtc(),
    jumlahSiapAsesmenUlang: siswa
        .where(
          (s) =>
              s.statusKeanggotaan == StatusKeanggotaan.aktif.kode &&
              s.statusBelajar == StatusBelajar.siapAsesmenUlang.kode,
        )
        .length,
  );
}
