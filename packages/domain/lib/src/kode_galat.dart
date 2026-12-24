/// Kategori galat bisnis. Angkanya sama dengan PRD §8: 403 tidak berhak,
/// 422 aturan bisnis/prasyarat, 429 terlalu banyak percobaan.
enum KategoriGalat {
  tidakBerhak(403),
  aturanBisnis(422),
  terlaluBanyakPercobaan(429);

  const KategoriGalat(this.angka);
  final int angka;
}

/// Kode galat `ERR_*` sebagai nilai domain. Server memetakannya ke exception
/// terserialisasi `GalatJeniuzKids { kode, kategori, pesan }`.
enum KodeGalat {
  unauthorizedRole('ERR_UNAUTHORIZED_ROLE', KategoriGalat.tidakBerhak),
  tidakBerhak('ERR_TIDAK_BERHAK', KategoriGalat.tidakBerhak),

  /// Username, no. HP, atau kata sandi salah, atau akun nonaktif. Sengaja
  /// tidak membedakan penyebabnya.
  loginGagal('ERR_LOGIN_GAGAL', KategoriGalat.tidakBerhak),
  prerequisiteNotMet('ERR_PREREQUISITE_NOT_MET', KategoriGalat.aturanBisnis),
  clinicalTermForbidden(
    'ERR_CLINICAL_TERM_FORBIDDEN',
    KategoriGalat.aturanBisnis,
  ),
  observasiWajib('ERR_OBSERVASI_WAJIB', KategoriGalat.aturanBisnis),

  /// Level asesmen awal yang disahkan berbeda dari rekomendasi tanpa catatan
  /// pedagogis (PRD §5.2).
  catatanPedagogisWajib(
    'ERR_CATATAN_PEDAGOGIS_WAJIB',
    KategoriGalat.aturanBisnis,
  ),

  /// Bab Literasi dengan < 40% soal latihan `PEMAHAMAN_ISI` (PRD §5.13).
  pemahamanIsiKurang('ERR_PEMAHAMAN_ISI_KURANG', KategoriGalat.aturanBisnis),

  /// Bab tidak berisi tepat 10 soal latihan dan 2–3 soal asesmen ulang.
  jumlahSoalTidakSah('ERR_JUMLAH_SOAL_TIDAK_SAH', KategoriGalat.aturanBisnis),

  /// Soal Level 1 tanpa file audio prompt (PRD §5.13).
  audioWajib('ERR_AUDIO_WAJIB', KategoriGalat.aturanBisnis),

  /// Audio soal > 50 KB atau gambar > 30 KB (PRD §5.13).
  berkasTerlaluBesar('ERR_BERKAS_TERLALU_BESAR', KategoriGalat.aturanBisnis),

  /// Paket bab > 1.536 KB (PRD §5.13).
  paketTerlaluBesar('ERR_PAKET_TERLALU_BESAR', KategoriGalat.aturanBisnis),

  /// Siswa aktif melebihi kuota rombel (PRD §5.1).
  kuotaRombelPenuh('ERR_KUOTA_ROMBEL_PENUH', KategoriGalat.aturanBisnis),

  /// Status keanggotaan siswa yang sudah dianonimkan tidak bisa diubah
  /// (PRD §5.11).
  siswaDianonimkan('ERR_SISWA_DIANONIMKAN', KategoriGalat.aturanBisnis),

  /// Kata sandi akun kurang dari 8 karakter (PRD §5.14).
  kataSandiTerlaluPendek(
    'ERR_KATA_SANDI_TERLALU_PENDEK',
    KategoriGalat.aturanBisnis,
  ),

  /// Username atau no. HP sudah dipakai akun lain (PRD §5.14).
  usernameTerpakai('ERR_USERNAME_TERPAKAI', KategoriGalat.aturanBisnis),

  /// NISN atau nomor lokal sudah dipakai siswa lain (PRD §5.1).
  nisnGanda('ERR_NISN_GANDA', KategoriGalat.aturanBisnis),

  /// Nama yang diketik kepala sekolah untuk mengonfirmasi anonimisasi tidak
  /// sama dengan nama siswa (PRD §5.11).
  konfirmasiNamaTidakCocok(
    'ERR_KONFIRMASI_NAMA_TIDAK_COCOK',
    KategoriGalat.aturanBisnis,
  ),

  /// Isian kosong, terlalu panjang, atau salah bentuk (mis. PIN bukan 4
  /// angka) yang tidak punya kode sendiri.
  masukanTidakSah('ERR_MASUKAN_TIDAK_SAH', KategoriGalat.aturanBisnis),

  /// Fitur Mode Demo dipanggil saat `DEMO_MODE` bukan `true` (PRD §4).
  modeDemoMati('ERR_MODE_DEMO_MATI', KategoriGalat.tidakBerhak),

  /// Login 5 kali gagal per 15 menit (PRD §5.14).
  terlaluBanyakPercobaan(
    'ERR_TERLALU_BANYAK_PERCOBAAN',
    KategoriGalat.terlaluBanyakPercobaan,
  );

  const KodeGalat(this.kode, this.kategori);
  final String kode;
  final KategoriGalat kategori;

  static KodeGalat dariKode(String kode) {
    for (final g in values) {
      if (g.kode == kode) return g;
    }
    throw ArgumentError.value(kode, 'kode', 'bukan kode galat JeniuzKids');
  }
}
