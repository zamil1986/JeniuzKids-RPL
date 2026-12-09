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
  prerequisiteNotMet('ERR_PREREQUISITE_NOT_MET', KategoriGalat.aturanBisnis),
  clinicalTermForbidden(
    'ERR_CLINICAL_TERM_FORBIDDEN',
    KategoriGalat.aturanBisnis,
  ),
  observasiWajib('ERR_OBSERVASI_WAJIB', KategoriGalat.aturanBisnis),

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
