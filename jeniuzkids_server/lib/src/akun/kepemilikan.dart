/// Kepemilikan data siswa dan rombel (PRD §3, §5.8, §5.9), dipanggil setelah
/// `identitasPengguna` memeriksa peran. Semua penolakan adalah 403
/// `ERR_TIDAK_BERHAK`, termasuk untuk id yang tidak ada, agar pemanggil tidak
/// tahu data mana yang ada.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../galat.dart';
import '../generated/protocol.dart';
import 'peran.dart';

/// [idRombel] bila dipegang [guru].
Future<Rombel> pastikanGuruRombel(
  Session session,
  IdentitasPengguna guru,
  UuidValue idRombel, {
  Transaction? transaction,
}) async {
  final rombel = await Rombel.db.findById(
    session,
    idRombel,
    transaction: transaction,
  );
  if (rombel == null || rombel.idGuruWali != guru.idPengguna) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  return rombel;
}

/// [idSiswa] bila anak [wali], apa pun status keanggotaannya.
Future<Siswa> pastikanWaliSiswa(
  Session session,
  IdentitasPengguna wali,
  UuidValue idSiswa, {
  Transaction? transaction,
}) async {
  final siswa = await Siswa.db.findById(
    session,
    idSiswa,
    transaction: transaction,
  );
  if (siswa == null || siswa.idWali != wali.idPengguna) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  return siswa;
}

/// [idSiswa] bila [pendamping] boleh mendampinginya sekarang: wali untuk
/// anaknya sendiri, Relawan TBM untuk Siswa Binaan, dan siswanya `AKTIF`.
/// Aturannya sama dengan `profil_dicabut` (`isProfilDicabut`).
Future<Siswa> pastikanPendampingSiswa(
  Session session,
  IdentitasPengguna pendamping,
  UuidValue idSiswa, {
  Transaction? transaction,
}) async {
  final siswa = await Siswa.db.findById(
    session,
    idSiswa,
    transaction: transaction,
  );
  if (siswa == null) throw galatDari(KodeGalat.tidakBerhak);
  final persetujuan = await PersetujuanWali.db.findFirstRow(
    session,
    where: (p) => p.idSiswa.equals(idSiswa),
    transaction: transaction,
  );
  final dicabut = isProfilDicabut(
    peranPengirim: pendamping.peran,
    pengirimWaliSiswa: siswa.idWali == pendamping.idPengguna,
    siswa: keadaanSiswaSinkron(siswa, persetujuan),
  );
  if (dicabut) throw galatDari(KodeGalat.tidakBerhak);
  return siswa;
}

/// Fakta otorisasi [siswa] untuk domain. Tanpa baris [persetujuan], siswa
/// dianggap `MENUNGGU` tanpa izin TBM.
KeadaanSiswaSinkron keadaanSiswaSinkron(
  Siswa siswa,
  PersetujuanWali? persetujuan,
) => KeadaanSiswaSinkron(
  statusKeanggotaan: StatusKeanggotaan.dariKode(siswa.statusKeanggotaan),
  statusPersetujuan: persetujuan == null
      ? StatusPersetujuan.menunggu
      : StatusPersetujuan.dariKode(persetujuan.statusPersetujuan),
  izinBerbagiTbm: persetujuan?.izinBerbagiTbm ?? false,
  waktuIzinTbmDicabut: persetujuan?.waktuIzinTbmDicabut,
);
