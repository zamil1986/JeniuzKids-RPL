/// Konten seed: bab, soal, dan soal diagnostik asesmen awal yang ditulis
/// sebagai berkas YAML di `konten/` (format: `konten/README.md`). Seed
/// (`pulihkanSeedJlarem`) memuatnya ke `materi_bab` dan `soal`.
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// Satu soal pilihan ganda A/B/C. [audio] dan [ilustrasi] adalah path berkas
/// relatif terhadap folder konten.
final class SoalKonten {
  const SoalKonten({
    required this.jenis,
    required this.pertanyaan,
    required this.teksAudioPrompt,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunci,
    this.audio,
    this.ilustrasi,
  });

  final JenisKompetensiSoal jenis;
  final String pertanyaan;
  final String teksAudioPrompt;
  final String opsiA;
  final String opsiB;
  final String opsiC;

  /// 'A', 'B', atau 'C'.
  final String kunci;
  final String? audio;
  final String? ilustrasi;
}

/// Satu bab beserta 10 soal latihan dan 2–3 soal asesmen ulang.
final class BabKonten {
  const BabKonten({
    required this.berkas,
    required this.level,
    required this.kompetensi,
    required this.nomorUrut,
    required this.judul,
    required this.teksBacaan,
    required this.ambangLulus,
    required this.soalLatihan,
    required this.soalAsesmenUlang,
  });

  /// Path berkas YAML relatif terhadap folder konten.
  final String berkas;
  final Level level;
  final Kompetensi kompetensi;

  /// Nomor bab di dalam level (1–10: Literasi 1–5, Numerasi 6–10).
  final int nomorUrut;
  final String judul;
  final String? teksBacaan;
  final double ambangLulus;
  final List<SoalKonten> soalLatihan;
  final List<SoalKonten> soalAsesmenUlang;

  /// Soal latihan lalu soal asesmen ulang.
  List<SoalKonten> get semuaSoal => [...soalLatihan, ...soalAsesmenUlang];
}

final class KontenSeed {
  const KontenSeed({required this.bab, required this.diagnostik});

  /// Diurutkan menurut level lalu nomor urut.
  final List<BabKonten> bab;

  /// Soal diagnostik asesmen awal (tidak terikat bab).
  final List<SoalKonten> diagnostik;

  /// Semua soal bab di semua level, ditambah soal diagnostik.
  Iterable<SoalKonten> get semuaSoal => [
    for (final b in bab) ...b.semuaSoal,
    ...diagnostik,
  ];
}

final class HasilBacaKonten {
  const HasilBacaKonten(this.konten, this.masalah);

  /// Hanya berisi bab dan soal yang terbaca utuh.
  final KontenSeed konten;

  /// Setiap masalah berbentuk `berkas: pesan`. Kosong berarti konten sah.
  final List<String> masalah;
}

/// Jumlah bab per kompetensi di setiap level (PRD §10).
const jumlahBabPerKompetensi = 5;

/// Jumlah soal diagnostik asesmen awal (PRD §10).
const jumlahSoalDiagnostik = 15;

/// Membaca dan memvalidasi seluruh konten di [folder]: `level_N/*.yaml`
/// untuk bab Level N dan `asesmen_awal.yaml` untuk soal diagnostik.
///
/// Soal tanpa field `audio` memakai audio TTS di [pathAudioTts] bila
/// berkasnya ada; audio TTS itu wajib tercatat di [manifestAudioTts] yang
/// bertanda `draf: true`.
///
/// [wajibAudio] mewajibkan audio untuk soal Level 1 dan soal diagnostik
/// (PRD §5.13). Hanya `tool/buat_audio.dart` yang mematikannya, karena
/// alat itulah yang membuat audio yang belum ada.
HasilBacaKonten bacaKonten(String folder, {bool wajibAudio = true}) {
  final masalah = <String>[];
  final bab = <BabKonten>[];
  final folderLevel =
      Directory(folder)
          .listSync()
          .whereType<Directory>()
          .where((d) => p.basename(d.path).startsWith('level_'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  for (final d in folderLevel) {
    final nama = p.basename(d.path);
    final babLevel = _bacaLevel(folder, d, masalah);
    if (babLevel == null) continue;
    _periksaSusunanLevel(nama, babLevel, masalah);
    for (final b in babLevel) {
      final media = _PemeriksaMedia(folder, b.berkas, b.level, wajibAudio);
      media.periksa('soal_latihan', b.soalLatihan, masalah);
      media.periksa('soal_asesmen_ulang', b.soalAsesmenUlang, masalah);
      final ukuran = _ukuranPaketBab(folder, b);
      final paket = periksaUkuranPaket(
        ukuranJsonByte: ukuran.json,
        ukuranGambarByte: ukuran.gambar,
        ukuranAudioByte: ukuran.audio,
      );
      if (paket case Gagal(:final kode)) {
        masalah.add('${b.berkas}: ${kode.kode}');
      }
    }
    bab.addAll(babLevel);
  }
  bab.sort(
    (a, b) => a.level.urutan != b.level.urutan
        ? a.level.urutan - b.level.urutan
        : a.nomorUrut - b.nomorUrut,
  );

  const namaDiagnostik = 'asesmen_awal.yaml';
  final fDiagnostik = File(p.join(folder, namaDiagnostik));
  var diagnostik = const <SoalKonten>[];
  if (!fDiagnostik.existsSync()) {
    masalah.add('$namaDiagnostik: berkas tidak ada');
  } else {
    final pembaca = _Pembaca(folder, namaDiagnostik, masalah);
    diagnostik = pembaca.diagnostik(fDiagnostik.readAsStringSync());
    // Soal diagnostik dikerjakan siswa yang belum punya level, jadi
    // diperlakukan seperti soal Level 1 (wajib audio).
    _PemeriksaMedia(
      folder,
      namaDiagnostik,
      Level.level1,
      wajibAudio,
    ).periksa('soal', diagnostik, masalah);
    if (!pembaca._adaMasalah && diagnostik.length != jumlahSoalDiagnostik) {
      masalah.add(
        '$namaDiagnostik: harus $jumlahSoalDiagnostik soal diagnostik, '
        'ada ${diagnostik.length}',
      );
    }
  }
  final konten = KontenSeed(bab: bab, diagnostik: diagnostik);
  _periksaManifestAudioTts(folder, konten, masalah);
  return HasilBacaKonten(konten, masalah);
}

/// Folder audio TTS buatan `tool/buat_audio.dart`, relatif terhadap folder
/// konten.
const folderAudioTts = 'audio/tts';

/// Manifest audio TTS: sumber model dan `draf: true` (CLAUDE.md), serta teks
/// setiap berkas.
const manifestAudioTts = '$folderAudioTts/manifest.yaml';

/// Path audio TTS untuk [teks]: 16 heksa pertama SHA-256 teks. Mengubah
/// `teks_audio_prompt` otomatis menuntut audio baru.
String pathAudioTts(String teks) =>
    '$folderAudioTts/${sha256.convert(utf8.encode(teks)).toString().substring(0, 16)}.mp3';

bool _adalahAudioTts(String? path) =>
    path != null && path.startsWith('$folderAudioTts/');

/// Audio TTS yang dibutuhkan konten: path → teks, untuk setiap
/// `teks_audio_prompt` soal Level 1 dan soal diagnostik yang tidak memakai
/// audio rekaman sendiri. Teks yang sama memakai satu berkas.
Map<String, String> rencanaAudioTts(KontenSeed konten) {
  final soal = [
    for (final b in konten.bab)
      if (b.level == Level.level1) ...b.semuaSoal,
    ...konten.diagnostik,
  ];
  return {
    for (final s in soal)
      if (s.audio == null || _adalahAudioTts(s.audio))
        pathAudioTts(s.teksAudioPrompt): s.teksAudioPrompt,
  };
}

/// Isi [manifestAudioTts] untuk [rencana] (hasil [rencanaAudioTts]).
String teksManifestAudioTts(Map<String, String> rencana) {
  final berkas = rencana.keys.toList()..sort();
  return [
    '# Dibuat oleh tool/buat_audio.dart; jangan disunting tangan.',
    '# Lisensi dan atribusi: ../LISENSI.md',
    'draf: true',
    'model: facebook/mms-tts-ind',
    'lisensi: CC-BY-NC-4.0',
    'format: MP3 mono 32 kbps 22,05 kHz',
    if (berkas.isEmpty) 'berkas: {}' else 'berkas:',
    for (final path in berkas)
      '  ${p.basename(path)}: ${jsonEncode(rencana[path])}',
    '',
  ].join('\n');
}

/// Setiap audio TTS yang dipakai soal wajib tercatat di manifest yang
/// bertanda `draf: true`.
void _periksaManifestAudioTts(
  String folder,
  KontenSeed konten,
  List<String> masalah,
) {
  final dipakai = {
    for (final s in konten.semuaSoal)
      if (_adalahAudioTts(s.audio)) s.audio!,
  };
  if (dipakai.isEmpty) return;
  final f = File(p.join(folder, manifestAudioTts));
  if (!f.existsSync()) {
    masalah.add('$manifestAudioTts: berkas tidak ada');
    return;
  }
  final Object? akar;
  try {
    akar = loadYaml(f.readAsStringSync());
  } on YamlException catch (e) {
    masalah.add('$manifestAudioTts: YAML tidak sah: ${e.message}');
    return;
  }
  if (akar is! YamlMap) {
    masalah.add('$manifestAudioTts: isi berkas harus berupa map');
    return;
  }
  if (akar['draf'] != true) masalah.add('$manifestAudioTts: draf wajib true');
  final tercatat = akar['berkas'] is YamlMap
      ? (akar['berkas'] as YamlMap).keys.toSet()
      : const <Object?>{};
  for (final path in dipakai.toList()..sort()) {
    if (!tercatat.contains(p.basename(path))) {
      masalah.add('$path: tidak tercatat di $manifestAudioTts');
    }
  }
}

/// Bab di satu folder level; `null` bila ada berkas yang tidak sah, agar
/// susunan level tidak diperiksa dari data yang tidak lengkap.
List<BabKonten>? _bacaLevel(String folder, Directory d, List<String> masalah) {
  final nama = p.basename(d.path);
  final Level level;
  try {
    level = Level.dariKode(nama.toUpperCase());
  } on ArgumentError {
    masalah.add('$nama: nama folder level tidak dikenal');
    return null;
  }
  final berkas =
      d
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.yaml'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  final hasil = <BabKonten>[];
  var lengkap = true;
  for (final f in berkas) {
    final relatif = p.relative(f.path, from: folder);
    final b = _Pembaca(folder, relatif, masalah).bab(f.readAsStringSync());
    if (b == null) {
      lengkap = false;
    } else if (b.level != level) {
      masalah.add('$relatif: level ${b.level.kode} tidak cocok dengan folder');
      lengkap = false;
    } else {
      hasil.add(b);
    }
  }
  return lengkap ? hasil : null;
}

/// Setiap level berisi 5 bab Literasi dan 5 bab Numerasi bernomor 1–10.
void _periksaSusunanLevel(
  String nama,
  List<BabKonten> bab,
  List<String> masalah,
) {
  final jumlahBab = jumlahBabPerKompetensi * Kompetensi.values.length;
  for (final k in Kompetensi.values) {
    if (bab.where((b) => b.kompetensi == k).length != jumlahBabPerKompetensi) {
      masalah.add(
        '$nama: harus $jumlahBabPerKompetensi bab LITERASI dan '
        '$jumlahBabPerKompetensi bab NUMERASI',
      );
      break;
    }
  }
  final nomor = {for (final b in bab) b.nomorUrut};
  final sah = List.generate(jumlahBab, (i) => i + 1).toSet();
  if (bab.length != jumlahBab || !nomor.containsAll(sah)) {
    masalah.add(
      '$nama: nomor urut bab harus 1–$jumlahBab masing-masing sekali',
    );
  }
}

/// Perkiraan ukuran Paket Offline satu bab dalam KB (dibulatkan ke atas):
/// teks bab dan soal sebagai JSON UTF-8, ditambah berkas audio dan
/// ilustrasi yang ada (PRD §5.13). Format paket sebenarnya ditetapkan saat
/// pengemasan; angka ini mengisi `materi_bab.ukuran_paket_kb` saat seed.
int ukuranPaketBabKb(String folder, BabKonten bab) {
  final ukuran = _ukuranPaketBab(folder, bab);
  return totalPaketKb(ukuran.json, [...ukuran.audio, ...ukuran.gambar]);
}

/// Jumlah byte JSON dan semua media dalam KB, dibulatkan ke atas.
int totalPaketKb(int ukuranJsonByte, Iterable<int> ukuranMediaByte) =>
    (ukuranMediaByte.fold(ukuranJsonByte, (n, byte) => n + byte) + 1023) ~/
    1024;

/// Ukuran byte bagian-bagian Paket Offline satu bab.
({int json, List<int> audio, List<int> gambar}) _ukuranPaketBab(
  String folder,
  BabKonten bab,
) {
  final soal = bab.semuaSoal;
  return (
    json: ukuranJsonPaketByte(bab),
    audio: [for (final s in soal) ?_ukuranBerkas(folder, s.audio)],
    gambar: [for (final s in soal) ?_ukuranBerkas(folder, s.ilustrasi)],
  );
}

/// Ukuran byte teks satu bab dan soalnya sebagai JSON UTF-8. Dipakai seed dan
/// `materiPaket.simpanBab`, agar `ukuran_paket_kb` dihitung dengan cara yang
/// sama.
int ukuranJsonPaketByte(BabKonten bab) => utf8
    .encode(
      jsonEncode({
        'level': bab.level.kode,
        'kompetensi': bab.kompetensi.kode,
        'nomorUrut': bab.nomorUrut,
        'judul': bab.judul,
        'teksBacaan': bab.teksBacaan,
        'ambangLulus': bab.ambangLulus,
        'soal': [
          for (final s in bab.semuaSoal)
            {
              'jenis': s.jenis.kode,
              'pertanyaan': s.pertanyaan,
              'opsi': [s.opsiA, s.opsiB, s.opsiC],
              'kunci': s.kunci,
            },
        ],
      }),
    )
    .length;

/// Ukuran berkas media dalam byte; `null` bila [path] kosong atau berkasnya
/// tidak ada.
int? _ukuranBerkas(String folder, String? path) {
  if (path == null) return null;
  final f = File(p.join(folder, path));
  return f.existsSync() ? f.lengthSync() : null;
}

/// Memeriksa berkas audio dan ilustrasi soal dengan `periksaMediaSoal`.
final class _PemeriksaMedia {
  _PemeriksaMedia(this.folder, this.berkas, this.level, this.wajibAudio);

  final String folder;
  final String berkas;
  final Level level;
  final bool wajibAudio;

  void periksa(String nama, List<SoalKonten> soal, List<String> masalah) {
    for (var i = 0; i < soal.length; i++) {
      final lokasi = '$nama[${i + 1}]';
      int? ukuran(String? path, String kunci) {
        if (path == null) return null;
        final hasil = _ukuranBerkas(folder, path);
        if (hasil != null) return hasil;
        masalah.add('$berkas: $lokasi.$kunci: berkas $path tidak ada');
        return null;
      }

      final audio = ukuran(soal[i].audio, 'audio');
      final gambar = ukuran(soal[i].ilustrasi, 'ilustrasi');
      // Audio yang tidak (belum) wajib, atau yang path-nya sudah dilaporkan
      // hilang, dihitung 0 byte agar ukuran ilustrasi tetap diperiksa.
      final abaikanAudioKosong = !wajibAudio || soal[i].audio != null;
      final hasil = periksaMediaSoal(
        level: level,
        ukuranAudioByte: audio ?? (abaikanAudioKosong ? 0 : null),
        ukuranGambarByte: gambar,
      );
      if (hasil case Gagal(:final kode)) {
        masalah.add('$berkas: $lokasi: ${kode.kode}');
      }
    }
  }
}

/// Membaca satu berkas YAML dan mencatat masalahnya dengan nama berkas.
final class _Pembaca {
  _Pembaca(this.folder, this.berkas, this._masalah);

  final String folder;
  final String berkas;
  final List<String> _masalah;
  var _adaMasalah = false;

  void _catat(String pesan) {
    _adaMasalah = true;
    _masalah.add('$berkas: $pesan');
  }

  YamlMap? _akar(String isi) {
    final Object? akar;
    try {
      akar = loadYaml(isi);
    } on YamlException catch (e) {
      _catat('YAML tidak sah: ${e.message}');
      return null;
    }
    if (akar is! YamlMap) {
      _catat('isi berkas harus berupa map');
      return null;
    }
    // Konten buatan AI wajib bertanda draf sampai direview (CLAUDE.md).
    if (akar['draf'] != true) _catat('draf wajib true');
    return akar;
  }

  BabKonten? bab(String isi) {
    final akar = _akar(isi);
    if (akar == null) return null;
    final level = _kode(akar, 'level', Level.dariKode);
    final kompetensi = _kode(akar, 'kompetensi', Kompetensi.dariKode);
    final nomor = _wajib<int>(akar, 'nomor_urut');
    final judul = _teks(akar, 'judul', null, 120);
    final teksBacaan = _opsional<String>(akar, 'teks_bacaan');
    if (teksBacaan != null) _periksaKlinis(teksBacaan, 'teks_bacaan');
    final ambang = (_opsional<num>(akar, 'ambang_lulus') ?? 80).toDouble();
    final latihan = _daftarSoal(akar, 'soal_latihan');
    final asesmen = _daftarSoal(akar, 'soal_asesmen_ulang');
    if (_adaMasalah) return null;
    final susunan = periksaSoalBab(
      kompetensi: kompetensi!,
      jenisSoalLatihan: [for (final s in latihan) s.jenis],
      jumlahSoalAsesmenUlang: asesmen.length,
    );
    if (susunan case Gagal(:final kode)) {
      _catat('${kode.kode}: susunan soal bab tidak sah');
      return null;
    }
    return BabKonten(
      berkas: berkas,
      level: level!,
      kompetensi: kompetensi,
      nomorUrut: nomor!,
      judul: judul!,
      teksBacaan: teksBacaan,
      ambangLulus: ambang,
      soalLatihan: latihan,
      soalAsesmenUlang: asesmen,
    );
  }

  List<SoalKonten> diagnostik(String isi) {
    final akar = _akar(isi);
    if (akar == null) return const [];
    final soal = _daftarSoal(akar, 'soal');
    return _adaMasalah ? const [] : soal;
  }

  List<SoalKonten> _daftarSoal(YamlMap akar, String kunci) {
    final daftar = _wajib<YamlList>(akar, kunci);
    if (daftar == null) return const [];
    final hasil = <SoalKonten>[];
    for (var i = 0; i < daftar.length; i++) {
      final s = _soal(daftar[i], '$kunci[${i + 1}]');
      if (s != null) hasil.add(s);
    }
    return hasil;
  }

  SoalKonten? _soal(Object? node, String lokasi) {
    if (node is! YamlMap) {
      _catat('$lokasi harus berupa map');
      return null;
    }
    final sebelum = _masalah.length;
    final jenis = _kode(node, 'jenis', JenisKompetensiSoal.dariKode, lokasi);
    final pertanyaan = _teks(node, 'pertanyaan', lokasi);
    final audioPrompt = _teks(node, 'teks_audio_prompt', lokasi);
    final opsi = _wajib<YamlMap>(node, 'opsi', lokasi);
    String? bacaOpsi(String k) =>
        opsi == null ? null : _teks(opsi, k, '$lokasi.opsi', 150);
    final a = bacaOpsi('a');
    final b = bacaOpsi('b');
    final c = bacaOpsi('c');
    final kunci = _teks(node, 'kunci', lokasi);
    if (kunci != null && !const ['A', 'B', 'C'].contains(kunci)) {
      _catat('${_di('kunci', lokasi)} harus A, B, atau C');
    }
    if (a != null && b != null && c != null && {a, b, c}.length < 3) {
      _catat('${_di('opsi', lokasi)} harus berbeda satu sama lain');
    }
    final audio =
        _opsional<String>(node, 'audio', lokasi) ?? _audioTtsAda(audioPrompt);
    final ilustrasi = _opsional<String>(node, 'ilustrasi', lokasi);
    if (_masalah.length != sebelum) return null;
    return SoalKonten(
      jenis: jenis!,
      pertanyaan: pertanyaan!,
      teksAudioPrompt: audioPrompt!,
      opsiA: a!,
      opsiB: b!,
      opsiC: c!,
      kunci: kunci!,
      audio: audio,
      ilustrasi: ilustrasi,
    );
  }

  /// Path audio TTS untuk [teks] bila berkasnya sudah dibuat.
  String? _audioTtsAda(String? teks) {
    if (teks == null) return null;
    final path = pathAudioTts(teks);
    return File(p.join(folder, path)).existsSync() ? path : null;
  }

  String _di(String kunci, String? lokasi) =>
      lokasi == null ? kunci : '$lokasi.$kunci';

  T? _wajib<T>(YamlMap map, String kunci, [String? lokasi]) {
    final nilai = map[kunci];
    if (nilai is T) return nilai;
    _catat(
      nilai == null
          ? '${_di(kunci, lokasi)} wajib diisi'
          : '${_di(kunci, lokasi)} bertipe salah',
    );
    return null;
  }

  T? _opsional<T>(YamlMap map, String kunci, [String? lokasi]) {
    final nilai = map[kunci];
    if (nilai == null || nilai is T) return nilai as T?;
    _catat('${_di(kunci, lokasi)} bertipe salah');
    return null;
  }

  /// Teks wajib; angka di YAML (mis. opsi `7`) dibaca sebagai teks.
  /// [maks] mengikuti panjang kolom VARCHAR di PRD §7.
  String? _teks(YamlMap map, String kunci, [String? lokasi, int? maks]) {
    final nilai = _wajib<Object>(map, kunci, lokasi);
    if (nilai == null) return null;
    final teks = nilai.toString().trim();
    final nama = _di(kunci, lokasi);
    if (teks.isEmpty) {
      _catat('$nama kosong');
      return null;
    }
    if (maks != null && teks.length > maks) {
      _catat('$nama lebih dari $maks karakter');
    }
    _periksaKlinis(teks, nama);
    return teks;
  }

  /// Konten anak juga tidak boleh memuat istilah klinis (PRD §5.12).
  void _periksaKlinis(String teks, String nama) {
    final istilah = istilahKlinisDalam(teks);
    if (istilah.isNotEmpty) {
      _catat('$nama memuat istilah klinis "${istilah.join('", "')}"');
    }
  }

  E? _kode<E>(
    YamlMap map,
    String kunci,
    E Function(String) dariKode, [
    String? lokasi,
  ]) {
    final kode = _wajib<String>(map, kunci, lokasi);
    if (kode == null) return null;
    try {
      return dariKode(kode);
    } on ArgumentError {
      _catat('${_di(kunci, lokasi)} "$kode" tidak dikenal');
      return null;
    }
  }
}
