import 'dart:typed_data';

import 'package:jeniuzkids_server/src/generated/protocol.dart';

/// Berkas MP3 semu sebesar [ukuran] byte; [tanda] membedakan isinya.
ByteData audioUji({int ukuran = 2048, int tanda = 0}) => ByteData.sublistView(
  Uint8List(ukuran)
    ..setAll(0, 'ID3'.codeUnits)
    ..[ukuran - 1] = tanda,
);

/// Berkas WebP semu.
ByteData gambarUji({int ukuran = 2048}) => ByteData.sublistView(
  Uint8List(ukuran)
    ..setAll(0, 'RIFF'.codeUnits)
    ..setAll(8, 'WEBP'.codeUnits),
);

IsianBab babUji({
  String level = 'LEVEL_2',
  String kompetensi = 'LITERASI',
  int nomor = 11,
  String? teksBacaan = 'Budi pergi ke sawah bersama Ayah.',
}) => IsianBab(
  idLevel: level,
  kategoriKompetensi: kompetensi,
  nomorUrutBab: nomor,
  judulBab: 'Budi ke Sawah',
  teksBacaan: teksBacaan,
);

IsianSoal soalUji({
  String peruntukan = 'LATIHAN_BAB',
  String jenis = 'PEMAHAMAN_ISI',
  String pertanyaan = 'Budi pergi ke mana?',
  String? audio,
}) => IsianSoal(
  peruntukanSoal: peruntukan,
  jenisKompetensiSoal: jenis,
  pertanyaanTeks: pertanyaan,
  kunciAudio: audio,
  opsiA: 'Sawah',
  opsiB: 'Pasar',
  opsiC: 'Sungai',
  kunciJawaban: 'A',
);

/// 10 soal latihan ([pemahamanIsi] di antaranya `PEMAHAMAN_ISI`) dan 2 soal
/// asesmen ulang.
List<IsianSoal> soalBabUji({int pemahamanIsi = 4, String? audio}) => [
  for (var i = 0; i < 10; i++)
    soalUji(
      jenis: i < pemahamanIsi ? 'PEMAHAMAN_ISI' : 'DEKODE_KATA',
      pertanyaan: 'Pertanyaan ${i + 1}',
      audio: audio,
    ),
  for (var i = 0; i < 2; i++)
    soalUji(
      peruntukan: 'ASESMEN_ULANG',
      pertanyaan: 'Asesmen ${i + 1}',
      audio: audio,
    ),
];
