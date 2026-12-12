/// `rombelPdp.anonimkanSiswa` (PRD §5.11, REQ-D06, ADR-0011, AT-15).
library;

import 'dart:math';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../seed/seed_jlarem.dart' show storageAudio;

final _acak = Random.secure();

/// Kepala Sekolah mengganti identitas siswa Lulus/Pindah dengan pseudonim,
/// lalu mengembalikan pseudonim itu. Dalam satu transaksi: nama, nama
/// panggilan, dan NISN diganti; tanggal lahir, PIN, dan wali dikosongkan;
/// persetujuan wali dihapus; catatan pedagogis siswa itu dikosongkan karena
/// bisa memuat namanya (keputusan K8); satu Jejak Perubahan `ANONIMISASI`.
/// Skor di riwayat latihan dan asesmen tetap ada. Berkas form persetujuan
/// fisik dihapus dari storage sesudah transaksi berhasil.
Future<String> anonimkanSiswa(
  Session session, {
  required UuidValue idSiswa,
  required String konfirmasiNama,
  required DateTime sekarang,
}) async {
  final kepsek = await identitasPengguna(session, {Peran.kepalaSekolah});
  final pseudonim = buatPseudonim(
    acak: _acak.nextInt(1 << 16),
    idSiswa: idSiswa.uuid,
  );

  final pathForm = await session.db.transaction((t) async {
    final siswa = await Siswa.db.findById(
      session,
      idSiswa,
      transaction: t,
      lockMode: LockMode.forUpdate,
    );
    if (siswa == null) throw galatDari(KodeGalat.tidakBerhak);
    isiAtauLempar(
      periksaAnonimisasi(
        pelaku: kepsek.peran,
        statusSekarang: StatusKeanggotaan.dariKode(siswa.statusKeanggotaan),
        sudahDianonimkan: siswa.dianonimkanPada != null,
        namaLengkap: siswa.namaLengkap,
        konfirmasiNama: konfirmasiNama,
      ),
    );
    await Siswa.db.updateRow(
      session,
      siswa.copyWith(
        namaLengkap: pseudonim.nama,
        namaPanggilan: pseudonim.nama,
        nisnLokal: pseudonim.nisn,
        tanggalLahir: null,
        pinHash: null,
        pinSalt: null,
        idWali: null,
        dianonimkanPada: sekarang,
      ),
      columns: (s) => [
        s.namaLengkap,
        s.namaPanggilan,
        s.nisnLokal,
        s.tanggalLahir,
        s.pinHash,
        s.pinSalt,
        s.idWali,
        s.dianonimkanPada,
      ],
      transaction: t,
    );
    final persetujuan = await PersetujuanWali.db.deleteWhere(
      session,
      where: (p) => p.idSiswa.equals(idSiswa),
      transaction: t,
    );
    // Kosong, bukan NULL: chk_override_bercatatan mewajibkan catatan pada
    // asesmen awal yang levelnya berbeda dari rekomendasi.
    final catatan = await RiwayatAsesmen.db.find(
      session,
      where: (r) =>
          r.idSiswa.equals(idSiswa) & r.catatanPedagogisGuru.notEquals(null),
      transaction: t,
    );
    if (catatan.isNotEmpty) {
      await RiwayatAsesmen.db.update(
        session,
        [for (final r in catatan) r.copyWith(catatanPedagogisGuru: '')],
        columns: (r) => [r.catatanPedagogisGuru],
        transaction: t,
      );
    }
    await JejakPerubahan.db.insertRow(
      session,
      JejakPerubahan(
        idSiswa: idSiswa,
        jenisPerubahan: JenisPerubahan.anonimisasi.kode,
        idPenggunaPelaku: kepsek.idPengguna,
        waktu: sekarang,
      ),
      transaction: t,
    );
    return persetujuan.firstOrNull?.pathBuktiForm;
  });

  if (pathForm != null) {
    try {
      await session.storage.deleteFile(storageId: storageAudio, path: pathForm);
    } catch (galat, jejak) {
      // Identitas di basis data sudah terhapus; berkas yang tertinggal
      // dicatat agar dihapus tangan.
      session.log(
        'Form fisik siswa $idSiswa gagal dihapus dari storage.',
        level: LogLevel.error,
        exception: galat,
        stackTrace: jejak,
      );
    }
  }
  return pseudonim.nama;
}
