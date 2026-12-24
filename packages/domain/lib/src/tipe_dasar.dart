/// Tipe dasar domain JeniuzKids. Nama mengikuti `CONTEXT.md`; `kode` adalah
/// nilai yang tersimpan di PostgreSQL (CHECK di PRD §7) dan dikirim lewat API.
library;

T _dariKode<T extends Enum>(
  List<T> nilai,
  String Function(T) kodeDari,
  String kode,
  String namaTipe,
) {
  for (final e in nilai) {
    if (kodeDari(e) == kode) return e;
  }
  throw ArgumentError.value(kode, 'kode', 'bukan kode $namaTipe');
}

/// Jenjang buku bacaan BSKAP, dipetakan satu-satu ke [Level].
enum JenjangBskap {
  jenjangA('JENJANG_A'),
  jenjangB1B3('JENJANG_B1_B3'),
  jenjangC('JENJANG_C');

  const JenjangBskap(this.kode);
  final String kode;
}

/// Tingkat kemampuan TaRL siswa. Satu level berlaku untuk Literasi dan
/// Numerasi sekaligus (ADR-0006).
enum Level {
  level1('LEVEL_1', 1, JenjangBskap.jenjangA),
  level2('LEVEL_2', 2, JenjangBskap.jenjangB1B3),
  level3('LEVEL_3', 3, JenjangBskap.jenjangC);

  const Level(this.kode, this.urutan, this.jenjangBskap);
  final String kode;
  final int urutan;
  final JenjangBskap jenjangBskap;

  /// Level tujuan saat naik level; `null` untuk Level 3 (berikutnya Lulus Fase).
  Level? get berikutnya => urutan < values.length ? values[urutan] : null;

  static Level dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'Level');

  /// Seperti [dariKode], tetapi kode `null` (siswa belum asesmen awal)
  /// menjadi `null`.
  static Level? dariKodeOpsional(String? kode) =>
      kode == null ? null : dariKode(kode);
}

/// Ranah latihan. Setiap bab termasuk tepat satu kompetensi.
enum Kompetensi {
  literasi('LITERASI'),
  numerasi('NUMERASI');

  const Kompetensi(this.kode);
  final String kode;

  static Kompetensi dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'Kompetensi');
}

/// Status belajar siswa (PRD §5.5).
enum StatusBelajar {
  belumAsesmenAwal('BELUM_ASESMEN_AWAL'),
  berlatih('BERLATIH'),
  siapAsesmenUlang('SIAP_ASESMEN_ULANG'),
  remedialBab('REMEDIAL_BAB'),
  lulusFase('LULUS_FASE');

  const StatusBelajar(this.kode);
  final String kode;

  static StatusBelajar dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'StatusBelajar');
}

/// Asal ketuntasan sebuah bab: dari latihan atau dari asesmen ulang.
enum SumberTuntas {
  latihan('LATIHAN'),
  asesmen('ASESMEN');

  const SumberTuntas(this.kode);
  final String kode;

  static SumberTuntas dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'SumberTuntas');
}

/// Keputusan yang tercatat di riwayat asesmen (PRD §7 `keputusan_asesmen`).
enum KeputusanAsesmen {
  penetapanLevelAwal('PENETAPAN_LEVEL_AWAL'),
  naikLevel('NAIK_LEVEL'),
  lulusFase('LULUS_FASE'),
  tetapPadaLevelRemedial('TETAP_PADA_LEVEL_REMEDIAL');

  const KeputusanAsesmen(this.kode);
  final String kode;

  static KeputusanAsesmen dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'KeputusanAsesmen');
}

/// Status keanggotaan siswa di rombel (PRD §5.11).
enum StatusKeanggotaan {
  aktif('AKTIF'),
  lulus('LULUS'),
  pindah('PINDAH');

  const StatusKeanggotaan(this.kode);
  final String kode;

  static StatusKeanggotaan dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'StatusKeanggotaan');
}

/// Status persetujuan wali atas data anak (PRD §5.9).
enum StatusPersetujuan {
  menunggu('MENUNGGU'),
  disetujui('DISETUJUI'),
  dicabut('DICABUT');

  const StatusPersetujuan(this.kode);
  final String kode;

  static StatusPersetujuan dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'StatusPersetujuan');
}

/// Lima peran tetap. Tidak ada peran admin. Wali tersimpan sebagai
/// `ORANG_TUA` di DB (PRD §3).
enum Peran {
  guruKelas('GURU_KELAS'),
  wali('ORANG_TUA'),
  relawanTbm('RELAWAN_TBM'),
  kepalaSekolah('KEPALA_SEKOLAH'),
  perangkatKelas('PERANGKAT_KELAS');

  const Peran(this.kode);
  final String kode;

  static Peran dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'Peran');
}

/// Jenis kompetensi yang diuji satu soal (PRD §7 `jenis_kompetensi_soal`).
enum JenisKompetensiSoal {
  dekodeKata('DEKODE_KATA'),
  pemahamanIsi('PEMAHAMAN_ISI'),
  hitungDasar('HITUNG_DASAR'),
  ceritaKontekstual('CERITA_KONTEKSTUAL');

  const JenisKompetensiSoal(this.kode);
  final String kode;

  static JenisKompetensiSoal dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'JenisKompetensiSoal');
}

/// Kegunaan satu soal (PRD §7 `peruntukan_soal`).
enum PeruntukanSoal {
  asesmenAwal('ASESMEN_AWAL'),
  latihanBab('LATIHAN_BAB'),
  asesmenUlang('ASESMEN_ULANG');

  const PeruntukanSoal(this.kode);
  final String kode;

  static PeruntukanSoal dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'PeruntukanSoal');
}

/// Jenis Jejak Perubahan (PRD §7 `jenis_perubahan`, ADR-0011): perubahan
/// status keanggotaan ke status tujuan, atau anonimisasi.
enum JenisPerubahan {
  aktif('AKTIF'),
  lulus('LULUS'),
  pindah('PINDAH'),
  anonimisasi('ANONIMISASI');

  const JenisPerubahan(this.kode);
  final String kode;

  static JenisPerubahan dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'JenisPerubahan');
}

/// Status sesi asesmen ulang (PRD §5.6; ADR-0005); `kode` sama dengan CHECK
/// `status_sesi` PRD §7.
enum StatusSesi {
  menunggu('MENUNGGU'),
  dikerjakan('DIKERJAKAN'),
  dikirim('DIKIRIM'),
  disahkan('DISAHKAN'),
  kedaluwarsa('KEDALUWARSA');

  const StatusSesi(this.kode);
  final String kode;

  /// Token sesi yang aktif masih memegang tempat di `uq_token_aktif`.
  bool get aktif => this == menunggu || this == dikerjakan;

  /// Jawaban sudah dikirim, jadi skor per bab boleh dilihat guru.
  bool get adaJawaban => this == dikirim || this == disahkan;

  static StatusSesi dariKode(String kode) =>
      _dariKode(values, (e) => e.kode, kode, 'StatusSesi');
}
