/// Rombel milik guru, daftar siswanya, dan akun Perangkat Kelas
/// (PRD §3, §5.1, §9 Layar 3).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/akun.dart';
import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import 'isian.dart';

const _peranGuru = {Peran.guruKelas};

/// `rombelPdp.daftarRombel`: satu guru boleh mengampu beberapa rombel. Urut
/// tahun ajaran terbaru, lalu tingkat kelas dan nama.
Future<List<RingkasanRombel>> daftarRombel(Session session) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final rombel = await Rombel.db.find(
    session,
    where: (r) => r.idGuruWali.equals(guru.idPengguna),
    orderByList: (r) => [
      r.tahunAjaran.desc(),
      r.tingkatKelas.asc(),
      r.namaRombel.asc(),
    ],
  );
  return [
    for (final r in rombel)
      _ringkasan(
        r,
        jumlahSiswaAktif: await Siswa.db.count(
          session,
          where: (s) =>
              s.idRombel.equals(r.id!) &
              s.statusKeanggotaan.equals(StatusKeanggotaan.aktif.kode),
        ),
      ),
  ];
}

/// `rombelPdp.buatRombel`: rombel baru diampu guru pemanggil, dengan kuota
/// 28 siswa aktif.
Future<RingkasanRombel> buatRombel(
  Session session, {
  required String namaRombel,
  required int tingkatKelas,
  required String tahunAjaran,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final nama = isianSah(
    rapikanTeksWajib(namaRombel, panjangMaks: panjangMaksNamaRombel),
    'Isi nama rombel, paling panjang $panjangMaksNamaRombel huruf.',
  );
  isianSah(
    periksaTingkatKelas(tingkatKelas),
    'Pilih tingkat kelas 1 sampai 6.',
  );
  final tahun = tahunAjaran.trim();
  isianSah(
    periksaTahunAjaran(tahun),
    'Tulis tahun ajaran seperti 2026/2027.',
  );
  final rombel = await Rombel.db.insertRow(
    session,
    Rombel(
      namaRombel: nama,
      tingkatKelas: tingkatKelas,
      tahunAjaran: tahun,
      kuotaMaksimal: kuotaRombelMaksimal,
      idGuruWali: guru.idPengguna,
    ),
  );
  return _ringkasan(rombel, jumlahSiswaAktif: 0);
}

/// `rombelPdp.buatPerangkatKelas`: akun `PERANGKAT_KELAS` yang terikat ke
/// [idRombel]. Guru mengetik username dan kata sandi awalnya.
Future<String> buatPerangkatKelas(
  Session session, {
  required UuidValue idRombel,
  required String username,
  required String kataSandi,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  final rombel = await pastikanGuruRombel(session, guru, idRombel);
  final rapi = isianSah(
    rapikanUsername(username),
    'Isi nama pengguna tanpa spasi, paling panjang '
    '$panjangMaksUsername huruf.',
  );
  final akun = await denganGalatUnik(
    () => buatAkun(
      session,
      namaLengkap: 'Perangkat ${rombel.namaRombel}',
      username: rapi,
      kataSandi: kataSandi,
      peran: Peran.perangkatKelas,
      idRombelPerangkat: idRombel,
    ),
  );
  return akun.noHpAtauUsername;
}

/// `rombelPdp.daftarSiswa`: semua siswa rombel, urut nama.
Future<List<SiswaRombel>> daftarSiswa(
  Session session, {
  required UuidValue idRombel,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  await pastikanGuruRombel(session, guru, idRombel);
  final siswa = await Siswa.db.find(
    session,
    where: (s) => s.idRombel.equals(idRombel),
    orderByList: (s) => [s.namaLengkap.asc(), s.id.asc()],
  );
  return keSiswaRombel(session, siswa, sekarang: sekarang);
}

/// DTO Dasbor Guru untuk [siswa], dengan urutan yang sama. Data tabel lain
/// diambil sekaligus untuk semua siswa.
Future<List<SiswaRombel>> keSiswaRombel(
  Session session,
  List<Siswa> siswa, {
  required DateTime sekarang,
  Transaction? transaction,
}) async {
  if (siswa.isEmpty) return const [];
  final wali = {
    for (final p in await Pengguna.db.find(
      session,
      where: (p) => p.id.inSet({for (final s in siswa) ?s.idWali}),
      transaction: transaction,
    ))
      p.id!: p.namaLengkap,
  };
  // Urut dari yang paling awal, sehingga sesi terakhir menimpa yang lama.
  final sesi = {
    for (final s in await SesiAsesmenUlang.db.find(
      session,
      where: (t) => t.idSiswa.inSet({for (final s in siswa) s.id!}),
      orderBy: (t) => t.kedaluwarsaPada,
      transaction: transaction,
    ))
      s.idSiswa: s,
  };
  final remedial = await _nomorBabRemedial(
    session,
    siswa,
    transaction: transaction,
  );
  final sinkron = await _sinkronPerangkat(
    session,
    siswa,
    transaction: transaction,
  );
  return [
    for (final s in siswa)
      SiswaRombel(
        id: s.id!,
        idRombel: s.idRombel,
        nisnLokal: s.nisnLokal,
        namaLengkap: s.namaLengkap,
        namaPanggilan: s.namaPanggilan,
        idLevelAktif: s.idLevelAktif,
        statusBelajar: s.statusBelajar,
        persentaseProgres: s.persentaseProgres,
        perluPendampinganKhusus: s.perluPendampinganKhusus,
        statusKeanggotaan: s.statusKeanggotaan,
        sudahDianonimkan: s.dianonimkanPada != null,
        namaWali: wali[s.idWali],
        sesiAsesmenTerakhir: switch (sesi[s.id]) {
          null => null,
          final t => SesiAsesmenRingkas(
            idSesi: t.id!,
            statusSesi: statusSesiPada(
              StatusSesi.dariKode(t.statusSesi),
              kedaluwarsaPada: t.kedaluwarsaPada,
              sekarang: sekarang,
            ).kode,
            kedaluwarsaPada: t.kedaluwarsaPada,
          ),
        },
        nomorBabRemedial: remedial[s.id] ?? const [],
        sinkronPerangkat: sinkron[s.id] ?? const [],
      ),
  ];
}

/// Nomor urut bab yang sedang Remedial Bab per siswa, hanya bab level
/// aktifnya. Siswa tanpa baris `status_bab_siswa` tidak muncul.
Future<Map<UuidValue, List<int>>> _nomorBabRemedial(
  Session session,
  List<Siswa> siswa, {
  Transaction? transaction,
}) async {
  final remedial = await StatusBabSiswa.db.find(
    session,
    where: (t) =>
        t.idSiswa.inSet({for (final s in siswa) s.id!}) &
        t.wajibUlangRemedial.equals(true),
    transaction: transaction,
  );
  if (remedial.isEmpty) return const {};
  final bab = {
    for (final b in await MateriBab.db.find(
      session,
      where: (b) => b.id.inSet({for (final r in remedial) r.idBab}),
      transaction: transaction,
    ))
      b.id!: b,
  };
  final levelAktif = {for (final s in siswa) s.id!: s.idLevelAktif};
  final hasil = <UuidValue, List<int>>{};
  for (final r in remedial) {
    final b = bab[r.idBab]!;
    if (b.idLevel != levelAktif[r.idSiswa]) continue;
    (hasil[r.idSiswa] ??= []).add(b.nomorUrutBab);
  }
  for (final nomor in hasil.values) {
    nomor.sort();
  }
  return hasil;
}

/// "Terakhir sinkron" per perangkat per siswa: MAX `waktu_sinkron_server`
/// per `id_perangkat` dari `riwayat_latihan`, terbaru dulu.
Future<Map<UuidValue, List<SinkronPerangkat>>> _sinkronPerangkat(
  Session session,
  List<Siswa> siswa, {
  Transaction? transaction,
}) async {
  final baris = await session.db.unsafeQuery(
    'SELECT id_siswa, id_perangkat, MAX(waktu_sinkron_server) '
    'FROM riwayat_latihan WHERE id_siswa = ANY(@idSiswa::uuid[]) '
    'GROUP BY id_siswa, id_perangkat '
    'ORDER BY 3 DESC, id_perangkat',
    parameters: QueryParameters.named({
      'idSiswa': [for (final s in siswa) s.id!.uuid],
    }),
    transaction: transaction,
  );
  final hasil = <UuidValue, List<SinkronPerangkat>>{};
  for (final [idSiswa, idPerangkat, waktu] in baris) {
    (hasil[UuidValue.fromString('$idSiswa')] ??= []).add(
      SinkronPerangkat(
        idPerangkat: idPerangkat as String,
        terakhirSinkron: (waktu as DateTime).toUtc(),
      ),
    );
  }
  return hasil;
}

/// Status keanggotaan semua siswa [idRombel], masukan pemeriksaan kuota.
/// Panggil sesudah baris rombelnya dikunci dengan [kunciRombel].
Future<List<StatusKeanggotaan>> statusSiswaRombel(
  Session session,
  Transaction t,
  UuidValue idRombel,
) async => [
  for (final s in await Siswa.db.find(
    session,
    where: (s) => s.idRombel.equals(idRombel),
    transaction: t,
  ))
    StatusKeanggotaan.dariKode(s.statusKeanggotaan),
];

/// Mengunci baris rombel sampai [t] selesai, sehingga dua perubahan yang
/// menambah siswa aktif dihitung bergiliran dan kuota tidak terlampaui.
/// Urutan kunci: rombel dulu, baru siswa.
Future<Rombel> kunciRombel(
  Session session,
  Transaction t,
  UuidValue idRombel,
) async {
  final rombel = await Rombel.db.findById(
    session,
    idRombel,
    transaction: t,
    lockMode: LockMode.forUpdate,
  );
  return rombel ?? (throw galatDari(KodeGalat.tidakBerhak));
}

RingkasanRombel _ringkasan(Rombel r, {required int jumlahSiswaAktif}) =>
    RingkasanRombel(
      id: r.id!,
      namaRombel: r.namaRombel,
      tingkatKelas: r.tingkatKelas,
      tahunAjaran: r.tahunAjaran,
      kuotaMaksimal: r.kuotaMaksimal,
      jumlahSiswaAktif: jumlahSiswaAktif,
    );
