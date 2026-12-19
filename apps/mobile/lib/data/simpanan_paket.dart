import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'basis_data.dart';

/// Paket Offline yang sudah ada di HP, bisa dibaca tanpa internet.
class PaketTersimpan {
  const PaketTersimpan(this.isi, this._folder);

  final PaketOffline isi;
  final Directory _folder;

  /// Berkas audio [soal], atau `null` bila soal tidak punya audio.
  File? audio(SoalPaket soal) => _berkas(soal.berkasAudio);

  /// Berkas ilustrasi [soal], atau `null` bila soal tidak punya ilustrasi.
  File? ilustrasi(SoalPaket soal) => _berkas(soal.berkasIlustrasi);

  File? _berkas(String? nama) =>
      nama == null ? null : File('${_folder.path}/$nama');
}

/// Paket Offline di HP: isi di drift, berkas audio dan ilustrasi di folder
/// aplikasi. Satu paket per level, dipakai bersama semua profil dan akun.
class SimpananPaket {
  SimpananPaket(this._db, this._ambilAkar);

  final JeniuzKidsOfflineDb _db;

  /// Folder aplikasi tempat semua folder paket berada.
  final Future<Directory> Function() _ambilAkar;

  /// Baris paket per level, untuk status unduh.
  Stream<Map<Level, BarisPaketLevel>> pantau() => _db
      .select(_db.paketLevel)
      .watch()
      .map((baris) => {for (final b in baris) b.idLevel: b});

  /// Paket [level] dari HP, atau `null` bila belum diunduh.
  Future<PaketTersimpan?> baca(Level level) async {
    final baris = await (_db.select(_db.paketLevel)
          ..where((p) => p.idLevel.equalsValue(level)))
        .getSingleOrNull();
    if (baris == null) return null;
    final akar = await _ambilAkar();
    return PaketTersimpan(
      PaketOffline.fromJson(jsonDecode(baris.isi) as Map<String, dynamic>),
      Directory('${akar.path}/${baris.folderBerkas}'),
    );
  }

  /// Mengunduh paket [level] atas nama [idSiswa] dan menggantikan paket lama.
  ///
  /// Berkas ditulis ke folder baru. Baris drift baru menunjuk folder itu
  /// setelah semua berkas lengkap, jadi unduhan yang terputus tidak pernah
  /// terbaca dan paket lama tetap bisa dipakai.
  Future<void> unduh(
    EndpointMateriPaket server, {
    required Level level,
    required String idSiswa,
    required DateTime sekarang,
    void Function(int selesai, int total)? onKemajuan,
  }) async {
    final siswa = UuidValue.fromString(idSiswa);
    final paket = await server.paketOffline(level.kode, siswa);
    final isi = jsonEncode(paket.toJson());
    final berkas = [
      for (final b in paket.bab)
        for (final s in b.soal) ...[
          if (s.berkasAudio case final nama?)
            (nama, () => server.audioSoal(siswa, s.id)),
          if (s.berkasIlustrasi case final nama?)
            (nama, () => server.ilustrasiSoal(siswa, s.id)),
        ],
    ];

    final akar = await _ambilAkar();
    final namaFolder = '${level.kode}-${const Uuid().v4()}';
    final folder = Directory('${akar.path}/$namaFolder');
    var ukuran = utf8.encode(isi).length;
    try {
      await folder.create(recursive: true);
      onKemajuan?.call(0, berkas.length);
      for (final (i, (nama, ambil)) in berkas.indexed) {
        final data = await ambil();
        await File('${folder.path}/$nama')
            .writeAsBytes(Uint8List.sublistView(data), flush: true);
        ukuran += data.lengthInBytes;
        onKemajuan?.call(i + 1, berkas.length);
      }
      await _db.into(_db.paketLevel).insertOnConflictUpdate(
            PaketLevelCompanion.insert(
              idLevel: level,
              isi: isi,
              folderBerkas: namaFolder,
              ukuranByte: ukuran,
              diunduhPada: sekarang,
            ),
          );
    } on Object {
      await _hapusFolder(folder);
      rethrow;
    }
    await _bersihkan(akar, level, kecuali: namaFolder);
  }

  /// Menghapus semua paket dan berkasnya (Reset Data Demo: id bab berganti).
  Future<void> hapusSemua() async {
    await _db.delete(_db.paketLevel).go();
    final akar = await _ambilAkar();
    // Sinkron: hanya beberapa folder kecil, sekali per reset, dan langkahnya
    // selesai sebelum sesi dilupakan.
    if (!akar.existsSync()) return;
    for (final isi in akar.listSync()) {
      final nama = isi.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      final folderPaket =
          Level.values.any((l) => nama.startsWith('${l.kode}-'));
      if (isi is Directory && folderPaket) {
        try {
          isi.deleteSync(recursive: true);
        } on FileSystemException {
          // Sisa folder dibersihkan pada unduhan berikutnya.
        }
      }
    }
  }

  /// Menghapus folder lama [level], termasuk sisa unduhan yang terputus
  /// karena aplikasi ditutup.
  Future<void> _bersihkan(
    Directory akar,
    Level level, {
    required String kecuali,
  }) async {
    await for (final isi in akar.list()) {
      final nama = isi.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      if (isi is Directory &&
          nama.startsWith('${level.kode}-') &&
          nama != kecuali) {
        await _hapusFolder(isi);
      }
    }
  }

  /// Folder yang gagal dihapus hanya memakan tempat dan dicoba lagi pada
  /// unduhan berikutnya.
  Future<void> _hapusFolder(Directory folder) async {
    try {
      if (await folder.exists()) await folder.delete(recursive: true);
    } on FileSystemException {
      return;
    }
  }
}
