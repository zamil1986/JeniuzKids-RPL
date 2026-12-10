import 'package:jeniuzkids_server/src/generated/protocol.dart';

/// Isian sah untuk siswa baru ke-[nomor]. Bawaannya menautkan akun wali seed
/// (`wali_slamet`), jadi tidak perlu bcrypt.
DataSiswaBaru dataSiswaBaru(
  int nomor, {
  String usernameWali = 'wali_slamet',
  String? namaWali,
  String? kataSandiWali,
}) => DataSiswaBaru(
  namaLengkap: 'Siswa Baru $nomor',
  namaPanggilan: 'Baru$nomor',
  nisnLokal: 'UJI-$nomor',
  tanggalLahir: DateTime.utc(2019, 5, 17),
  pin: '4321',
  usernameWali: usernameWali,
  namaWali: namaWali,
  kataSandiWali: kataSandiWali,
);
