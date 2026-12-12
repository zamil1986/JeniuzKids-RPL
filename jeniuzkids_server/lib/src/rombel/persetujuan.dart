/// `rombelPdp.simpanPersetujuanWali` dan `rombelPdp.siswaBinaanTbm`
/// (PRD §5.9, §8; ADR-0003).
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';

/// Wali anak itu mengubah persetujuan dan izin berbagi TBM. Aturannya dari
/// domain `ubahPersetujuanWali`, termasuk `waktu_izin_tbm_dicabut`. Baris
/// siswa dikunci agar tidak bersilang dengan sinkronisasi siswa yang sama,
/// yang membaca persetujuan di dalam kunci yang sama.
Future<PersetujuanSiswa> simpanPersetujuanWali(
  Session session, {
  required UuidValue idSiswa,
  required String status,
  required bool izinBerbagiTbm,
  required DateTime sekarang,
}) async {
  final wali = await identitasPengguna(session, {Peran.wali});
  await pastikanWaliSiswa(session, wali, idSiswa);
  final tujuan = StatusPersetujuan.values
      .where((s) => s.kode == status)
      .firstOrNull;
  if (tujuan == null) {
    throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: 'Status persetujuan tidak dikenal.',
    );
  }

  return session.db.transaction((t) async {
    await Siswa.db.findById(
      session,
      idSiswa,
      transaction: t,
      lockMode: LockMode.forUpdate,
    );
    final lama = await PersetujuanWali.db.findFirstRow(
      session,
      where: (p) => p.idSiswa.equals(idSiswa),
      transaction: t,
    );
    final baru = isiAtauLempar(
      ubahPersetujuanWali(
        lama: _keDomain(lama),
        status: tujuan,
        izinBerbagiTbm: izinBerbagiTbm,
        sekarang: sekarang,
      ),
    );
    final baris = (lama ?? PersetujuanWali(idSiswa: idSiswa)).copyWith(
      statusPersetujuan: baru.status.kode,
      izinBerbagiTbm: baru.izinBerbagiTbm,
      metodePersetujuan: baru.metode?.kode,
      waktuPersetujuan: baru.waktuPersetujuan,
      waktuIzinTbmDicabut: baru.waktuIzinTbmDicabut,
    );
    final tersimpan = lama == null
        ? await PersetujuanWali.db.insertRow(session, baris, transaction: t)
        : await PersetujuanWali.db.updateRow(session, baris, transaction: t);
    return PersetujuanSiswa(
      idSiswa: idSiswa,
      statusPersetujuan: tersimpan.statusPersetujuan,
      izinBerbagiTbm: tersimpan.izinBerbagiTbm,
      waktuPersetujuan: tersimpan.waktuPersetujuan,
    );
  });
}

/// Tanpa baris, siswa dianggap `MENUNGGU` tanpa izin TBM.
KeadaanPersetujuan _keDomain(PersetujuanWali? p) => p == null
    ? KeadaanPersetujuan.awal
    : KeadaanPersetujuan(
        status: StatusPersetujuan.dariKode(p.statusPersetujuan),
        izinBerbagiTbm: p.izinBerbagiTbm,
        metode: switch (p.metodePersetujuan) {
          null => null,
          final kode => MetodePersetujuan.dariKode(kode),
        },
        waktuPersetujuan: p.waktuPersetujuan,
        waktuIzinTbmDicabut: p.waktuIzinTbmDicabut,
      );

/// Siswa Binaan `AKTIF` untuk Relawan TBM, urut nama panggilan, hanya dengan
/// atribut minimal §5.9. Dibaca langsung dari DB, jadi pencabutan berlaku
/// pada query berikutnya.
Future<List<SiswaBinaan>> siswaBinaanTbm(Session session) async {
  await identitasPengguna(session, {Peran.relawanTbm});
  final berbagi = await PersetujuanWali.db.find(
    session,
    where: (p) =>
        p.statusPersetujuan.equals(StatusPersetujuan.disetujui.kode) &
        p.izinBerbagiTbm.equals(true),
  );
  if (berbagi.isEmpty) return const [];
  final siswa = await Siswa.db.find(
    session,
    where: (s) =>
        s.id.inSet({for (final p in berbagi) p.idSiswa}) &
        s.statusKeanggotaan.equals(StatusKeanggotaan.aktif.kode),
    orderBy: (s) => s.namaPanggilan,
  );
  if (siswa.isEmpty) return const [];

  final rombel = {
    for (final r in await Rombel.db.find(
      session,
      where: (r) => r.id.inSet({for (final s in siswa) s.idRombel}),
    ))
      r.id!: r.namaRombel,
  };
  final bab = await MateriBab.db.find(
    session,
    where: (b) => b.idLevel.inSet({for (final s in siswa) ?s.idLevelAktif}),
    orderBy: (b) => b.nomorUrutBab,
  );
  final statusBab = {
    for (final b in await StatusBabSiswa.db.find(
      session,
      where: (b) => b.idSiswa.inSet({for (final s in siswa) s.id!}),
    ))
      (b.idSiswa, b.idBab): b,
  };

  return [
    for (final s in siswa)
      SiswaBinaan(
        idSiswa: s.id!,
        namaPanggilan: s.namaPanggilan,
        namaRombel: rombel[s.idRombel]!,
        idLevelAktif: s.idLevelAktif,
        statusBelajar: s.statusBelajar,
        persentaseProgres: s.persentaseProgres,
        babBelumTuntas: [
          for (final b in bab)
            if (b.idLevel == s.idLevelAktif)
              // Bab tanpa baris status = belum pernah dikerjakan.
              if (statusBab[(s.id!, b.id!)] case final status
                  when status == null || !status.isTuntas)
                BabBelumTuntas(
                  idBab: b.id!,
                  kategoriKompetensi: b.kategoriKompetensi,
                  nomorUrutBab: b.nomorUrutBab,
                  judulBab: b.judulBab,
                  wajibUlangRemedial: status?.wajibUlangRemedial ?? false,
                ),
        ],
      ),
  ];
}
