/// Validasi isian pendaftaran siswa, rombel, dan akun (PRD §5.1, §5.10).
/// Basis data tidak menjaga panjang teks (ADR-0013), jadi batas `VARCHAR(n)`
/// PRD §7 dijaga di sini. Formulir JeniuzKids Sekolah dan server memanggil
/// fungsi yang sama.
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';

/// Batas panjang teks menurut PRD §7, dalam karakter Unicode.
const panjangMaksNamaLengkap = 100;
const panjangMaksNamaPanggilan = 30;
const panjangMaksNisn = 20;
const panjangMaksUsername = 30;
const panjangMaksNamaRombel = 30;

/// Jumlah angka PIN Profil.
const panjangPinProfil = 4;

/// Tingkat kelas SD.
const tingkatKelasMin = 1;
const tingkatKelasMaks = 6;

/// [teks] tanpa spasi tepi; kosong atau lebih dari [panjangMaks] karakter
/// ditolak. [panjangMaks] `null` = kolom `TEXT` tanpa batas.
HasilDomain<String> rapikanTeksWajib(String teks, {int? panjangMaks}) {
  final rapi = teks.trim();
  return rapi.isEmpty ||
          (panjangMaks != null && rapi.runes.length > panjangMaks)
      ? const Gagal(KodeGalat.masukanTidakSah)
      : Berhasil(rapi);
}

final _spasi = RegExp(r'\s');

/// Username atau no. HP akun baru: tanpa spasi tepi, dan ditolak bila memuat
/// spasi di tengah agar ditulis sama persis saat login.
HasilDomain<String> rapikanUsername(String username) =>
    _spasi.hasMatch(username.trim())
    ? const Gagal(KodeGalat.masukanTidakSah)
    : rapikanTeksWajib(username, panjangMaks: panjangMaksUsername);

final _bukanAngka = RegExp('[^0-9]');

/// PIN Profil harus tepat 4 angka.
HasilDomain<void> periksaPinProfil(String pin) =>
    _sahBila(pin.length == panjangPinProfil && !_bukanAngka.hasMatch(pin));

/// Tanggal lahir tidak boleh sesudah [sekarang].
HasilDomain<void> periksaTanggalLahir(
  DateTime tanggalLahir, {
  required DateTime sekarang,
}) => _sahBila(!tanggalLahir.isAfter(sekarang));

HasilDomain<void> periksaTingkatKelas(int tingkatKelas) => _sahBila(
  tingkatKelas >= tingkatKelasMin && tingkatKelas <= tingkatKelasMaks,
);

final _polaTahunAjaran = RegExp(r'^(\d{4})/(\d{4})$');

/// Tahun ajaran berupa dua tahun berurutan, mis. `2026/2027`.
HasilDomain<void> periksaTahunAjaran(String tahunAjaran) {
  final cocok = _polaTahunAjaran.firstMatch(tahunAjaran);
  return _sahBila(
    cocok != null && int.parse(cocok[2]!) == int.parse(cocok[1]!) + 1,
  );
}

HasilDomain<void> _sahBila(bool sah) =>
    sah ? const Berhasil(null) : const Gagal(KodeGalat.masukanTidakSah);
