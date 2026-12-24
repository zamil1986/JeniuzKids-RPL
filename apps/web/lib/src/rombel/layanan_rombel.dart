import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../klien.dart';

/// Pintu Dasbor Guru ke `rombelPdp` bagian Guru Kelas. Galat bisnis datang
/// sebagai `GalatJeniuzKids`. Uji widget menggantinya lewat
/// `layananRombelProvider.overrideWithValue`.
abstract interface class LayananRombel {
  Future<List<RingkasanRombel>> daftarRombel();

  Future<RingkasanRombel> buatRombel({
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
  });

  /// Semua siswa rombel, termasuk yang Lulus dan Pindah.
  Future<List<SiswaRombel>> daftarSiswa(UuidValue idRombel);

  Future<HasilPendaftaranSiswa> daftarkanSiswa(
    UuidValue idRombel,
    DataSiswaBaru data,
  );

  Future<SiswaRombel> ubahStatusKeanggotaan(
    UuidValue idSiswa,
    StatusKeanggotaan status,
  );

  /// Mengembalikan username yang tersimpan di server.
  Future<String> buatPerangkatKelas(
    UuidValue idRombel, {
    required String username,
    required String kataSandi,
  });
}

final class LayananRombelServerpod implements LayananRombel {
  const LayananRombelServerpod(this._klien);

  final Client _klien;

  @override
  Future<List<RingkasanRombel>> daftarRombel() =>
      _klien.rombelPdp.daftarRombel();

  @override
  Future<RingkasanRombel> buatRombel({
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
  }) => _klien.rombelPdp.buatRombel(namaRombel, tingkatKelas, tahunAjaran);

  @override
  Future<List<SiswaRombel>> daftarSiswa(UuidValue idRombel) =>
      _klien.rombelPdp.daftarSiswa(idRombel);

  @override
  Future<HasilPendaftaranSiswa> daftarkanSiswa(
    UuidValue idRombel,
    DataSiswaBaru data,
  ) => _klien.rombelPdp.daftarkanSiswa(idRombel, data);

  @override
  Future<SiswaRombel> ubahStatusKeanggotaan(
    UuidValue idSiswa,
    StatusKeanggotaan status,
  ) => _klien.rombelPdp.ubahStatusKeanggotaan(idSiswa, status.kode);

  @override
  Future<String> buatPerangkatKelas(
    UuidValue idRombel, {
    required String username,
    required String kataSandi,
  }) => _klien.rombelPdp.buatPerangkatKelas(idRombel, username, kataSandi);
}

final layananRombelProvider = Provider<LayananRombel>(
  (ref) => LayananRombelServerpod(ref.watch(klienProvider)),
);

/// Galat langsung ditampilkan dengan tombol "Coba lagi", jadi percobaan ulang
/// otomatis Riverpod dimatikan.
Duration? _tanpaUlang(int kali, Object galat) => null;

/// Rombel yang diampu guru. `autoDispose`, sehingga datanya dilupakan saat
/// guru keluar.
final daftarRombelProvider = FutureProvider.autoDispose<List<RingkasanRombel>>(
  (ref) => ref.watch(layananRombelProvider).daftarRombel(),
  retry: _tanpaUlang,
);

/// Siswa satu rombel. Layar yang mengubah data siswa (asesmen, pengesahan)
/// memanggil [muatUlangDasborGuru] sesudahnya.
final daftarSiswaProvider = FutureProvider.autoDispose
    .family<List<SiswaRombel>, UuidValue>(
      (ref, idRombel) => ref.watch(layananRombelProvider).daftarSiswa(idRombel),
      retry: _tanpaUlang,
    );

/// Mengambil lagi rombel dan siswa dari server; data lama tetap tampil sampai
/// yang baru datang.
void muatUlangDasborGuru(WidgetRef ref) {
  ref.invalidate(daftarRombelProvider);
  ref.invalidate(daftarSiswaProvider);
}
