import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Bab seed menurut nomor urut (1–10) di satu level.
Future<MateriBab> babSeed(
  Session session,
  int nomor, {
  String level = 'LEVEL_1',
}) async => (await MateriBab.db.findFirstRow(
  session,
  where: (b) => b.idLevel.equals(level) & b.nomorUrutBab.equals(nomor),
))!;

/// Satu percobaan di Antrean Tertunda HP, dikerjakan satu jam yang lalu bila
/// [waktu] tidak diisi.
PercobaanKirim percobaan(
  Siswa siswa,
  MateriBab bab,
  double skor, {
  DateTime? waktu,
  UuidValue? id,
}) => PercobaanKirim(
  idPercobaanLokal: id ?? const Uuid().v4obj(),
  idSiswa: siswa.id!,
  idBab: bab.id!,
  skorLatihan: skor,
  waktuKerjaAsli:
      waktu ?? DateTime.now().toUtc().subtract(const Duration(hours: 1)),
);

BatchLatihan batch(
  List<PercobaanKirim> antrean, {
  String idPerangkat = 'hp-uji',
}) => BatchLatihan(idPerangkat: idPerangkat, antreanPercobaan: antrean);

Future<List<RiwayatLatihan>> riwayat(
  Session session,
  Siswa siswa,
  MateriBab bab,
) => RiwayatLatihan.db.find(
  session,
  where: (r) => r.idSiswa.equals(siswa.id!) & r.idBab.equals(bab.id!),
  orderBy: (r) => r.skorLatihan,
);

extension BacaHasilSinkron on HasilSinkron {
  /// `(id percobaan, kode galat)` setiap penolakan, untuk dibandingkan.
  List<(UuidValue, String)> get penolakan => [
    for (final d in ditolak) (d.idPercobaanLokal, d.kode),
  ];

  RingkasanSiswa ringkasan(Siswa siswa) =>
      ringkasanSiswa.singleWhere((r) => r.idSiswa == siswa.id);

  StatusBabProfil statusBab(Siswa siswa, MateriBab bab) =>
      ringkasan(siswa).statusBab.singleWhere((s) => s.idBab == bab.id);
}
