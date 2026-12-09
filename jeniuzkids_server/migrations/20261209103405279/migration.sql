BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "jejak_perubahan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "jenis_perubahan" text NOT NULL,
    "id_pengguna_pelaku" uuid NOT NULL,
    "waktu" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "level_pembelajaran" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_level" text NOT NULL,
    "kode_jenjang_bskap" text NOT NULL,
    "nama_level_lapangan" text NOT NULL,
    "urutan_level" bigint NOT NULL,
    "syarat_progres_latihan" double precision NOT NULL DEFAULT 85.0,
    "syarat_nilai_asesmen" double precision NOT NULL DEFAULT 80.0
);

-- Indexes
CREATE UNIQUE INDEX "uq_level_id_level" ON "level_pembelajaran" USING btree ("id_level");
CREATE UNIQUE INDEX "uq_level_urutan" ON "level_pembelajaran" USING btree ("urutan_level");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "materi_bab" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_level" text NOT NULL,
    "kategori_kompetensi" text NOT NULL,
    "nomor_urut_bab" bigint NOT NULL,
    "judul_bab" text NOT NULL,
    "teks_bacaan" text,
    "ambang_lulus_bab" double precision NOT NULL DEFAULT 80.0,
    "ukuran_paket_kb" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "uq_bab_level_kompetensi_urut" ON "materi_bab" USING btree ("id_level", "kategori_kompetensi", "nomor_urut_bab");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pengguna" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "nama_lengkap" text NOT NULL,
    "no_hp_atau_username" text NOT NULL,
    "password_hash" text NOT NULL,
    "peran" text NOT NULL,
    "id_rombel_perangkat" uuid,
    "status_aktif" boolean NOT NULL DEFAULT true,
    "created_at" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "uq_pengguna_username" ON "pengguna" USING btree ("no_hp_atau_username");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "persetujuan_wali" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "status_persetujuan" text NOT NULL DEFAULT 'MENUNGGU'::text,
    "izin_berbagi_tbm" boolean NOT NULL DEFAULT false,
    "metode_persetujuan" text,
    "path_bukti_form" text,
    "waktu_persetujuan" timestamp without time zone,
    "waktu_izin_tbm_dicabut" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "uq_persetujuan_siswa" ON "persetujuan_wali" USING btree ("id_siswa");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "riwayat_asesmen" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "jenis_asesmen" text NOT NULL,
    "id_sesi" uuid,
    "id_level_diuji" text,
    "id_level_rekomendasi" text,
    "id_level_hasil" text,
    "id_guru_penguji" uuid NOT NULL,
    "skor_observasi_lisan" json,
    "skor_diagnostik" double precision,
    "rincian_skor_per_bab" json,
    "nilai_total" double precision NOT NULL,
    "keputusan_asesmen" text NOT NULL,
    "catatan_pedagogis_guru" text,
    "waktu_mulai" timestamp without time zone NOT NULL,
    "waktu_pengesahan" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "riwayat_latihan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_percobaan_lokal" uuid NOT NULL,
    "id_siswa" uuid NOT NULL,
    "id_bab" uuid NOT NULL,
    "id_pendamping" uuid,
    "id_perangkat" text NOT NULL,
    "skor_latihan" double precision NOT NULL,
    "is_tuntas" boolean NOT NULL,
    "waktu_kerja_asli" timestamp without time zone NOT NULL,
    "waktu_sinkron_server" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "uq_riwayat_percobaan_lokal" ON "riwayat_latihan" USING btree ("id_percobaan_lokal");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rombel" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "nama_rombel" text NOT NULL,
    "tingkat_kelas" bigint NOT NULL,
    "tahun_ajaran" text NOT NULL,
    "kuota_maksimal" bigint NOT NULL DEFAULT 28,
    "id_guru_wali" uuid NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sesi_asesmen_ulang" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "id_rombel" uuid NOT NULL,
    "id_level_diuji" text NOT NULL,
    "id_guru_pembuat" uuid NOT NULL,
    "token" text NOT NULL,
    "kedaluwarsa_pada" timestamp without time zone NOT NULL,
    "status_sesi" text NOT NULL DEFAULT 'MENUNGGU'::text,
    "id_perangkat_pengguna" uuid,
    "jawaban" json,
    "waktu_mulai" timestamp without time zone,
    "waktu_dikirim" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "siswa" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "nisn_lokal" text NOT NULL,
    "nama_lengkap" text NOT NULL,
    "nama_panggilan" text NOT NULL,
    "tanggal_lahir" timestamp without time zone,
    "pin_hash" text,
    "pin_salt" text,
    "id_rombel" uuid NOT NULL,
    "id_wali" uuid,
    "id_level_aktif" text,
    "status_belajar" text NOT NULL DEFAULT 'BELUM_ASESMEN_AWAL'::text,
    "persentase_progres" double precision NOT NULL DEFAULT 0.0,
    "jumlah_gagal_asesmen_beruntun" bigint NOT NULL DEFAULT 0,
    "perlu_pendampingan_khusus" boolean NOT NULL DEFAULT false,
    "status_keanggotaan" text NOT NULL DEFAULT 'AKTIF'::text,
    "dianonimkan_pada" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "uq_siswa_nisn_lokal" ON "siswa" USING btree ("nisn_lokal");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "soal" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_bab" uuid,
    "peruntukan_soal" text NOT NULL,
    "jenis_kompetensi_soal" text NOT NULL,
    "pertanyaan_teks" text NOT NULL,
    "teks_audio_prompt" text,
    "url_audio_prompt" text,
    "url_ilustrasi" text,
    "opsi_a" text NOT NULL,
    "opsi_b" text NOT NULL,
    "opsi_c" text NOT NULL,
    "kunci_jawaban" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "status_bab_siswa" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "id_bab" uuid NOT NULL,
    "skor_bab" double precision,
    "skor_asesmen_terakhir" double precision,
    "is_tuntas" boolean NOT NULL DEFAULT false,
    "sumber_tuntas" text,
    "wajib_ulang_remedial" boolean NOT NULL DEFAULT false,
    "waktu_remedial_ditetapkan" timestamp without time zone,
    "diperbarui_pada" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "uq_status_bab_siswa" ON "status_bab_siswa" USING btree ("id_siswa", "id_bab");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "jejak_perubahan"
    ADD CONSTRAINT "jejak_perubahan_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "jejak_perubahan"
    ADD CONSTRAINT "jejak_perubahan_fk_1"
    FOREIGN KEY("id_pengguna_pelaku")
    REFERENCES "pengguna"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "pengguna"
    ADD CONSTRAINT "pengguna_fk_0"
    FOREIGN KEY("id_rombel_perangkat")
    REFERENCES "rombel"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "persetujuan_wali"
    ADD CONSTRAINT "persetujuan_wali_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "riwayat_asesmen"
    ADD CONSTRAINT "riwayat_asesmen_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "riwayat_asesmen"
    ADD CONSTRAINT "riwayat_asesmen_fk_1"
    FOREIGN KEY("id_sesi")
    REFERENCES "sesi_asesmen_ulang"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "riwayat_asesmen"
    ADD CONSTRAINT "riwayat_asesmen_fk_2"
    FOREIGN KEY("id_guru_penguji")
    REFERENCES "pengguna"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "riwayat_latihan"
    ADD CONSTRAINT "riwayat_latihan_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "riwayat_latihan"
    ADD CONSTRAINT "riwayat_latihan_fk_1"
    FOREIGN KEY("id_bab")
    REFERENCES "materi_bab"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "riwayat_latihan"
    ADD CONSTRAINT "riwayat_latihan_fk_2"
    FOREIGN KEY("id_pendamping")
    REFERENCES "pengguna"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rombel"
    ADD CONSTRAINT "rombel_fk_0"
    FOREIGN KEY("id_guru_wali")
    REFERENCES "pengguna"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "sesi_asesmen_ulang"
    ADD CONSTRAINT "sesi_asesmen_ulang_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "sesi_asesmen_ulang"
    ADD CONSTRAINT "sesi_asesmen_ulang_fk_1"
    FOREIGN KEY("id_rombel")
    REFERENCES "rombel"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "sesi_asesmen_ulang"
    ADD CONSTRAINT "sesi_asesmen_ulang_fk_2"
    FOREIGN KEY("id_guru_pembuat")
    REFERENCES "pengguna"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "sesi_asesmen_ulang"
    ADD CONSTRAINT "sesi_asesmen_ulang_fk_3"
    FOREIGN KEY("id_perangkat_pengguna")
    REFERENCES "pengguna"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "siswa"
    ADD CONSTRAINT "siswa_fk_0"
    FOREIGN KEY("id_rombel")
    REFERENCES "rombel"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "siswa"
    ADD CONSTRAINT "siswa_fk_1"
    FOREIGN KEY("id_wali")
    REFERENCES "pengguna"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "soal"
    ADD CONSTRAINT "soal_fk_0"
    FOREIGN KEY("id_bab")
    REFERENCES "materi_bab"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "status_bab_siswa"
    ADD CONSTRAINT "status_bab_siswa_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "status_bab_siswa"
    ADD CONSTRAINT "status_bab_siswa_fk_1"
    FOREIGN KEY("id_bab")
    REFERENCES "materi_bab"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;


-- >>> SQL TANGAN JENIUZKIDS (PRD §7, ADR-0013)
--
-- CHECK, constraint lintas kolom, partial unique index, dan data tetap yang
-- tidak dihasilkan Serverpod. Sumber tunggalnya berkas ini
-- (migrations/sql_tangan.sql). Blok yang sama disalin ke migration.sql
-- migrasi yang memperkenalkannya dan ke definition.sql migrasi TERBARU,
-- karena basis data kosong dibangun dari definition.sql terbaru, bukan dari
-- rantai migration.sql. test/unit/sql_tangan_test.dart menjaga salinan itu.
--
-- Kode level ('LEVEL_1'..'LEVEL_3') dijaga dengan CHECK, bukan FK, karena
-- Serverpod mewajibkan id UUID di level_pembelajaran (ADR-0013).

ALTER TABLE "pengguna"
    ADD CONSTRAINT "chk_pengguna_peran" CHECK ("peran" IN
        ('GURU_KELAS', 'ORANG_TUA', 'RELAWAN_TBM', 'KEPALA_SEKOLAH', 'PERANGKAT_KELAS')),
    ADD CONSTRAINT "chk_perangkat_rombel" CHECK
        (("peran" = 'PERANGKAT_KELAS') = ("id_rombel_perangkat" IS NOT NULL));

ALTER TABLE "rombel"
    ADD CONSTRAINT "chk_rombel_tingkat_kelas" CHECK ("tingkat_kelas" BETWEEN 1 AND 6),
    ADD CONSTRAINT "chk_rombel_kuota_maksimal" CHECK ("kuota_maksimal" BETWEEN 1 AND 28);

ALTER TABLE "level_pembelajaran"
    ADD CONSTRAINT "chk_level_id_level" CHECK ("id_level" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_level_kode_jenjang" CHECK
        ("kode_jenjang_bskap" IN ('JENJANG_A', 'JENJANG_B1_B3', 'JENJANG_C')),
    ADD CONSTRAINT "chk_level_urutan" CHECK ("urutan_level" BETWEEN 1 AND 3),
    ADD CONSTRAINT "chk_level_syarat_progres" CHECK ("syarat_progres_latihan" = 85.00),
    ADD CONSTRAINT "chk_level_syarat_nilai" CHECK ("syarat_nilai_asesmen" = 80.00);

INSERT INTO "level_pembelajaran"
    ("id_level", "kode_jenjang_bskap", "nama_level_lapangan", "urutan_level")
VALUES
    ('LEVEL_1', 'JENJANG_A', 'Level 1 (Jenjang A)', 1),
    ('LEVEL_2', 'JENJANG_B1_B3', 'Level 2 (Jenjang B1–B3)', 2),
    ('LEVEL_3', 'JENJANG_C', 'Level 3 (Jenjang C)', 3);

ALTER TABLE "siswa"
    ADD CONSTRAINT "chk_siswa_id_level_aktif" CHECK
        ("id_level_aktif" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_siswa_status_belajar" CHECK ("status_belajar" IN
        ('BELUM_ASESMEN_AWAL', 'BERLATIH', 'SIAP_ASESMEN_ULANG', 'REMEDIAL_BAB', 'LULUS_FASE')),
    ADD CONSTRAINT "chk_siswa_persentase_progres" CHECK ("persentase_progres" BETWEEN 0 AND 100),
    ADD CONSTRAINT "chk_siswa_gagal_beruntun" CHECK ("jumlah_gagal_asesmen_beruntun" >= 0),
    ADD CONSTRAINT "chk_siswa_status_keanggotaan" CHECK
        ("status_keanggotaan" IN ('AKTIF', 'LULUS', 'PINDAH')),
    ADD CONSTRAINT "chk_asesmen_awal_level" CHECK (
        ("status_belajar" = 'BELUM_ASESMEN_AWAL' AND "id_level_aktif" IS NULL) OR
        ("status_belajar" <> 'BELUM_ASESMEN_AWAL' AND "id_level_aktif" IS NOT NULL)),
    ADD CONSTRAINT "chk_anonim" CHECK
        ("dianonimkan_pada" IS NULL OR "status_keanggotaan" <> 'AKTIF');

ALTER TABLE "persetujuan_wali"
    ADD CONSTRAINT "chk_persetujuan_status" CHECK
        ("status_persetujuan" IN ('MENUNGGU', 'DISETUJUI', 'DICABUT')),
    ADD CONSTRAINT "chk_persetujuan_metode" CHECK
        ("metode_persetujuan" IN ('CONSENT_DIGITAL_WALI', 'UNGGAHAN_FORM_FISIK'));

ALTER TABLE "materi_bab"
    ADD CONSTRAINT "chk_bab_id_level" CHECK ("id_level" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_bab_kategori_kompetensi" CHECK
        ("kategori_kompetensi" IN ('LITERASI', 'NUMERASI')),
    ADD CONSTRAINT "chk_bab_nomor_urut" CHECK ("nomor_urut_bab" >= 1),
    ADD CONSTRAINT "chk_bab_ambang_lulus" CHECK ("ambang_lulus_bab" BETWEEN 0 AND 100),
    ADD CONSTRAINT "chk_bab_ukuran_paket" CHECK
        ("ukuran_paket_kb" > 0 AND "ukuran_paket_kb" <= 1536);

ALTER TABLE "soal"
    ADD CONSTRAINT "chk_soal_peruntukan" CHECK
        ("peruntukan_soal" IN ('ASESMEN_AWAL', 'LATIHAN_BAB', 'ASESMEN_ULANG')),
    ADD CONSTRAINT "chk_soal_jenis_kompetensi" CHECK ("jenis_kompetensi_soal" IN
        ('DEKODE_KATA', 'PEMAHAMAN_ISI', 'HITUNG_DASAR', 'CERITA_KONTEKSTUAL')),
    ADD CONSTRAINT "chk_soal_kunci_jawaban" CHECK ("kunci_jawaban" IN ('A', 'B', 'C')),
    ADD CONSTRAINT "chk_bab_peruntukan" CHECK
        (("peruntukan_soal" = 'ASESMEN_AWAL') = ("id_bab" IS NULL));

ALTER TABLE "riwayat_latihan"
    ADD CONSTRAINT "chk_riwayat_latihan_skor" CHECK ("skor_latihan" BETWEEN 0 AND 100);

ALTER TABLE "status_bab_siswa"
    ADD CONSTRAINT "chk_status_bab_skor" CHECK ("skor_bab" BETWEEN 0 AND 100),
    ADD CONSTRAINT "chk_status_bab_sumber_tuntas" CHECK
        ("sumber_tuntas" IN ('LATIHAN', 'ASESMEN')),
    ADD CONSTRAINT "chk_remedial" CHECK (NOT ("wajib_ulang_remedial" AND "is_tuntas")),
    ADD CONSTRAINT "chk_remedial_waktu" CHECK
        ("wajib_ulang_remedial" = ("waktu_remedial_ditetapkan" IS NOT NULL));

ALTER TABLE "sesi_asesmen_ulang"
    ADD CONSTRAINT "chk_sesi_id_level_diuji" CHECK
        ("id_level_diuji" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_sesi_token" CHECK ("token" ~ '^[0-9]{4}$'),
    ADD CONSTRAINT "chk_sesi_status" CHECK ("status_sesi" IN
        ('MENUNGGU', 'DIKERJAKAN', 'DIKIRIM', 'DISAHKAN', 'KEDALUWARSA'));

CREATE UNIQUE INDEX "uq_token_aktif" ON "sesi_asesmen_ulang" ("id_rombel", "token")
    WHERE "status_sesi" IN ('MENUNGGU', 'DIKERJAKAN');

ALTER TABLE "riwayat_asesmen"
    ADD CONSTRAINT "chk_asesmen_jenis_asesmen" CHECK
        ("jenis_asesmen" IN ('ASESMEN_AWAL', 'ASESMEN_ULANG')),
    ADD CONSTRAINT "chk_asesmen_level_diuji" CHECK
        ("id_level_diuji" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_asesmen_level_rekomendasi" CHECK
        ("id_level_rekomendasi" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_asesmen_level_hasil" CHECK
        ("id_level_hasil" IN ('LEVEL_1', 'LEVEL_2', 'LEVEL_3')),
    ADD CONSTRAINT "chk_asesmen_nilai_total" CHECK ("nilai_total" BETWEEN 0 AND 100),
    ADD CONSTRAINT "chk_asesmen_keputusan" CHECK ("keputusan_asesmen" IN
        ('PENETAPAN_LEVEL_AWAL', 'NAIK_LEVEL', 'LULUS_FASE', 'TETAP_PADA_LEVEL_REMEDIAL')),
    -- Asesmen awal selalu menetapkan level, jadi id_level_hasil wajib terisi.
    ADD CONSTRAINT "chk_jenis" CHECK (
        ("jenis_asesmen" = 'ASESMEN_AWAL' AND "id_sesi" IS NULL AND "id_level_diuji" IS NULL
            AND "id_level_rekomendasi" IS NOT NULL AND "id_level_hasil" IS NOT NULL) OR
        ("jenis_asesmen" = 'ASESMEN_ULANG' AND "id_sesi" IS NOT NULL AND "id_level_diuji" IS NOT NULL
            AND "rincian_skor_per_bab" IS NOT NULL)),
    ADD CONSTRAINT "chk_override_bercatatan" CHECK (
        "jenis_asesmen" <> 'ASESMEN_AWAL'
        OR "id_level_hasil" IS NOT DISTINCT FROM "id_level_rekomendasi"
        OR "catatan_pedagogis_guru" IS NOT NULL);

ALTER TABLE "jejak_perubahan"
    ADD CONSTRAINT "chk_jejak_jenis_perubahan" CHECK
        ("jenis_perubahan" IN ('AKTIF', 'LULUS', 'PINDAH', 'ANONIMISASI'));

-- <<< SQL TANGAN JENIUZKIDS

--
-- MIGRATION VERSION FOR jeniuzkids
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('jeniuzkids', '20261209103405279', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261209103405279', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
