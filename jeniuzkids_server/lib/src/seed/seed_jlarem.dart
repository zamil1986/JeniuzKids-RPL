/// Seed demo SD Negeri Jlarem 1 (PRD §10). Satu fungsi,
/// [pulihkanSeedJlarem], mengosongkan seluruh data lalu mengisinya ulang.
/// Fungsi yang sama dipakai `bin/seed.dart` dan `demo.resetDataDemo`.
///
/// Semua nama dan data fiktif. Konten bab dan soal berasal dari `konten/`
/// (DRAF buatan AI, `draf: true`).
library;

import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

import '../akun/akun.dart';
import '../akun/kata_sandi.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../konten/konten.dart';

/// Folder konten bawaan, relatif terhadap folder kerja server.
const folderKontenBawaan = 'konten';

/// Mengosongkan semua data aplikasi dan akun, lalu mengisi ulang seed
/// SD Negeri Jlarem 1. Idempoten: dua kali berturut-turut menghasilkan isi
/// yang sama (kecuali id acak, salt PIN, dan hash). Semua waktu dihitung
/// mundur dari [sekarang].
///
/// Melempar [StateError] bila konten di [folderKonten] tidak sah; dalam hal
/// itu data lama tidak tersentuh.
Future<void> pulihkanSeedJlarem(
  Session session, {
  required DateTime sekarang,
  String folderKonten = folderKontenBawaan,
}) async {
  final konten = bacaKonten(folderKonten);
  if (konten.masalah.isNotEmpty) {
    throw StateError(
      'Konten tidak sah:\n${konten.masalah.join('\n')}',
    );
  }

  // Hash dihitung sebelum transaksi dibuka: bcrypt dan PBKDF2 makan waktu.
  final hashAkun = await Future.wait([
    for (final a in _akunDemo) _hashAkun(a.sandi),
  ]);
  final siswa = _daftarSiswa();
  final pin = await _hashSemuaPin([for (final s in siswa) s.pin]);
  await _simpanAudio(session, folderKonten, konten.konten);

  await session.db.transaction((t) async {
    await _kosongkan(session, t);
    final seed = _Seed(session, t, sekarang);
    await seed.isiAkunDanRombel(hashAkun);
    await seed.isiKonten(folderKonten, konten.konten);
    await seed.isiSiswa(siswa, pin);
  });
}

/// Storage tempat berkas audio soal disimpan. Tidak publik: berkas sampai ke
/// HP lewat Paket Offline (`materiPaket.paketOffline`).
const storageAudio = 'private';

/// Kunci storage berkas audio konten; inilah isi `soal.url_audio_prompt`.
String kunciAudio(String pathKonten) => 'konten/$pathKonten';

/// Menyimpan setiap berkas audio konten ke [storageAudio]. Berjalan sebelum
/// transaksi seed karena storage memakai koneksinya sendiri. Kunci memuat
/// hash teks, jadi menimpa berkas lama aman dan seed tetap idempoten.
Future<void> _simpanAudio(
  Session session,
  String folder,
  KontenSeed konten,
) async {
  final path = {for (final s in konten.semuaSoal) ?s.audio};
  for (final a in path) {
    final isi = File(p.join(folder, a)).readAsBytesSync();
    await session.storage.storeFile(
      storageId: storageAudio,
      path: kunciAudio(a),
      byteData: ByteData.sublistView(isi),
      options: const StoreFileOptions(
        metadata: FileMetadata(contentType: 'audio/mpeg'),
      ),
    );
  }
}

Future<String> _hashAkun(String sandi) {
  isiAtauLempar(periksaKataSandi(sandi));
  return hashKataSandi(sandi);
}

/// Satu akun demo (PRD §10).
typedef _Akun = ({String username, String sandi, String nama, Peran peran});

const _guru = (
  username: 'guru_jlarem1',
  sandi: 'Guru123!',
  nama: 'Ibu Siti Aminah, S.Pd.',
  peran: Peran.guruKelas,
);
const _wali = (
  username: 'wali_slamet',
  sandi: 'Wali123!',
  nama: 'Pak Slamet Raharjo',
  peran: Peran.wali,
);
const _relawan = (
  username: 'relawan_tbm',
  sandi: 'Tbm1234!',
  nama: 'Kak Dimas Pratama',
  peran: Peran.relawanTbm,
);
const _kepsek = (
  username: 'kepsek_jlarem1',
  sandi: 'Kepsek123!',
  nama: 'Bapak H. Bambang Sutrisno, M.Pd.',
  peran: Peran.kepalaSekolah,
);
const _perangkat = (
  username: 'perangkat_3a',
  sandi: 'Kelas3A!',
  nama: 'Tablet Kelas III-A',
  peran: Peran.perangkatKelas,
);

/// Urutan ini juga urutan `hashAkun`.
const List<_Akun> _akunDemo = [_guru, _wali, _relawan, _kepsek, _perangkat];

/// Tabel yang dikosongkan. `level_pembelajaran` tidak ikut: tiga barisnya
/// tetap dan diisi migrasi. Tabel modul auth ikut agar token lama tidak
/// berlaku lagi.
const _tabelDikosongkan = [
  'jejak_perubahan',
  'riwayat_asesmen',
  'sesi_asesmen_ulang',
  'status_bab_siswa',
  'riwayat_latihan',
  'soal',
  'materi_bab',
  'persetujuan_wali',
  'siswa',
  'pengguna',
  'rombel',
  'login_gagal',
  'token_sesi_gagal',
  'serverpod_auth_core_user',
];

Future<void> _kosongkan(Session session, Transaction t) =>
    session.db.unsafeExecute(
      'TRUNCATE ${_tabelDikosongkan.map((n) => '"$n"').join(', ')} CASCADE',
      transaction: t,
    );

// ---------------------------------------------------------------------------
// Siswa

enum _Rombel { iA, iiiA }

/// Peran siswa di skenario demo. Siswa lain berstatus sederhana.
enum _Demo { andi, budi, siti, citra, lulus }

final class _SiswaSeed {
  const _SiswaSeed({
    required this.namaLengkap,
    required this.namaPanggilan,
    required this.rombel,
    required this.pin,
    this.level,
    this.demo,
    this.anakWaliDemo = false,
  });

  final String namaLengkap;
  final String namaPanggilan;
  final _Rombel rombel;
  final String pin;

  /// `null` = belum asesmen awal.
  final Level? level;
  final _Demo? demo;
  final bool anakWaliDemo;
}

/// Siswa Kelas I-A (selain Andi dan Budi). Lima pertama belum asesmen awal.
const _namaIA = [
  ('Agus Setiawan', 'Agus'),
  ('Bayu Pratama', 'Bayu'),
  ('Dewi Lestari', 'Dewi'),
  ('Eka Saputra', 'Eka'),
  ('Fajar Nugroho', 'Fajar'),
  ('Gita Rahayu', 'Gita'),
  ('Hadi Purnomo', 'Hadi'),
  ('Indah Permata', 'Indah'),
  ('Joko Susilo', 'Joko'),
  ('Kurnia Sari', 'Kurnia'),
  ('Lina Marlina', 'Lina'),
  ('Made Wirawan', 'Made'),
  ('Nanda Putri', 'Nanda'),
  ('Oki Firmansyah', 'Oki'),
  ('Putri Ayu', 'Putri'),
  ('Rizki Ramadhan', 'Rizki'),
  ('Sari Wulandari', 'Sari'),
  ('Teguh Santoso', 'Teguh'),
  ('Umi Kalsum', 'Umi'),
  ('Vina Anggraini', 'Vina'),
  ('Wahyu Hidayat', 'Wahyu'),
  ('Yoga Aditya', 'Yoga'),
  ('Zahra Aulia', 'Zahra'),
  ('Nur Halimah', 'Nur'),
  ('Bagas Kurniawan', 'Bagas'),
];

/// Siswa aktif Kelas III-A (selain Siti dan Citra), lintas Level 1–3.
const _namaIIIA = [
  ('Ahmad Fauzi', 'Fauzi'),
  ('Bella Safitri', 'Bella'),
  ('Candra Wijaya', 'Candra'),
  ('Doni Prasetyo', 'Doni'),
  ('Elsa Febriani', 'Elsa'),
  ('Farhan Maulana', 'Farhan'),
  ('Galih Ramadhani', 'Galih'),
  ('Hana Pertiwi', 'Hana'),
  ('Ilham Akbar', 'Ilham'),
  ('Jihan Salsabila', 'Jihan'),
  ('Kevin Saputra', 'Kevin'),
  ('Laila Nurjanah', 'Laila'),
  ('Miftah Huda', 'Miftah'),
  ('Nisa Rahmawati', 'Nisa'),
  ('Oscar Pradana', 'Oscar'),
  ('Puspita Dewi', 'Puspita'),
  ('Raka Firdaus', 'Raka'),
  ('Salsa Amelia', 'Salsa'),
  ('Tegar Wibowo', 'Tegar'),
  ('Ulfa Maharani', 'Ulfa'),
  ('Vino Hermawan', 'Vino'),
  ('Wulan Sari', 'Wulan'),
  ('Yusuf Hakim', 'Yusuf'),
  ('Zaki Mubarok', 'Zaki'),
];

List<_SiswaSeed> _daftarSiswa() {
  // PIN contoh siswa selain siswa demo: tetap, agar seed bisa diulang.
  var nomorPin = 2000;
  String pinBerikutnya() => '${nomorPin += 7}';
  return [
    const _SiswaSeed(
      namaLengkap: 'Andi Kurniawan',
      namaPanggilan: 'Andi',
      rombel: _Rombel.iA,
      pin: '1111',
      demo: _Demo.andi,
    ),
    const _SiswaSeed(
      namaLengkap: 'Budi Raharjo',
      namaPanggilan: 'Budi',
      rombel: _Rombel.iA,
      pin: '1234',
      level: Level.level1,
      demo: _Demo.budi,
      anakWaliDemo: true,
    ),
    for (final (i, (lengkap, panggilan)) in _namaIA.indexed)
      _SiswaSeed(
        namaLengkap: lengkap,
        namaPanggilan: panggilan,
        rombel: _Rombel.iA,
        pin: pinBerikutnya(),
        level: i < 5 ? null : Level.level1,
      ),
    const _SiswaSeed(
      namaLengkap: 'Siti Fatimah Raharjo',
      namaPanggilan: 'Siti',
      rombel: _Rombel.iiiA,
      pin: '5678',
      level: Level.level2,
      demo: _Demo.siti,
      anakWaliDemo: true,
    ),
    const _SiswaSeed(
      namaLengkap: 'Citra Lestari',
      namaPanggilan: 'Citra',
      rombel: _Rombel.iiiA,
      pin: '9999',
      level: Level.level1,
      demo: _Demo.citra,
    ),
    for (final (i, (lengkap, panggilan)) in _namaIIIA.indexed)
      _SiswaSeed(
        namaLengkap: lengkap,
        namaPanggilan: panggilan,
        rombel: _Rombel.iiiA,
        pin: pinBerikutnya(),
        level: Level.values[i % Level.values.length],
      ),
    _SiswaSeed(
      namaLengkap: 'Rina Kartika',
      namaPanggilan: 'Rina',
      rombel: _Rombel.iiiA,
      pin: pinBerikutnya(),
      level: Level.level3,
      demo: _Demo.lulus,
    ),
  ];
}

typedef _Pin = ({String salt, String hash});

/// Salt acak per siswa dibuat di sini (domain tidak menyentuh sumber acak);
/// PBKDF2 dijalankan di isolate lain.
Future<List<_Pin>> _hashSemuaPin(List<String> daftarPin) {
  final acak = Random.secure();
  final salt = [
    for (final _ in daftarPin)
      List.generate(
        16,
        (_) => acak.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join(),
  ];
  return Isolate.run(
    () => [
      for (var i = 0; i < daftarPin.length; i++)
        (salt: salt[i], hash: hashPin(pin: daftarPin[i], saltHex: salt[i])),
    ],
  );
}

// ---------------------------------------------------------------------------
// Skenario latihan dan asesmen siswa demo

/// Satu percobaan latihan: nomor bab, skor, dan berapa hari sebelum seed.
typedef _Percobaan = (int bab, double skor, int hariLalu);

/// Budi: Bab 1–8 tuntas, Bab 10 dicoba belum tuntas, Bab 9 belum dicoba di
/// server (percobaannya masih tertunda di HP demo) → 80,00, `BERLATIH`.
const List<_Percobaan> _latihanBudi = [
  (1, 90, 30),
  (2, 60, 28),
  (2, 80, 27),
  (3, 100, 25),
  (4, 90, 22),
  (5, 80, 20),
  (6, 90, 16),
  (7, 100, 12),
  (8, 80, 8),
  (10, 50, 4),
];

/// Citra: semua bab pernah tuntas di latihan sebelum asesmen ulang ketiga.
const List<_Percobaan> _latihanCitraSebelumAsesmen = [
  (1, 90, 60),
  (2, 80, 58),
  (3, 90, 56),
  (4, 80, 54),
  (5, 100, 52),
  (6, 90, 50),
  (7, 80, 48),
  (8, 90, 46),
  (9, 100, 44),
  (10, 80, 42),
];

/// Asesmen ulang ketiga Citra yang gagal, beberapa hari sebelum seed.
const _hariAsesmenCitra = 7;
const _gagalBeruntunCitra = 3;
const Map<int, double> _skorAsesmenCitra = {
  1: 100,
  2: 100,
  3: 100,
  4: 33.33,
  5: 100,
  6: 100,
  7: 100,
  8: 100,
  9: 100,
  10: 66.67,
};

/// Latihan Bab 4 sesudah remedial, belum tuntas → remedial tetap.
const List<_Percobaan> _latihanCitraSesudahAsesmen = [(4, 60, 3)];

// ---------------------------------------------------------------------------

final class _Seed {
  _Seed(this.session, this.t, this.sekarang);

  final Session session;
  final Transaction t;
  final DateTime sekarang;

  late final Pengguna guru;
  late final Pengguna wali;
  late final Map<_Rombel, Rombel> rombel;

  /// Bab Level 1 menurut nomor urut, beserta ambang lulusnya.
  final babLevel1 = <int, MateriBab>{};

  DateTime _hariLalu(int hari) => sekarang.subtract(Duration(days: hari));

  Future<Pengguna> _akun(_Akun a, String hash, {UuidValue? idRombel}) =>
      simpanAkun(
        session,
        t,
        namaLengkap: a.nama,
        username: a.username,
        hashKataSandi: hash,
        peran: a.peran,
        idRombelPerangkat: idRombel,
      );

  Future<void> isiAkunDanRombel(List<String> hash) async {
    String hashDari(_Akun a) => hash[_akunDemo.indexOf(a)];
    guru = await _akun(_guru, hashDari(_guru));
    wali = await _akun(_wali, hashDari(_wali));
    await _akun(_relawan, hashDari(_relawan));
    await _akun(_kepsek, hashDari(_kepsek));

    final tahunAjaran = _tahunAjaran(sekarang);
    Future<Rombel> buat(String nama, int tingkat) => Rombel.db.insertRow(
      session,
      Rombel(
        namaRombel: nama,
        tingkatKelas: tingkat,
        tahunAjaran: tahunAjaran,
        kuotaMaksimal: kuotaRombelMaksimal,
        idGuruWali: guru.id!,
      ),
      transaction: t,
    );
    rombel = {
      _Rombel.iA: await buat('Kelas I-A', 1),
      _Rombel.iiiA: await buat('Kelas III-A', 3),
    };
    await _akun(
      _perangkat,
      hashDari(_perangkat),
      idRombel: rombel[_Rombel.iiiA]!.id,
    );
  }

  Future<void> isiKonten(String folder, KontenSeed konten) async {
    for (final b in konten.bab) {
      final bab = await MateriBab.db.insertRow(
        session,
        MateriBab(
          idLevel: b.level.kode,
          kategoriKompetensi: b.kompetensi.kode,
          nomorUrutBab: b.nomorUrut,
          judulBab: b.judul,
          teksBacaan: b.teksBacaan,
          ambangLulusBab: b.ambangLulus,
          ukuranPaketKb: ukuranPaketBabKb(folder, b),
        ),
        transaction: t,
      );
      if (b.level == Level.level1) babLevel1[b.nomorUrut] = bab;
      await Soal.db.insert(session, [
        for (final s in b.soalLatihan) _soal(s, 'LATIHAN_BAB', bab.id),
        for (final s in b.soalAsesmenUlang) _soal(s, 'ASESMEN_ULANG', bab.id),
      ], transaction: t);
    }
    await Soal.db.insert(session, [
      for (final s in konten.diagnostik) _soal(s, 'ASESMEN_AWAL', null),
    ], transaction: t);
  }

  /// `url_audio_prompt` berisi kunci [storageAudio], bukan URL publik.
  Soal _soal(SoalKonten s, String peruntukan, UuidValue? idBab) => Soal(
    idBab: idBab,
    peruntukanSoal: peruntukan,
    jenisKompetensiSoal: s.jenis.kode,
    pertanyaanTeks: s.pertanyaan,
    teksAudioPrompt: s.teksAudioPrompt,
    urlAudioPrompt: s.audio == null ? null : kunciAudio(s.audio!),
    opsiA: s.opsiA,
    opsiB: s.opsiB,
    opsiC: s.opsiC,
    kunciJawaban: s.kunci,
  );

  Future<void> isiSiswa(List<_SiswaSeed> daftar, List<_Pin> pin) async {
    final statusRombel = {
      for (final r in _Rombel.values) r: <StatusKeanggotaan>[],
    };
    for (final (i, s) in daftar.indexed) {
      isiAtauLempar(periksaKuotaRombel(statusRombel[s.rombel]!));
      statusRombel[s.rombel]!.add(StatusKeanggotaan.aktif);

      final status = s.level == null
          ? StatusBelajar.belumAsesmenAwal
          : isiAtauLempar(sahkanAsesmenAwal(StatusBelajar.belumAsesmenAwal));
      final siswa = await Siswa.db.insertRow(
        session,
        Siswa(
          nisnLokal: 'JLR1-${(i + 1).toString().padLeft(4, '0')}',
          namaLengkap: s.namaLengkap,
          namaPanggilan: s.namaPanggilan,
          tanggalLahir: _tanggalLahir(s.rombel, i),
          pinHash: pin[i].hash,
          pinSalt: pin[i].salt,
          idRombel: rombel[s.rombel]!.id!,
          idWali: s.anakWaliDemo ? wali.id : null,
          idLevelAktif: s.level?.kode,
          statusBelajar: status.kode,
        ),
        transaction: t,
      );
      await _persetujuan(siswa, s.demo);
      switch (s.demo) {
        case _Demo.budi:
          await _budi(siswa);
        case _Demo.citra:
          await _citra(siswa);
        case _Demo.lulus:
          await _lulus(siswa, statusRombel[s.rombel]!);
        case _Demo.andi || _Demo.siti || null:
          break;
      }
    }
  }

  /// Budi, Siti: persetujuan digital Pak Slamet; hanya Budi yang berbagi ke
  /// TBM. Citra: form fisik, berbagi ke TBM. Lainnya masih menunggu.
  Future<void> _persetujuan(Siswa siswa, _Demo? demo) {
    final disetujui =
        demo == _Demo.budi || demo == _Demo.siti || demo == _Demo.citra;
    return PersetujuanWali.db.insertRow(
      session,
      PersetujuanWali(
        idSiswa: siswa.id!,
        statusPersetujuan:
            (disetujui
                    ? StatusPersetujuan.disetujui
                    : StatusPersetujuan.menunggu)
                .kode,
        izinBerbagiTbm: demo == _Demo.budi || demo == _Demo.citra,
        metodePersetujuan: switch (demo) {
          _Demo.budi || _Demo.siti => 'CONSENT_DIGITAL_WALI',
          _Demo.citra => 'UNGGAHAN_FORM_FISIK',
          _ => null,
        },
        waktuPersetujuan: disetujui ? _hariLalu(90) : null,
      ),
      transaction: t,
    );
  }

  Future<void> _budi(Siswa siswa) async {
    final statusBab = await _latihan(siswa, _latihanBudi, wali.id, {});
    await _simpanStatus(siswa, statusBab, StatusBelajar.berlatih);
  }

  Future<void> _citra(Siswa siswa) async {
    var statusBab = await _latihan(
      siswa,
      _latihanCitraSebelumAsesmen,
      null,
      {},
    );
    final siap = hitungUlangStatusBelajar(
      StatusBelajar.berlatih,
      statusBab.values,
      jumlahBabLevelAktif: babLevel1.length,
    );
    final waktuAsesmen = _hariLalu(_hariAsesmenCitra);
    statusBab = {
      for (final MapEntry(key: nomor, value: lama) in statusBab.entries)
        nomor: terapkanSkorAsesmenUlangGagal(
          lama,
          skor: _skorAsesmenCitra[nomor]!,
          waktuPengesahan: waktuAsesmen,
          ambangLulusBab: babLevel1[nomor]!.ambangLulusBab,
        ),
    };
    final remedial = isiAtauLempar(asesmenUlangGagal(siap));
    statusBab = await _latihan(
      siswa,
      _latihanCitraSesudahAsesmen,
      null,
      statusBab,
    );
    await _simpanStatus(
      siswa,
      statusBab,
      remedial,
      gagalBeruntun: _gagalBeruntunCitra,
    );
  }

  /// Menyisipkan riwayat latihan (append-only) dan menerapkan setiap
  /// percobaan ke status bab, urut menurut waktu kerja.
  Future<Map<int, StatusBab>> _latihan(
    Siswa siswa,
    List<_Percobaan> daftar,
    UuidValue? idPendamping,
    Map<int, StatusBab> statusBab,
  ) async {
    final hasil = {
      for (final nomor in babLevel1.keys)
        nomor: statusBab[nomor] ?? StatusBab.awal,
    };
    final urut = [...daftar]..sort((a, b) => b.$3 - a.$3);
    final riwayat = <RiwayatLatihan>[];
    for (final (nomor, skor, hariLalu) in urut) {
      final bab = babLevel1[nomor]!;
      final waktu = _hariLalu(hariLalu);
      hasil[nomor] = terapkanPercobaanLatihan(
        hasil[nomor]!,
        skor: skor,
        waktuKerjaAsli: waktu,
        ambangLulusBab: bab.ambangLulusBab,
      );
      riwayat.add(
        RiwayatLatihan(
          idPercobaanLokal: const Uuid().v4obj(),
          idSiswa: siswa.id!,
          idBab: bab.id!,
          idPendamping: idPendamping,
          idPerangkat: idPendamping == null ? 'hp-tbm-demo' : 'hp-wali-demo',
          skorLatihan: skor,
          isTuntas: percobaanTuntas(
            skor: skor,
            ambangLulusBab: bab.ambangLulusBab,
          ),
          waktuKerjaAsli: waktu,
          waktuSinkronServer: waktu.add(const Duration(hours: 2)),
        ),
      );
    }
    await RiwayatLatihan.db.insert(session, riwayat, transaction: t);
    return hasil;
  }

  /// Menyimpan status bab yang pernah disentuh, lalu status belajar dan
  /// Progres Level hasil hitung ulang domain.
  Future<void> _simpanStatus(
    Siswa siswa,
    Map<int, StatusBab> statusBab,
    StatusBelajar sekarangStatus, {
    int gagalBeruntun = 0,
  }) async {
    await StatusBabSiswa.db.insert(session, [
      for (final MapEntry(key: nomor, value: s) in statusBab.entries)
        if (s != StatusBab.awal)
          StatusBabSiswa(
            idSiswa: siswa.id!,
            idBab: babLevel1[nomor]!.id!,
            skorBab: s.skorBab,
            skorAsesmenTerakhir: s.skorAsesmenTerakhir,
            isTuntas: s.isTuntas,
            sumberTuntas: s.sumberTuntas?.kode,
            wajibUlangRemedial: s.wajibUlangRemedial,
            waktuRemedialDitetapkan: s.waktuRemedialDitetapkan,
            diperbaruiPada: sekarang,
          ),
    ], transaction: t);
    final status = hitungUlangStatusBelajar(
      sekarangStatus,
      statusBab.values,
      jumlahBabLevelAktif: babLevel1.length,
    );
    await Siswa.db.updateRow(
      session,
      siswa.copyWith(
        statusBelajar: status.kode,
        persentaseProgres: progresLevel(
          jumlahBabTuntas: statusBab.values.where((s) => s.isTuntas).length,
          jumlahBab: babLevel1.length,
        ),
        jumlahGagalAsesmenBeruntun: gagalBeruntun,
        perluPendampinganKhusus: perluPendampinganKhusus(
          gagalBeruntun: gagalBeruntun,
        ),
      ),
      transaction: t,
    );
  }

  /// Rina: lulus fase di Level 3, lalu ditandai `LULUS` oleh guru kelas
  /// dengan satu Jejak Perubahan (contoh untuk demo anonimisasi).
  Future<void> _lulus(
    Siswa siswa,
    List<StatusKeanggotaan> statusRombel,
  ) async {
    final lulusFase = isiAtauLempar(
      asesmenUlangLulus(
        StatusBelajar.siapAsesmenUlang,
        levelAktif: Level.level3,
      ),
    );
    isiAtauLempar(
      periksaUbahStatusKeanggotaan(
        pelaku: Peran.guruKelas,
        jenis: JenisPerubahan.lulus,
        statusSekarang: StatusKeanggotaan.aktif,
        sudahDianonimkan: false,
        statusSiswaRombel: statusRombel,
      ),
    );
    statusRombel[statusRombel.length - 1] = StatusKeanggotaan.lulus;
    await Siswa.db.updateRow(
      session,
      siswa.copyWith(
        idLevelAktif: lulusFase.levelAktif.kode,
        statusBelajar: lulusFase.status.kode,
        statusKeanggotaan: StatusKeanggotaan.lulus.kode,
      ),
      transaction: t,
    );
    await JejakPerubahan.db.insertRow(
      session,
      JejakPerubahan(
        idSiswa: siswa.id!,
        jenisPerubahan: JenisPerubahan.lulus.kode,
        idPenggunaPelaku: guru.id!,
        waktu: _hariLalu(14),
      ),
      transaction: t,
    );
  }

  /// Tanggal lahir fiktif: Kelas I-A lahir 2019, Kelas III-A lahir 2017.
  DateTime _tanggalLahir(_Rombel r, int i) => DateTime.utc(
    r == _Rombel.iA ? 2019 : 2017,
    1 + i % 12,
    1 + (i * 3) % 28,
  );
}

/// Tahun ajaran berjalan; tahun ajaran baru mulai Juli.
String _tahunAjaran(DateTime t) {
  final awal = t.month >= 7 ? t.year : t.year - 1;
  return '$awal/${awal + 1}';
}
