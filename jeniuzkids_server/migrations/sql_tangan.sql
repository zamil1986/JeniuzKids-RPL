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
