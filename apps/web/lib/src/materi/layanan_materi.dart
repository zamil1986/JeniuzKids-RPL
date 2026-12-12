import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../klien.dart';

/// Pintu Kelola Bab & Soal ke `materiPaket` bagian Guru Kelas. Galat bisnis
/// datang sebagai `GalatJeniuzKids`.
abstract interface class LayananMateri {
  /// Semua bab di semua level, urut level lalu nomor.
  Future<List<RingkasanBab>> daftarBab();

  Future<BabLengkap> detailBab(UuidValue idBab);

  /// Menyimpan bab bersama semua soalnya; soal yang tidak ada di [soal]
  /// dihapus.
  Future<BabLengkap> simpanBab(IsianBab bab, List<IsianSoal> soal);

  /// Mengubah satu soal yang sudah tersimpan.
  Future<BabLengkap> simpanSoal(IsianSoal soal);

  /// Mengunggah satu berkas dan mengembalikan kuncinya untuk [IsianSoal].
  Future<String> unggahBerkas(JenisBerkasSoal jenis, Uint8List isi);

  Future<Uint8List> berkas(String kunci);
}

final class LayananMateriServerpod implements LayananMateri {
  const LayananMateriServerpod(this._klien);

  final Client _klien;

  @override
  Future<List<RingkasanBab>> daftarBab() => _klien.materiPaket.daftarBab();

  @override
  Future<BabLengkap> detailBab(UuidValue idBab) =>
      _klien.materiPaket.detailBab(idBab);

  @override
  Future<BabLengkap> simpanBab(IsianBab bab, List<IsianSoal> soal) =>
      _klien.materiPaket.simpanBab(bab, soal);

  @override
  Future<BabLengkap> simpanSoal(IsianSoal soal) =>
      _klien.materiPaket.simpanSoal(soal);

  @override
  Future<String> unggahBerkas(JenisBerkasSoal jenis, Uint8List isi) => _klien
      .materiPaket
      .unggahBerkasSoal(jenis.kode, ByteData.sublistView(isi));

  @override
  Future<Uint8List> berkas(String kunci) async =>
      Uint8List.sublistView(await _klien.materiPaket.berkasSoal(kunci));
}

final layananMateriProvider = Provider<LayananMateri>(
  (ref) => LayananMateriServerpod(ref.watch(klienProvider)),
);

/// Galat ditampilkan dengan tombol "Coba lagi", jadi percobaan ulang otomatis
/// Riverpod dimatikan.
Duration? _tanpaUlang(int kali, Object galat) => null;

final daftarBabProvider = FutureProvider.autoDispose<List<RingkasanBab>>(
  (ref) => ref.watch(layananMateriProvider).daftarBab(),
  retry: _tanpaUlang,
);

final detailBabProvider = FutureProvider.autoDispose
    .family<BabLengkap, UuidValue>(
      (ref, idBab) => ref.watch(layananMateriProvider).detailBab(idBab),
      retry: _tanpaUlang,
    );
