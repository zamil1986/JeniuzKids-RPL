import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';

import '../klien.dart';

/// Pintu Dasbor Kepala Sekolah ke server: `pelaporan.dasborSekolah` dan
/// `rombelPdp.anonimkanSiswa`. Uji widget menggantinya lewat
/// `layananSekolahProvider.overrideWithValue`.
abstract interface class LayananSekolah {
  Future<DasborSekolah> dasborSekolah();

  /// Mengembalikan pseudonim siswa, mis. `Siswa-7F3A`.
  Future<String> anonimkanSiswa(UuidValue idSiswa, String konfirmasiNama);
}

final class LayananSekolahServerpod implements LayananSekolah {
  const LayananSekolahServerpod(this._klien);

  final Client _klien;

  @override
  Future<DasborSekolah> dasborSekolah() => _klien.pelaporan.dasborSekolah();

  @override
  Future<String> anonimkanSiswa(UuidValue idSiswa, String konfirmasiNama) =>
      _klien.rombelPdp.anonimkanSiswa(idSiswa, konfirmasiNama);
}

final layananSekolahProvider = Provider<LayananSekolah>(
  (ref) => LayananSekolahServerpod(ref.watch(klienProvider)),
);

/// Galat langsung ditampilkan dengan tombol "Coba lagi", jadi percobaan ulang
/// otomatis Riverpod dimatikan. `autoDispose`: dilupakan saat keluar.
final dasborSekolahProvider = FutureProvider.autoDispose<DasborSekolah>(
  (ref) => ref.watch(layananSekolahProvider).dasborSekolah(),
  retry: (_, _) => null,
);
