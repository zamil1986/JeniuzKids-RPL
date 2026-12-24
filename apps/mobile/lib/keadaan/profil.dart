/// Profil Anak milik akun yang sedang masuk: dibaca dari HP, diperbarui dari
/// server saat tersambung.
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/basis_data.dart';
import '../data/simpanan_profil.dart';
import 'jam.dart';
import 'klien.dart';
import 'sesi.dart';

final simpananProfilProvider = Provider<SimpananProfil>(
  (ref) => SimpananProfil(ref.watch(basisDataProvider)),
);

/// Profil Anak yang boleh dibuka akun ini, dari penyimpanan HP (bisa offline).
final profilPendampingProvider = StreamProvider<List<BarisProfilAnak>>((ref) {
  final id = ref.watch(sesiProvider.select((s) => s?.idPengguna));
  if (id == null) return Stream.value(const []);
  return ref.watch(simpananProfilProvider).pantau(id);
});

/// Id siswa yang dipilih di pemilih anak atau Siswa Binaan Layar 2.
class PilihanProfil extends Notifier<String?> {
  @override
  String? build() {
    ref.watch(sesiProvider.select((s) => s?.idPengguna));
    return null;
  }

  void pilih(String idSiswa) => state = idSiswa;
}

final pilihanProfilProvider =
    NotifierProvider<PilihanProfil, String?>(PilihanProfil.new);

/// Profil yang sedang dipilih; profil pertama bila belum ada pilihan atau
/// pilihannya sudah tidak ada di HP.
final profilTerpilihProvider = Provider<BarisProfilAnak?>((ref) {
  final profil = ref.watch(profilPendampingProvider).value ?? const [];
  final id = ref.watch(pilihanProfilProvider);
  return profil.where((p) => p.idSiswa == id).firstOrNull ??
      profil.firstOrNull;
});

enum KeadaanPembaruan {
  berjalan,
  selesai,

  /// Server tidak terjangkau atau menolak; data di HP tetap dipakai.
  gagal,
}

/// Memperbarui profil dari `materiPaket.profilAnakPerangkat()`: sekali saat
/// akun masuk atau aplikasi dibuka, lalu setiap [segarkan] dipanggil.
class PembaruanProfil extends Notifier<KeadaanPembaruan> {
  @override
  KeadaanPembaruan build() {
    final id = ref.watch(sesiProvider.select((s) => s?.idPengguna));
    if (id == null) return KeadaanPembaruan.selesai;
    unawaited(Future.microtask(() => _segarkan(id)));
    return KeadaanPembaruan.berjalan;
  }

  Future<void> segarkan() async {
    final id = ref.read(sesiProvider)?.idPengguna;
    if (id == null || state == KeadaanPembaruan.berjalan) return;
    state = KeadaanPembaruan.berjalan;
    await _segarkan(id);
  }

  Future<void> _segarkan(String id) async {
    // Jawaban untuk akun yang sudah keluar atau berganti tidak boleh dipakai.
    bool masihAkunIni() =>
        ref.mounted && ref.read(sesiProvider)?.idPengguna == id;

    if (!masihAkunIni()) return;
    try {
      final klien = ref.read(klienProvider);
      // Token dibaca dari penyimpanan saat aplikasi dibuka; tanpa menunggu,
      // permintaan pertama bisa terkirim tanpa token.
      await ref.read(manajerTokenProvider).restore();
      final profil = await klien.materiPaket.profilAnakPerangkat();
      if (!masihAkunIni()) return;
      final dicabut = await ref
          .read(simpananProfilProvider)
          .terapkanDariServer(
            idPendamping: id,
            profil: profil,
            sekarang: ref.read(jamProvider)(),
          );
      if (!masihAkunIni()) return;
      ref.read(pemberitahuanProfilProvider.notifier).umumkan(dicabut);
      state = KeadaanPembaruan.selesai;
    } on Exception {
      if (masihAkunIni()) state = KeadaanPembaruan.gagal;
    }
  }
}

final pembaruanProfilProvider =
    NotifierProvider<PembaruanProfil, KeadaanPembaruan>(PembaruanProfil.new);

/// Nama panggilan profil yang dicabut dan belum dilihat pendamping. Dipakai
/// juga oleh sinkronisasi untuk `profil_dicabut[]` (PRD §5.8).
class PemberitahuanProfil extends Notifier<List<String>> {
  @override
  List<String> build() {
    // Pemberitahuan milik satu akun tidak terlihat akun lain.
    ref.watch(sesiProvider.select((s) => s?.idPengguna));
    return const [];
  }

  void umumkan(Iterable<String> nama) {
    if (nama.isNotEmpty) state = [...state, ...nama];
  }

  void tutup() => state = const [];
}

final pemberitahuanProfilProvider =
    NotifierProvider<PemberitahuanProfil, List<String>>(
  PemberitahuanProfil.new,
);
