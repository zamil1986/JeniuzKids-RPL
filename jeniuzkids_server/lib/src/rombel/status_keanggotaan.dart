/// `rombelPdp.ubahStatusKeanggotaan` (PRD §5.11, REQ-D05, ADR-0011).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import 'rombel.dart';

/// Guru pengampu menandai siswa `LULUS` atau `PINDAH`, atau mengembalikannya
/// ke `AKTIF` selama belum dianonimkan dan kuota masih ada. Status yang
/// berubah dan satu baris `jejak_perubahan` tersimpan dalam transaksi yang
/// sama; status yang sama dengan sekarang tidak menulis apa pun.
Future<SiswaRombel> ubahStatusKeanggotaan(
  Session session, {
  required UuidValue idSiswa,
  required String status,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, {Peran.guruKelas});
  final awal = await Siswa.db.findById(session, idSiswa);
  if (awal == null) throw galatDari(KodeGalat.tidakBerhak);
  await pastikanGuruRombel(session, guru, awal.idRombel);
  final tujuan = StatusKeanggotaan.values
      .where((s) => s.kode == status)
      .firstOrNull;
  if (tujuan == null) throw galatDari(KodeGalat.masukanTidakSah);

  return session.db.transaction((t) async {
    final rombel = await kunciRombel(session, t, awal.idRombel);
    var siswa = (await Siswa.db.findById(
      session,
      idSiswa,
      transaction: t,
      lockMode: LockMode.forUpdate,
    ))!;
    final jenis = JenisPerubahan.dariKode(tujuan.kode);
    isiAtauLempar(
      periksaUbahStatusKeanggotaan(
        pelaku: guru.peran,
        jenis: jenis,
        statusSekarang: StatusKeanggotaan.dariKode(siswa.statusKeanggotaan),
        sudahDianonimkan: siswa.dianonimkanPada != null,
        statusSiswaRombel: await statusSiswaRombel(session, t, rombel.id!),
        kuotaMaksimal: rombel.kuotaMaksimal,
      ),
    );
    if (siswa.statusKeanggotaan != tujuan.kode) {
      siswa = await Siswa.db.updateRow(
        session,
        siswa.copyWith(statusKeanggotaan: tujuan.kode),
        columns: (s) => [s.statusKeanggotaan],
        transaction: t,
      );
      await JejakPerubahan.db.insertRow(
        session,
        JejakPerubahan(
          idSiswa: idSiswa,
          jenisPerubahan: jenis.kode,
          idPenggunaPelaku: guru.idPengguna,
          waktu: sekarang,
        ),
        transaction: t,
      );
    }
    final dto = await keSiswaRombel(
      session,
      [siswa],
      sekarang: sekarang,
      transaction: t,
    );
    return dto.single;
  });
}
