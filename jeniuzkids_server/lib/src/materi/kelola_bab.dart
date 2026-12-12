/// Kelola Bab & Soal oleh Guru Kelas (PRD §5.13, §8; REQ-F03). Aturan susunan
/// soal, media, dan ukuran paket berasal dari `jeniuzkids_domain`; di sini
/// hanya otorisasi, penyimpanan, dan pengukuran berkas.
///
/// Bab berlaku untuk semua rombel, jadi setiap Guru Kelas boleh mengubahnya.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../konten/konten.dart';
import '../rombel/isian.dart';
import '../seed/seed_jlarem.dart' show storageAudio;

const _peranGuru = {Peran.guruKelas};

/// Awalan kunci storage yang boleh dipasang di soal: berkas seed dan berkas
/// unggahan guru. Berkas lain di storage privat tidak boleh dirujuk.
const _awalanKunci = ['konten/', _folderUnggahan];
const _folderUnggahan = 'materi/';

/// `materiPaket.daftarBab`: semua bab, urut level lalu nomor.
Future<List<RingkasanBab>> daftarBab(Session session) async {
  await identitasPengguna(session, _peranGuru);
  final bab = await MateriBab.db.find(
    session,
    orderByList: (b) => [
      b.idLevel.asc(),
      b.nomorUrutBab.asc(),
      b.kategoriKompetensi.asc(),
    ],
  );
  return [
    for (final b in bab)
      RingkasanBab(
        id: b.id!,
        idLevel: b.idLevel,
        kategoriKompetensi: b.kategoriKompetensi,
        nomorUrutBab: b.nomorUrutBab,
        judulBab: b.judulBab,
        ukuranPaketKb: b.ukuranPaketKb,
      ),
  ];
}

/// `materiPaket.detailBab`: bab [idBab] dengan semua soal dan kuncinya.
Future<BabLengkap> detailBab(
  Session session, {
  required UuidValue idBab,
}) async {
  await identitasPengguna(session, _peranGuru);
  final bab = await MateriBab.db.findById(session, idBab);
  if (bab == null) throw galatDari(KodeGalat.tidakBerhak);
  return _keBabLengkap(bab, await _soalBab(session, idBab));
}

/// `materiPaket.unggahBerkasSoal`: menyimpan satu rekaman suara atau gambar
/// dan mengembalikan kunci storage-nya untuk `IsianSoal`. Kunci berasal dari
/// isi berkas, jadi mengunggah berkas yang sama dua kali tidak menggandakan.
Future<String> unggahBerkasSoal(
  Session session, {
  required String jenis,
  required ByteData isi,
}) async {
  await identitasPengguna(session, _peranGuru);
  final jenisBerkas = _jenisBerkas(jenis);
  final byte = Uint8List.sublistView(isi);
  final format = switch (periksaBerkasSoal(jenisBerkas, byte)) {
    Berhasil(:final isi) => isi,
    Gagal(kode: KodeGalat.masukanTidakSah) => throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: switch (jenisBerkas) {
        JenisBerkasSoal.audio =>
          'Rekaman suara harus berupa berkas MP3 atau Opus.',
        JenisBerkasSoal.ilustrasi => 'Gambar harus berupa berkas WebP.',
      },
    ),
    Gagal(:final kode) => throw galatDari(kode),
  };
  final kunci = '$_folderUnggahan${sha256.convert(byte)}.${format.ekstensi}';
  await session.storage.storeFile(
    storageId: storageAudio,
    path: kunci,
    byteData: isi,
    options: StoreFileOptions(
      metadata: FileMetadata(contentType: format.mime),
    ),
  );
  return kunci;
}

/// `materiPaket.berkasSoal`: isi berkas materi [kunci], untuk didengar atau
/// dilihat guru di formulir soal, juga sebelum soalnya disimpan. Berkas di
/// luar folder materi atau yang tidak ada → 403.
Future<ByteData> berkasSoal(Session session, {required String kunci}) async {
  await identitasPengguna(session, _peranGuru);
  if (!_awalanKunci.any(kunci.startsWith)) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  try {
    return await session.storage.retrieveFile(
      storageId: storageAudio,
      path: kunci,
    );
  } on CloudStorageFileNotFoundException {
    throw galatDari(KodeGalat.tidakBerhak);
  }
}

/// `materiPaket.simpanBab`: membuat atau mengganti satu bab bersama SEMUA
/// soalnya dalam satu transaksi. Soal lama yang tidak ada di [soal] dihapus.
/// Bab yang tidak lolos §5.13 ditolak utuh (422).
Future<BabLengkap> simpanBab(
  Session session, {
  required IsianBab bab,
  required List<IsianSoal> soal,
}) async {
  await identitasPengguna(session, _peranGuru);
  final ukuranBerkas = await _ukuranBerkas(session, soal);

  return denganGalatUnik(
    () => session.db.transaction((t) async {
      final idBab = bab.id;
      if (idBab == null) {
        final sah = _periksa(bab, soal, ukuranBerkas);
        final baru = await MateriBab.db.insertRow(
          session,
          sah.bab,
          transaction: t,
        );
        return _keBabLengkap(
          baru,
          await _simpanSoal(session, t, baru.id!, sah.soal, const {}),
        );
      }

      final lama = await _kunciBab(session, t, idBab);
      final idLama = {
        for (final s in await _soalBab(session, idBab, t)) s.id!,
      };
      final sah = _periksa(
        bab,
        soal,
        ukuranBerkas,
        ambangLulus: lama.ambangLulusBab,
      );
      if (sah.bab.idLevel != lama.idLevel &&
          await _sudahDikerjakan(session, t, idBab)) {
        throw galatDari(
          KodeGalat.masukanTidakSah,
          pesan:
              'Bab ini sudah dikerjakan siswa, jadi levelnya tidak bisa '
              'diganti. Buat bab baru di level yang dituju.',
        );
      }
      final tersimpan = await MateriBab.db.updateRow(
        session,
        sah.bab,
        transaction: t,
      );
      return _keBabLengkap(
        tersimpan,
        await _simpanSoal(session, t, idBab, sah.soal, idLama),
      );
    }),
  );
}

/// `materiPaket.simpanSoal`: mengubah satu soal yang sudah ada, lalu
/// memeriksa ulang seluruh bab dan menghitung ulang ukuran paketnya.
Future<BabLengkap> simpanSoal(
  Session session, {
  required IsianSoal soal,
}) async {
  await identitasPengguna(session, _peranGuru);
  final idSoal = soal.id;
  final idBab = idSoal == null
      ? null
      : (await Soal.db.findById(session, idSoal))?.idBab;
  if (idBab == null) throw galatDari(KodeGalat.tidakBerhak);

  List<IsianSoal> gantikan(List<Soal> tersimpan) => [
    for (final s in tersimpan)
      if (s.id == idSoal) soal else _keIsianSoal(s),
  ];
  // Storage memakai koneksinya sendiri, jadi ukuran berkas dibaca sebelum
  // transaksi. Isi sebuah kunci tidak pernah berubah.
  final ukuranBerkas = await _ukuranBerkas(
    session,
    gantikan(await _soalBab(session, idBab)),
  );

  return session.db.transaction((t) async {
    final bab = await _kunciBab(session, t, idBab);
    final tersimpan = await _soalBab(session, idBab, t);
    if (tersimpan.every((s) => s.id != idSoal)) {
      throw galatDari(KodeGalat.tidakBerhak);
    }
    final sah = _periksa(
      _keIsianBab(bab),
      gantikan(tersimpan),
      ukuranBerkas,
      ambangLulus: bab.ambangLulusBab,
    );
    await Soal.db.updateRow(
      session,
      sah.soal.singleWhere((s) => s.id == idSoal).copyWith(idBab: idBab),
      transaction: t,
    );
    final babBaru = await MateriBab.db.updateRow(
      session,
      sah.bab,
      transaction: t,
    );
    return _keBabLengkap(babBaru, sah.soal);
  });
}

// ---------------------------------------------------------------------------
// Pemeriksaan

/// Baris siap simpan dari isian guru, atau 422 dengan pesan yang menyebut
/// soal mana yang salah. `idBab` soal belum terisi.
({MateriBab bab, List<Soal> soal}) _periksa(
  IsianBab bab,
  List<IsianSoal> soal,
  Map<String, int> ukuranBerkas, {
  double ambangLulus = _ambangLulusBawaan,
}) {
  final level = _darikode(Level.dariKode, bab.idLevel, 'Pilih level bab.');
  final kompetensi = _darikode(
    Kompetensi.dariKode,
    bab.kategoriKompetensi,
    'Pilih kompetensi bab.',
  );
  if (bab.nomorUrutBab < 1) {
    throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: 'Nomor bab paling kecil 1.',
    );
  }
  final judul = _teks(
    bab.judulBab,
    'Judul bab',
    panjangMaks: panjangMaksJudulBab,
  );
  final teksBacaan = _teksOpsional(bab.teksBacaan, 'Teks bacaan');

  final barisSoal = <Soal>[];
  final konten = {
    for (final u in PeruntukanSoal.values) u: <SoalKonten>[],
  };
  for (final s in soal) {
    final untuk = _darikode(
      PeruntukanSoal.dariKode,
      s.peruntukanSoal,
      'Ada soal yang belum jelas untuk latihan atau asesmen ulang.',
    );
    if (untuk == PeruntukanSoal.asesmenAwal) {
      throw galatDari(
        KodeGalat.masukanTidakSah,
        pesan: 'Soal asesmen awal tidak bisa disimpan di dalam bab.',
      );
    }
    final nomor = konten[untuk]!.length + 1;
    final nama = untuk == PeruntukanSoal.latihanBab
        ? 'Soal latihan nomor $nomor'
        : 'Soal asesmen ulang nomor $nomor';
    final (baris, isi) = _periksaSoal(s, nama, untuk);
    barisSoal.add(baris);
    konten[untuk]!.add(isi);
  }
  final isiBab = BabKonten(
    berkas: '',
    level: level,
    kompetensi: kompetensi,
    nomorUrut: bab.nomorUrutBab,
    judul: judul,
    teksBacaan: teksBacaan,
    ambangLulus: ambangLulus,
    soalLatihan: konten[PeruntukanSoal.latihanBab]!,
    soalAsesmenUlang: konten[PeruntukanSoal.asesmenUlang]!,
  );
  isiAtauLempar(
    periksaSoalBab(
      kompetensi: kompetensi,
      jenisSoalLatihan: [for (final s in isiBab.soalLatihan) s.jenis],
      jumlahSoalAsesmenUlang: isiBab.soalAsesmenUlang.length,
    ),
  );

  final audio = <int>[];
  final gambar = <int>[];
  void periksaMedia(String nama, List<SoalKonten> daftar) {
    for (final (i, s) in daftar.indexed) {
      final lokasi = '$nama nomor ${i + 1}';
      final ukuranAudio = _ukuran(
        s.audio,
        JenisBerkasSoal.audio,
        ukuranBerkas,
        lokasi,
      );
      final ukuranGambar = _ukuran(
        s.ilustrasi,
        JenisBerkasSoal.ilustrasi,
        ukuranBerkas,
        lokasi,
      );
      final hasil = periksaMediaSoal(
        level: level,
        ukuranAudioByte: ukuranAudio,
        ukuranGambarByte: ukuranGambar,
      );
      if (hasil case Gagal(:final kode)) {
        throw galatDari(kode, pesan: '$lokasi: ${galatDari(kode).pesan}');
      }
      audio.addAll([?ukuranAudio]);
      gambar.addAll([?ukuranGambar]);
    }
  }

  periksaMedia('Soal latihan', isiBab.soalLatihan);
  periksaMedia('Soal asesmen ulang', isiBab.soalAsesmenUlang);
  final ukuranJson = ukuranJsonPaketByte(isiBab);
  isiAtauLempar(
    periksaUkuranPaket(
      ukuranJsonByte: ukuranJson,
      ukuranGambarByte: gambar,
      ukuranAudioByte: audio,
    ),
  );

  return (
    bab: MateriBab(
      id: bab.id,
      idLevel: level.kode,
      kategoriKompetensi: kompetensi.kode,
      nomorUrutBab: bab.nomorUrutBab,
      judulBab: judul,
      teksBacaan: teksBacaan,
      ambangLulusBab: ambangLulus,
      ukuranPaketKb: totalPaketKb(ukuranJson, [...audio, ...gambar]),
    ),
    soal: barisSoal,
  );
}

/// Bawaan `materi_bab.ambang_lulus_bab` (PRD §7).
const _ambangLulusBawaan = 80.0;

(Soal, SoalKonten) _periksaSoal(
  IsianSoal s,
  String nama,
  PeruntukanSoal untuk,
) {
  final jenis = _darikode(
    JenisKompetensiSoal.dariKode,
    s.jenisKompetensiSoal,
    '$nama: pilih jenis soalnya.',
  );
  final pertanyaan = _teks(s.pertanyaanTeks, '$nama: pertanyaan');
  final teksAudio = _teksOpsional(
    s.teksAudioPrompt,
    '$nama: teks yang dibacakan',
  );
  String opsi(String teks, String huruf) =>
      _teks(teks, '$nama: pilihan $huruf', panjangMaks: panjangMaksOpsi);
  final a = opsi(s.opsiA, 'A');
  final b = opsi(s.opsiB, 'B');
  final c = opsi(s.opsiC, 'C');
  isianSah(
    periksaOpsiBerbeda(a, b, c),
    '$nama: ketiga pilihan jawaban harus berbeda.',
  );
  if (!daftarKunciJawaban.contains(s.kunciJawaban)) {
    throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: '$nama: pilih jawaban yang benar.',
    );
  }
  return (
    Soal(
      id: s.id,
      peruntukanSoal: untuk.kode,
      jenisKompetensiSoal: jenis.kode,
      pertanyaanTeks: pertanyaan,
      teksAudioPrompt: teksAudio,
      urlAudioPrompt: s.kunciAudio,
      urlIlustrasi: s.kunciIlustrasi,
      opsiA: a,
      opsiB: b,
      opsiC: c,
      kunciJawaban: s.kunciJawaban,
    ),
    SoalKonten(
      jenis: jenis,
      pertanyaan: pertanyaan,
      teksAudioPrompt: teksAudio ?? '',
      opsiA: a,
      opsiB: b,
      opsiC: c,
      kunci: s.kunciJawaban,
      audio: s.kunciAudio,
      ilustrasi: s.kunciIlustrasi,
    ),
  );
}

T _darikode<T>(T Function(String) dariKode, String kode, String pesan) {
  try {
    return dariKode(kode);
  } on ArgumentError {
    throw galatDari(KodeGalat.masukanTidakSah, pesan: pesan);
  }
}

/// Teks wajib tanpa istilah klinis (PRD §5.12 berlaku untuk semua teks bebas
/// guru).
String _teks(String teks, String nama, {int? panjangMaks}) {
  final rapi = isianSah(
    rapikanTeksWajib(teks, panjangMaks: panjangMaks),
    panjangMaks == null
        ? '$nama belum diisi.'
        : '$nama wajib diisi, paling panjang $panjangMaks huruf.',
  );
  isianSah(
    periksaIstilahKlinis(rapi),
    '$nama memuat istilah diagnosis. Ganti dengan kata lain.',
  );
  return rapi;
}

String? _teksOpsional(String? teks, String nama) =>
    teks == null || teks.trim().isEmpty ? null : _teks(teks, nama);

JenisBerkasSoal _jenisBerkas(String kode) => _darikode(
  JenisBerkasSoal.dariKode,
  kode,
  'Jenis berkas tidak dikenal.',
);

// ---------------------------------------------------------------------------
// Berkas

/// Ukuran byte semua berkas yang dirujuk [soal], per kunci storage. Kunci
/// yang tidak boleh dirujuk atau berkasnya tidak ada tidak masuk hasil.
Future<Map<String, int>> _ukuranBerkas(
  Session session,
  List<IsianSoal> soal,
) async {
  final hasil = <String, int>{};
  final kunci = {
    for (final s in soal) ...[?s.kunciAudio, ?s.kunciIlustrasi],
  };
  for (final k in kunci) {
    if (!_awalanKunci.any(k.startsWith)) continue;
    try {
      final berkas = await session.storage.statFile(
        storageId: storageAudio,
        path: k,
      );
      hasil[k] = berkas.size;
    } on CloudStorageFileNotFoundException {
      continue;
    }
  }
  return hasil;
}

/// Ukuran berkas [kunci] di soal [lokasi]; `null` bila soal tidak memakainya.
int? _ukuran(
  String? kunci,
  JenisBerkasSoal jenis,
  Map<String, int> ukuranBerkas,
  String lokasi,
) {
  if (kunci == null) return null;
  final ukuran = ukuranBerkas[kunci];
  final ekstensi = p.extension(kunci);
  final cocok = FormatBerkasSoal.values.any(
    (f) => f.jenis == jenis && '.${f.ekstensi}' == ekstensi,
  );
  if (ukuran == null || !cocok) {
    final nama = switch (jenis) {
      JenisBerkasSoal.audio => 'rekaman suara',
      JenisBerkasSoal.ilustrasi => 'gambar',
    };
    throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: '$lokasi: berkas $nama tidak ditemukan. Pilih lagi berkasnya.',
    );
  }
  return ukuran;
}

// ---------------------------------------------------------------------------
// Penyimpanan

/// Bab [idBab] terkunci sampai transaksi selesai, agar dua guru yang
/// menyimpan bersamaan tidak menghasilkan bab yang tidak sah.
Future<MateriBab> _kunciBab(
  Session session,
  Transaction t,
  UuidValue idBab,
) async {
  final bab = await MateriBab.db.findById(
    session,
    idBab,
    transaction: t,
    lockMode: LockMode.forUpdate,
  );
  if (bab == null) throw galatDari(KodeGalat.tidakBerhak);
  return bab;
}

Future<List<Soal>> _soalBab(
  Session session,
  UuidValue idBab, [
  Transaction? t,
]) => Soal.db.find(
  session,
  where: (s) => s.idBab.equals(idBab),
  orderByList: (s) => [s.peruntukanSoal.desc(), s.id.asc()],
  transaction: t,
);

/// Menyamakan soal bab di basis data dengan [soal]. Soal ber-id harus salah
/// satu dari [idLama] (selain itu 403). Hasilnya seurut [soal].
Future<List<Soal>> _simpanSoal(
  Session session,
  Transaction t,
  UuidValue idBab,
  List<Soal> soal,
  Set<UuidValue> idLama,
) async {
  final idDipakai = <UuidValue>{};
  for (final s in soal) {
    if (s.id case final id?) {
      if (!idLama.contains(id) || !idDipakai.add(id)) {
        throw galatDari(KodeGalat.tidakBerhak);
      }
    }
  }
  final dihapus = idLama.difference(idDipakai);
  if (dihapus.isNotEmpty) {
    await Soal.db.deleteWhere(
      session,
      where: (s) => s.id.inSet(dihapus),
      transaction: t,
    );
  }
  return [
    for (final s in soal)
      s.id == null
          ? await Soal.db.insertRow(
              session,
              s.copyWith(idBab: idBab),
              transaction: t,
            )
          : await Soal.db.updateRow(
              session,
              s.copyWith(idBab: idBab),
              transaction: t,
            ),
  ];
}

Future<bool> _sudahDikerjakan(
  Session session,
  Transaction t,
  UuidValue idBab,
) async =>
    await RiwayatLatihan.db.count(
          session,
          where: (r) => r.idBab.equals(idBab),
          limit: 1,
          transaction: t,
        ) >
        0 ||
    await StatusBabSiswa.db.count(
          session,
          where: (s) => s.idBab.equals(idBab),
          limit: 1,
          transaction: t,
        ) >
        0;

// ---------------------------------------------------------------------------
// DTO

BabLengkap _keBabLengkap(MateriBab bab, List<Soal> soal) => BabLengkap(
  bab: _keIsianBab(bab),
  soal: [for (final s in soal) _keIsianSoal(s)],
  ukuranPaketKb: bab.ukuranPaketKb,
);

IsianBab _keIsianBab(MateriBab bab) => IsianBab(
  id: bab.id,
  idLevel: bab.idLevel,
  kategoriKompetensi: bab.kategoriKompetensi,
  nomorUrutBab: bab.nomorUrutBab,
  judulBab: bab.judulBab,
  teksBacaan: bab.teksBacaan,
);

IsianSoal _keIsianSoal(Soal s) => IsianSoal(
  id: s.id,
  peruntukanSoal: s.peruntukanSoal,
  jenisKompetensiSoal: s.jenisKompetensiSoal,
  pertanyaanTeks: s.pertanyaanTeks,
  teksAudioPrompt: s.teksAudioPrompt,
  kunciAudio: s.urlAudioPrompt,
  kunciIlustrasi: s.urlIlustrasi,
  opsiA: s.opsiA,
  opsiB: s.opsiB,
  opsiC: s.opsiC,
  kunciJawaban: s.kunciJawaban,
);
