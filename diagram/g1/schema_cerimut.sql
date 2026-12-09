CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE pengguna (
    id_pengguna UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_lengkap VARCHAR(100) NOT NULL,
    no_hp_atau_username VARCHAR(30) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    peran VARCHAR(20) NOT NULL CHECK (peran IN
        ('GURU_KELAS','ORANG_TUA','RELAWAN_TBM','KEPALA_SEKOLAH','PERANGKAT_KELAS')),   -- [DEV] + PERANGKAT_KELAS
    id_rombel_perangkat UUID NULL,                                                    -- [DEV] FK ditambah setelah rombel dibuat
    status_aktif BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE rombel (
    id_rombel UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_rombel VARCHAR(30) NOT NULL,
    tingkat_kelas SMALLINT NOT NULL CHECK (tingkat_kelas BETWEEN 1 AND 6),
    tahun_ajaran VARCHAR(9) NOT NULL,
    kuota_maksimal SMALLINT NOT NULL DEFAULT 28 CHECK (kuota_maksimal BETWEEN 1 AND 28),
    id_guru_wali UUID NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT
);

ALTER TABLE pengguna
    ADD CONSTRAINT fk_rombel_perangkat FOREIGN KEY (id_rombel_perangkat) REFERENCES rombel(id_rombel),
    ADD CONSTRAINT chk_perangkat_rombel CHECK ((peran = 'PERANGKAT_KELAS') = (id_rombel_perangkat IS NOT NULL));

CREATE TABLE level_pembelajaran (
    id_level VARCHAR(15) PRIMARY KEY CHECK (id_level IN ('LEVEL_1','LEVEL_2','LEVEL_3')),
    kode_jenjang_bskap VARCHAR(20) NOT NULL CHECK (kode_jenjang_bskap IN ('JENJANG_A','JENJANG_B1_B3','JENJANG_C')),
    nama_level_lapangan VARCHAR(60) NOT NULL,
    urutan_level SMALLINT NOT NULL UNIQUE CHECK (urutan_level BETWEEN 1 AND 3),
    syarat_progres_latihan NUMERIC(5,2) NOT NULL DEFAULT 85.00 CHECK (syarat_progres_latihan = 85.00),
    syarat_nilai_asesmen NUMERIC(5,2) NOT NULL DEFAULT 80.00 CHECK (syarat_nilai_asesmen = 80.00)
);

CREATE TABLE siswa (
    id_siswa UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nisn_lokal VARCHAR(20) NOT NULL UNIQUE,                 -- pseudonim setelah anonimisasi
    nama_lengkap VARCHAR(100) NOT NULL,
    nama_panggilan VARCHAR(30) NOT NULL,
    tanggal_lahir DATE NULL,                                -- [DEV] NULL setelah anonimisasi
    pin_hash VARCHAR(128) NULL,                             -- [DEV] PBKDF2, NULL setelah anonimisasi
    pin_salt VARCHAR(64) NULL,                              -- [DEV]
    id_rombel UUID NOT NULL REFERENCES rombel(id_rombel) ON DELETE RESTRICT,
    id_wali UUID NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT,   -- [DEV] NULL setelah anonimisasi
    id_level_aktif VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),
    status_belajar VARCHAR(25) NOT NULL DEFAULT 'BELUM_ASESMEN_AWAL'
        CHECK (status_belajar IN ('BELUM_ASESMEN_AWAL','BERLATIH','SIAP_ASESMEN_ULANG','REMEDIAL_BAB','LULUS_FASE')),
    persentase_progres NUMERIC(5,2) NOT NULL DEFAULT 0.00 CHECK (persentase_progres BETWEEN 0 AND 100), -- cache, dihitung dari status_bab_siswa
    jumlah_gagal_asesmen_beruntun SMALLINT NOT NULL DEFAULT 0 CHECK (jumlah_gagal_asesmen_beruntun >= 0),
    perlu_pendampingan_khusus BOOLEAN NOT NULL DEFAULT FALSE,
    status_keanggotaan VARCHAR(10) NOT NULL DEFAULT 'AKTIF'
        CHECK (status_keanggotaan IN ('AKTIF','LULUS','PINDAH')),                -- [DEV] ganti status_aktif
    dianonimkan_pada TIMESTAMPTZ NULL,                                           -- [DEV]
    CONSTRAINT chk_asesmen_awal_level CHECK (
        (status_belajar = 'BELUM_ASESMEN_AWAL' AND id_level_aktif IS NULL) OR
        (status_belajar <> 'BELUM_ASESMEN_AWAL' AND id_level_aktif IS NOT NULL)),
    CONSTRAINT chk_anonim CHECK (dianonimkan_pada IS NULL OR status_keanggotaan <> 'AKTIF')
);
-- [DEV] kolom disahkan_oleh_id_guru dihapus: guru pengesah sudah tercatat di riwayat_asesmen.

CREATE TABLE persetujuan_wali (
    id_persetujuan UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL UNIQUE REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    -- [DEV] id_wali dihapus (duplikat siswa.id_wali)
    status_persetujuan VARCHAR(20) NOT NULL DEFAULT 'MENUNGGU'
        CHECK (status_persetujuan IN ('MENUNGGU','DISETUJUI','DICABUT')),
    izin_berbagi_tbm BOOLEAN NOT NULL DEFAULT FALSE,
    metode_persetujuan VARCHAR(25) NULL
        CHECK (metode_persetujuan IN ('CONSENT_DIGITAL_WALI','UNGGAHAN_FORM_FISIK')),  -- [DEV] NULL selama MENUNGGU
    path_bukti_form VARCHAR(255) NULL,                                              -- [DEV] kunci storage, bukan URL publik
    waktu_persetujuan TIMESTAMPTZ NULL,
    waktu_izin_tbm_dicabut TIMESTAMPTZ NULL                                         -- [DEV] aturan revokasi offline
);

CREATE TABLE materi_bab (
    id_bab UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_level VARCHAR(15) NOT NULL REFERENCES level_pembelajaran(id_level) ON DELETE RESTRICT,
    kategori_kompetensi VARCHAR(15) NOT NULL CHECK (kategori_kompetensi IN ('LITERASI','NUMERASI')),
    nomor_urut_bab SMALLINT NOT NULL CHECK (nomor_urut_bab >= 1),
    judul_bab VARCHAR(120) NOT NULL,
    teks_bacaan TEXT NULL,
    ambang_lulus_bab NUMERIC(5,2) NOT NULL DEFAULT 80.00 CHECK (ambang_lulus_bab BETWEEN 0 AND 100),
    ukuran_paket_kb INTEGER NOT NULL CHECK (ukuran_paket_kb > 0 AND ukuran_paket_kb <= 1536),  -- dihitung server
    UNIQUE (id_level, kategori_kompetensi, nomor_urut_bab)
);

CREATE TABLE soal (
    id_soal UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_bab UUID NULL REFERENCES materi_bab(id_bab) ON DELETE CASCADE,          -- [DEV] NULL untuk ASESMEN_AWAL
    -- [DEV] id_level dihapus (duplikat materi_bab.id_level)
    peruntukan_soal VARCHAR(20) NOT NULL CHECK (peruntukan_soal IN ('ASESMEN_AWAL','LATIHAN_BAB','ASESMEN_ULANG')),
    jenis_kompetensi_soal VARCHAR(25) NOT NULL
        CHECK (jenis_kompetensi_soal IN ('DEKODE_KATA','PEMAHAMAN_ISI','HITUNG_DASAR','CERITA_KONTEKSTUAL')),
    pertanyaan_teks TEXT NOT NULL,
    teks_audio_prompt TEXT NULL,                                                  -- [DEV] dibacakan TTS
    url_audio_prompt VARCHAR(255) NULL,                                           -- opsional (Opus <= 50 KB)
    url_ilustrasi VARCHAR(255) NULL,
    opsi_a VARCHAR(150) NOT NULL,
    opsi_b VARCHAR(150) NOT NULL,
    opsi_c VARCHAR(150) NOT NULL,
    kunci_jawaban CHAR(1) NOT NULL CHECK (kunci_jawaban IN ('A','B','C')),
    CONSTRAINT chk_bab_peruntukan CHECK ((peruntukan_soal = 'ASESMEN_AWAL') = (id_bab IS NULL))
);
-- Kewajiban audio untuk soal Level 1 divalidasi di modul materi (level tidak lagi tersimpan di tabel soal).

CREATE TABLE riwayat_latihan (                                                    -- append-only
    id_riwayat_latihan UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_percobaan_lokal UUID NOT NULL UNIQUE,
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_bab UUID NOT NULL REFERENCES materi_bab(id_bab) ON DELETE RESTRICT,
    id_pendamping UUID NULL REFERENCES pengguna(id_pengguna) ON DELETE SET NULL,
    id_perangkat VARCHAR(64) NOT NULL,                                            -- [DEV] "terakhir sinkron per perangkat"
    skor_latihan NUMERIC(5,2) NOT NULL CHECK (skor_latihan BETWEEN 0 AND 100),
    is_tuntas BOOLEAN NOT NULL,
    waktu_kerja_asli TIMESTAMPTZ NOT NULL,
    waktu_sinkron_server TIMESTAMPTZ NOT NULL DEFAULT NOW()
    -- [DEV] wajib_ulang_remedial & status_sinkron dihapus
);

CREATE TABLE status_bab_siswa (                                                   -- [DEV] tabel baru (ADR-0002)
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_bab UUID NOT NULL REFERENCES materi_bab(id_bab) ON DELETE RESTRICT,
    skor_bab NUMERIC(5,2) NULL CHECK (skor_bab BETWEEN 0 AND 100),                -- high-water mark latihan
    skor_asesmen_terakhir NUMERIC(5,2) NULL,
    is_tuntas BOOLEAN NOT NULL DEFAULT FALSE,
    sumber_tuntas VARCHAR(10) NULL CHECK (sumber_tuntas IN ('LATIHAN','ASESMEN')),
    wajib_ulang_remedial BOOLEAN NOT NULL DEFAULT FALSE,
    waktu_remedial_ditetapkan TIMESTAMPTZ NULL,
    diperbarui_pada TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (id_siswa, id_bab),
    CONSTRAINT chk_remedial CHECK (NOT (wajib_ulang_remedial AND is_tuntas)),
    CONSTRAINT chk_remedial_waktu CHECK (wajib_ulang_remedial = (waktu_remedial_ditetapkan IS NOT NULL))
);

CREATE TABLE sesi_asesmen_ulang (                                                 -- [DEV] tabel baru (ADR-0005)
    id_sesi UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_rombel UUID NOT NULL REFERENCES rombel(id_rombel),
    id_level_diuji VARCHAR(15) NOT NULL REFERENCES level_pembelajaran(id_level),
    id_guru_pembuat UUID NOT NULL REFERENCES pengguna(id_pengguna),
    token CHAR(4) NOT NULL CHECK (token ~ '^[0-9]{4}$'),
    kedaluwarsa_pada TIMESTAMPTZ NOT NULL,
    status_sesi VARCHAR(15) NOT NULL DEFAULT 'MENUNGGU'
        CHECK (status_sesi IN ('MENUNGGU','DIKERJAKAN','DIKIRIM','DISAHKAN','KEDALUWARSA')),
    id_perangkat_pengguna UUID NULL REFERENCES pengguna(id_pengguna),
    jawaban JSONB NULL,                                                           -- [{id_soal, jawaban}]
    waktu_mulai TIMESTAMPTZ NULL,
    waktu_dikirim TIMESTAMPTZ NULL
);
CREATE UNIQUE INDEX uq_token_aktif ON sesi_asesmen_ulang (id_rombel, token)
    WHERE status_sesi IN ('MENUNGGU','DIKERJAKAN');

CREATE TABLE riwayat_asesmen (
    id_asesmen UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    jenis_asesmen VARCHAR(20) NOT NULL CHECK (jenis_asesmen IN ('ASESMEN_AWAL','ASESMEN_ULANG')),
    id_sesi UUID NULL REFERENCES sesi_asesmen_ulang(id_sesi),                     -- [DEV] wajib untuk ASESMEN_ULANG
    id_level_diuji VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),      -- [DEV] NULL untuk ASESMEN_AWAL
    id_level_rekomendasi VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),-- [DEV] ASESMEN_AWAL
    id_level_hasil VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),      -- [DEV] NULL bila LULUS_FASE
    id_guru_penguji UUID NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT,
    skor_observasi_lisan JSONB NULL,
    skor_diagnostik NUMERIC(5,2) NULL,                                             -- [DEV] ASESMEN_AWAL
    rincian_skor_per_bab JSONB NULL,                                              -- [DEV] NULL untuk ASESMEN_AWAL
    nilai_total NUMERIC(5,2) NOT NULL CHECK (nilai_total BETWEEN 0 AND 100),
    keputusan_asesmen VARCHAR(30) NOT NULL
        CHECK (keputusan_asesmen IN ('PENETAPAN_LEVEL_AWAL','NAIK_LEVEL','LULUS_FASE','TETAP_PADA_LEVEL_REMEDIAL')),
    catatan_pedagogis_guru TEXT NULL,
    waktu_mulai TIMESTAMPTZ NOT NULL,                                             -- [DEV] MD-01
    waktu_pengesahan TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_jenis CHECK (
        (jenis_asesmen = 'ASESMEN_AWAL'  AND id_sesi IS NULL AND id_level_diuji IS NULL AND id_level_rekomendasi IS NOT NULL) OR
        (jenis_asesmen = 'ASESMEN_ULANG' AND id_sesi IS NOT NULL AND id_level_diuji IS NOT NULL AND rincian_skor_per_bab IS NOT NULL)),
    CONSTRAINT chk_override_bercatatan CHECK (
        jenis_asesmen <> 'ASESMEN_AWAL' OR id_level_hasil = id_level_rekomendasi OR catatan_pedagogis_guru IS NOT NULL)
);
