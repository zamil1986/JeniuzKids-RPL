import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:http/http.dart' as http;
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';

const idBudi = 'a1111111-0000-4000-8000-000000000001';
const idSiti = 'a1111111-0000-4000-8000-000000000002';
const idAndi = 'a1111111-0000-4000-8000-000000000003';
const idSoalBeraudio = 'c1000000-0000-4000-8000-000000000001';
const idSoalTanpaAudio = 'c1000000-0000-4000-8000-000000000002';

/// Basis data di memori. Stream ditutup langsung agar uji widget tidak
/// menyisakan timer.
JeniuzKidsOfflineDb basisDataUji() {
  // Setiap basis data memori berdiri sendiri, jadi boleh lebih dari satu.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return JeniuzKidsOfflineDb(
    DatabaseConnection(
      NativeDatabase.memory(),
      closeStreamsSynchronously: true,
    ),
  );
}

ProfilAnakPerangkat profilBudi({String statusBelajar = 'BERLATIH'}) =>
    _profil(idBudi, 'Budi', 'Kelas I-A', 'LEVEL_1', statusBelajar);

ProfilAnakPerangkat profilSiti() =>
    _profil(idSiti, 'Siti', 'Kelas III-A', 'LEVEL_2', 'BERLATIH');

ProfilAnakPerangkat profilAndi() =>
    _profil(idAndi, 'Andi', 'Kelas I-A', null, 'BELUM_ASESMEN_AWAL');

ProfilAnakPerangkat _profil(
  String id,
  String nama,
  String rombel,
  String? level,
  String statusBelajar,
) =>
    ProfilAnakPerangkat(
      idSiswa: UuidValue.fromString(id),
      namaPanggilan: nama,
      namaRombel: rombel,
      idLevelAktif: level,
      statusBelajar: statusBelajar,
      persentaseProgres: 0,
      pinHash: 'ab',
      pinSalt: 'cd',
      statusPersetujuan: 'DISETUJUI',
      izinBerbagiTbm: true,
      statusBab: const [],
      ukuranPaketKb: level == null ? null : 1901,
    );

/// Paket Level 1 kecil: satu bab dengan dua soal, satu di antaranya beraudio.
PaketOffline paketLevel1() => PaketOffline(
      idLevel: 'LEVEL_1',
      bab: [
        BabPaket(
          id: UuidValue.fromString('b1000000-0000-4000-8000-000000000001'),
          kategoriKompetensi: 'LITERASI',
          nomorUrutBab: 1,
          judulBab: 'Huruf di Sawah',
          ambangLulusBab: 80,
          soal: [
            _soal(idSoalBeraudio, berkasAudio: 'audio-$idSoalBeraudio.mp3'),
            _soal(idSoalTanpaAudio),
          ],
        ),
      ],
    );

SoalPaket _soal(String id, {String? berkasAudio}) => SoalPaket(
      id: UuidValue.fromString(id),
      jenisKompetensiSoal: 'DEKODE_KATA',
      pertanyaanTeks: 'Huruf apa ini?',
      berkasAudio: berkasAudio,
      opsiA: 'a',
      opsiB: 'b',
      opsiC: 'c',
      kunciJawaban: 'B',
    );

/// Nama method dari permintaan RPC Serverpod (`<alamat>/<endpoint>/<method>`).
String methodRpc(http.Request req) => req.url.pathSegments.last;

/// Jawaban RPC Serverpod yang berhasil.
http.Response jawabRpc(Object? isi) => http.Response.bytes(
      utf8.encode(SerializationManager.encode(isi)),
      200,
    );
