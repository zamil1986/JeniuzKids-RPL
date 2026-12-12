/// Anonimisasi siswa Lulus/Pindah oleh Kepala Sekolah (PRD §5.11, REQ-D06,
/// AT-15). Acaknya dibuat pemanggil dan dioper sebagai argumen, sehingga
/// fungsi di sini tetap murni.
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'tipe_dasar.dart';
import 'validasi.dart';

/// Pemeriksaan sebelum anonimisasi, menurut urutan diagram 6-6: peran
/// pelaku (403), siswa sudah dianonimkan (422), siswa masih `AKTIF` (422),
/// lalu [konfirmasiNama] yang tidak sama dengan [namaLengkap] (422).
/// Pencocokan nama mengabaikan huruf besar dan spasi berlebih.
HasilDomain<void> periksaAnonimisasi({
  required Peran pelaku,
  required StatusKeanggotaan statusSekarang,
  required bool sudahDianonimkan,
  required String namaLengkap,
  required String konfirmasiNama,
}) {
  final dasar = periksaUbahStatusKeanggotaan(
    pelaku: pelaku,
    jenis: JenisPerubahan.anonimisasi,
    statusSekarang: statusSekarang,
    sudahDianonimkan: sudahDianonimkan,
    statusSiswaRombel: const [],
  );
  if (dasar is Gagal) return dasar;
  return cocokKonfirmasiNama(namaLengkap, konfirmasiNama)
      ? const Berhasil(null)
      : const Gagal(KodeGalat.konfirmasiNamaTidakCocok);
}

/// Apakah ketikan [konfirmasiNama] sama dengan [namaLengkap], tanpa melihat
/// huruf besar dan spasi berlebih. JeniuzKids Sekolah memakainya untuk
/// mengaktifkan tombol Anonimkan.
bool cocokKonfirmasiNama(String namaLengkap, String konfirmasiNama) =>
    _rapikanNama(konfirmasiNama) == _rapikanNama(namaLengkap);

final _spasi = RegExp(r'\s+');

String _rapikanNama(String nama) =>
    nama.trim().replaceAll(_spasi, ' ').toLowerCase();

/// Identitas pengganti siswa yang dianonimkan.
final class Pseudonim {
  const Pseudonim({required this.nama, required this.nisn});

  /// Pengganti nama lengkap dan nama panggilan, mis. `Siswa-7F3A`.
  final String nama;

  /// Pengganti NISN lokal: `ANON-` diikuti 15 angka heksadesimal pertama id
  /// siswa, sehingga tetap unik dan muat di `VARCHAR(20)`.
  final String nisn;
}

/// Pseudonim dari 16 bit terbawah [acak] dan [idSiswa] (UUID).
Pseudonim buatPseudonim({required int acak, required String idSiswa}) {
  final kode = (acak & 0xffff).toRadixString(16).padLeft(4, '0');
  final heks = idSiswa.replaceAll('-', '');
  final potongan = heks.substring(0, heks.length < 15 ? heks.length : 15);
  return Pseudonim(
    nama: 'Siswa-${kode.toUpperCase()}',
    nisn: 'ANON-${potongan.toUpperCase()}',
  );
}
