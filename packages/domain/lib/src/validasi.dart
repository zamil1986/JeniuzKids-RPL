/// Validasi masukan guru dan materi: istilah klinis, soal dan media bab,
/// ukuran paket, kuota rombel, perubahan status keanggotaan, dan kata sandi
/// (PRD §5.1, §5.11–§5.14; ADR-0011).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'tipe_dasar.dart';

/// Daftar blokir istilah klinis (PRD §5.12), huruf kecil.
const daftarIstilahKlinis = [
  'disleksia',
  'diskalkulia',
  'autisme',
  'retardasi',
  'idiot',
  'cacat mental',
  'gangguan jiwa',
];

/// Istilah klinis yang muncul di [teks] (substring, tanpa membedakan huruf
/// besar/kecil), dalam urutan daftar blokir. Dipakai UI untuk memblokir
/// tombol pengesahan secara langsung dan menyebut istilahnya.
List<String> istilahKlinisDalam(String teks) {
  final kecil = teks.toLowerCase();
  return [
    for (final istilah in daftarIstilahKlinis)
      if (kecil.contains(istilah)) istilah,
  ];
}

/// Catatan pedagogis dan teks bebas guru tidak boleh memuat istilah klinis.
HasilDomain<void> periksaIstilahKlinis(String teks) =>
    istilahKlinisDalam(teks).isEmpty
    ? const Berhasil(null)
    : const Gagal(KodeGalat.clinicalTermForbidden);

/// Jumlah soal latihan per bab (PRD §5.13).
const jumlahSoalLatihanPerBab = 10;

/// Rentang jumlah soal asesmen ulang per bab (PRD §5.13).
const minSoalAsesmenUlangPerBab = 2;
const maksSoalAsesmenUlangPerBab = 3;

/// Persen minimal soal latihan `PEMAHAMAN_ISI` di bab Literasi (PRD §5.13).
const persenMinPemahamanIsi = 40;

/// Susunan soal satu bab: 10 soal latihan, 2–3 soal asesmen ulang, dan untuk
/// bab Literasi minimal 40% soal latihannya `PEMAHAMAN_ISI`.
HasilDomain<void> periksaSoalBab({
  required Kompetensi kompetensi,
  required List<JenisKompetensiSoal> jenisSoalLatihan,
  required int jumlahSoalAsesmenUlang,
}) {
  if (jenisSoalLatihan.length != jumlahSoalLatihanPerBab ||
      jumlahSoalAsesmenUlang < minSoalAsesmenUlangPerBab ||
      jumlahSoalAsesmenUlang > maksSoalAsesmenUlangPerBab) {
    return const Gagal(KodeGalat.jumlahSoalTidakSah);
  }
  if (kompetensi == Kompetensi.literasi) {
    final pemahaman = jenisSoalLatihan
        .where((j) => j == JenisKompetensiSoal.pemahamanIsi)
        .length;
    if (pemahaman * 100 < jenisSoalLatihan.length * persenMinPemahamanIsi) {
      return const Gagal(KodeGalat.pemahamanIsiKurang);
    }
  }
  return const Berhasil(null);
}

/// Satu KB = 1.024 byte.
const _kb = 1024;

/// Batas ukuran media dan paket (PRD §5.13), dalam byte.
const ukuranMaksAudioSoalByte = 50 * _kb;
const ukuranMaksGambarByte = 30 * _kb;
const ukuranMaksPaketBabByte = 1536 * _kb;

/// Media satu soal: soal Level 1 wajib punya audio prompt; audio ≤ 50 KB,
/// gambar ≤ 30 KB. Ukuran `null` berarti soal tidak punya berkas itu.
HasilDomain<void> periksaMediaSoal({
  required Level level,
  required int? ukuranAudioByte,
  int? ukuranGambarByte,
}) {
  if (level == Level.level1 && ukuranAudioByte == null) {
    return const Gagal(KodeGalat.audioWajib);
  }
  if ((ukuranAudioByte ?? 0) > ukuranMaksAudioSoalByte ||
      (ukuranGambarByte ?? 0) > ukuranMaksGambarByte) {
    return const Gagal(KodeGalat.berkasTerlaluBesar);
  }
  return const Berhasil(null);
}

/// Ukuran paket satu bab (JSON + gambar + audio) yang dihitung server saat
/// pengemasan; di atas 1.536 KB ditolak. Fungsi menerima ukuran byte setiap
/// bagian, bukan berkasnya.
HasilDomain<void> periksaUkuranPaket({
  required int ukuranJsonByte,
  required Iterable<int> ukuranGambarByte,
  required Iterable<int> ukuranAudioByte,
}) {
  final total =
      ukuranJsonByte +
      ukuranGambarByte.fold(0, (a, b) => a + b) +
      ukuranAudioByte.fold(0, (a, b) => a + b);
  return total > ukuranMaksPaketBabByte
      ? const Gagal(KodeGalat.paketTerlaluBesar)
      : const Berhasil(null);
}

/// Kuota siswa aktif per rombel (PRD §5.1, Permendikbudristek 47/2023).
const kuotaRombelMaksimal = 28;

/// Apakah satu siswa lagi boleh berstatus `AKTIF` di rombel yang statusnya
/// [statusSiswaRombel]. Hanya siswa `AKTIF` yang dihitung. [kuotaMaksimal]
/// adalah `rombel.kuota_maksimal` (1–28).
HasilDomain<void> periksaKuotaRombel(
  List<StatusKeanggotaan> statusSiswaRombel, {
  int kuotaMaksimal = kuotaRombelMaksimal,
}) {
  final aktif = statusSiswaRombel
      .where((s) => s == StatusKeanggotaan.aktif)
      .length;
  return aktif >= kuotaMaksimal
      ? const Gagal(KodeGalat.kuotaRombelPenuh)
      : const Berhasil(null);
}

/// Perubahan status keanggotaan satu siswa, termasuk anonimisasi (PRD §5.11,
/// ADR-0011). Urutan pemeriksaan: peran pelaku (403), siswa sudah
/// dianonimkan (422), anonimisasi siswa `AKTIF` (422), lalu kuota bila siswa
/// kembali ke `AKTIF` (422). [statusSiswaRombel] adalah status semua siswa
/// rombel itu, termasuk siswa ini.
HasilDomain<void> periksaUbahStatusKeanggotaan({
  required Peran pelaku,
  required JenisPerubahan jenis,
  required StatusKeanggotaan statusSekarang,
  required bool sudahDianonimkan,
  required List<StatusKeanggotaan> statusSiswaRombel,
  int kuotaMaksimal = kuotaRombelMaksimal,
}) {
  final peranBerhak = jenis == JenisPerubahan.anonimisasi
      ? Peran.kepalaSekolah
      : Peran.guruKelas;
  if (pelaku != peranBerhak) return const Gagal(KodeGalat.unauthorizedRole);
  if (sudahDianonimkan) return const Gagal(KodeGalat.siswaDianonimkan);
  if (jenis == JenisPerubahan.anonimisasi &&
      statusSekarang == StatusKeanggotaan.aktif) {
    return const Gagal(KodeGalat.prerequisiteNotMet);
  }
  if (jenis == JenisPerubahan.aktif &&
      statusSekarang != StatusKeanggotaan.aktif) {
    return periksaKuotaRombel(statusSiswaRombel, kuotaMaksimal: kuotaMaksimal);
  }
  return const Berhasil(null);
}

/// Asesmen awal, Token Sesi Asesmen, dan pengesahan asesmen ulang hanya untuk
/// siswa `AKTIF`; siswa lulus atau pindah → `ERR_PREREQUISITE_NOT_MET`.
HasilDomain<void> periksaSiswaAktif(StatusKeanggotaan status) =>
    status == StatusKeanggotaan.aktif
    ? const Berhasil(null)
    : const Gagal(KodeGalat.prerequisiteNotMet);

/// Panjang minimal kata sandi akun dewasa dan Perangkat Kelas (PRD §5.14).
const panjangMinKataSandi = 8;

/// Kata sandi saat akun dibuat: minimal 8 karakter (dihitung per karakter
/// Unicode).
HasilDomain<void> periksaKataSandi(String kataSandi) =>
    kataSandi.runes.length < panjangMinKataSandi
    ? const Gagal(KodeGalat.kataSandiTerlaluPendek)
    : const Berhasil(null);
