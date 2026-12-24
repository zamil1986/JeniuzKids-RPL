/// `pelaporan.raporSiswa` (PRD §8, §9 Layar 2; REQ-F10 minimal, REQ-N02).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';

/// Rapor [idSiswa] menurut peran pemanggil (PRD §3):
/// - guru: siswa di rombel yang diampunya, apa pun status keanggotaannya;
/// - wali: anaknya sendiri, apa pun status keanggotaannya;
/// - Relawan TBM: Siswa Binaan `AKTIF`, hanya atribut minimal §5.9.
///
/// Peran lain (Kepala Sekolah, Perangkat Kelas) → 403
/// `ERR_UNAUTHORIZED_ROLE`; siswa lain atau id yang tidak ada → 403
/// `ERR_TIDAK_BERHAK`. Isinya hanya data siswa itu, tanpa peringkat.
Future<RaporSiswa> raporSiswa(Session session, UuidValue idSiswa) async {
  final pengguna = await identitasPengguna(session, {
    Peran.guruKelas,
    Peran.wali,
    Peran.relawanTbm,
  });
  final siswa = switch (pengguna.peran) {
    Peran.guruKelas => await _siswaRombelGuru(session, pengguna, idSiswa),
    Peran.wali => await pastikanWaliSiswa(session, pengguna, idSiswa),
    _ => await pastikanPendampingSiswa(session, pengguna, idSiswa),
  };
  final terbatas = pengguna.peran == Peran.relawanTbm;

  final rombel = (await Rombel.db.findById(session, siswa.idRombel))!;
  final bab = siswa.idLevelAktif == null
      ? const <MateriBab>[]
      : await MateriBab.db.find(
          session,
          where: (b) => b.idLevel.equals(siswa.idLevelAktif),
          orderByList: (b) => [
            b.nomorUrutBab.asc(),
            b.kategoriKompetensi.asc(),
          ],
        );
  final statusBab = {
    for (final s in await StatusBabSiswa.db.find(
      session,
      where: (s) => s.idSiswa.equals(siswa.id),
    ))
      s.idBab: s,
  };
  final riwayat = terbatas
      ? const <RiwayatAsesmen>[]
      : await RiwayatAsesmen.db.find(
          session,
          where: (r) => r.idSiswa.equals(siswa.id),
          orderByList: (r) => [r.waktuPengesahan.desc(), r.id.desc()],
        );

  return RaporSiswa(
    idSiswa: siswa.id!,
    namaPanggilan: siswa.namaPanggilan,
    namaRombel: rombel.namaRombel,
    idLevelAktif: siswa.idLevelAktif,
    statusBelajar: siswa.statusBelajar,
    persentaseProgres: siswa.persentaseProgres,
    terbatas: terbatas,
    bab: [
      for (final b in bab)
        // Bab tanpa baris status = belum pernah dikerjakan.
        if (statusBab[b.id] case final status
            when !terbatas || status == null || !status.isTuntas)
          BabRapor(
            idBab: b.id!,
            kategoriKompetensi: b.kategoriKompetensi,
            nomorUrutBab: b.nomorUrutBab,
            judulBab: b.judulBab,
            skorBab: terbatas ? null : status?.skorBab,
            isTuntas: status?.isTuntas ?? false,
            wajibUlangRemedial: status?.wajibUlangRemedial ?? false,
          ),
    ],
    riwayatAsesmen: [
      for (final r in riwayat)
        AsesmenRapor(
          jenisAsesmen: r.jenisAsesmen,
          keputusanAsesmen: r.keputusanAsesmen,
          idLevelDiuji: r.idLevelDiuji,
          idLevelHasil: r.idLevelHasil,
          nilaiTotal: r.nilaiTotal,
          // Anonimisasi mengosongkan catatan (keputusan K8).
          catatanPedagogis: switch (r.catatanPedagogisGuru?.trim()) {
            null || '' => null,
            final catatan => catatan,
          },
          waktuPengesahan: r.waktuPengesahan,
        ),
    ],
  );
}

/// Siswa [idSiswa] bila ada di rombel yang diampu [guru].
Future<Siswa> _siswaRombelGuru(
  Session session,
  IdentitasPengguna guru,
  UuidValue idSiswa,
) async {
  final siswa = await Siswa.db.findById(session, idSiswa);
  if (siswa == null) throw galatDari(KodeGalat.tidakBerhak);
  await pastikanGuruRombel(session, guru, siswa.idRombel);
  return siswa;
}
