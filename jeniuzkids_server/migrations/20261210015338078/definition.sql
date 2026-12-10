BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class JejakPerubahan as table jejak_perubahan
--
CREATE TABLE "jejak_perubahan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "id_siswa" uuid NOT NULL,
    "jenis_perubahan" text NOT NULL,
    "id_pengguna_pelaku" uuid NOT NULL,
    "waktu" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class LevelPembelajaran as table level_pembelajaran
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
-- Class LoginGagal as table login_gagal
--
CREATE TABLE "login_gagal" (
    "id" bigserial PRIMARY KEY,
    "username" text NOT NULL,
    "waktu" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_login_gagal_username" ON "login_gagal" USING btree ("username", "waktu");

--
-- Class MateriBab as table materi_bab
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
-- Class Pengguna as table pengguna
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
-- Class PersetujuanWali as table persetujuan_wali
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
-- Class RiwayatAsesmen as table riwayat_asesmen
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
-- Class RiwayatLatihan as table riwayat_latihan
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
-- Class Rombel as table rombel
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
-- Class SesiAsesmenUlang as table sesi_asesmen_ulang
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
-- Class Siswa as table siswa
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
-- Class Soal as table soal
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
-- Class StatusBabSiswa as table status_bab_siswa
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
-- Class TokenSesiGagal as table token_sesi_gagal
--
CREATE TABLE "token_sesi_gagal" (
    "id" bigserial PRIMARY KEY,
    "id_perangkat" uuid NOT NULL,
    "waktu" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_token_sesi_gagal_perangkat" ON "token_sesi_gagal" USING btree ("id_perangkat", "waktu");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "jejak_perubahan" table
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
-- Foreign relations for "pengguna" table
--
ALTER TABLE ONLY "pengguna"
    ADD CONSTRAINT "pengguna_fk_0"
    FOREIGN KEY("id_rombel_perangkat")
    REFERENCES "rombel"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "persetujuan_wali" table
--
ALTER TABLE ONLY "persetujuan_wali"
    ADD CONSTRAINT "persetujuan_wali_fk_0"
    FOREIGN KEY("id_siswa")
    REFERENCES "siswa"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "riwayat_asesmen" table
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
-- Foreign relations for "riwayat_latihan" table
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
-- Foreign relations for "rombel" table
--
ALTER TABLE ONLY "rombel"
    ADD CONSTRAINT "rombel_fk_0"
    FOREIGN KEY("id_guru_wali")
    REFERENCES "pengguna"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "sesi_asesmen_ulang" table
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
-- Foreign relations for "siswa" table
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
-- Foreign relations for "soal" table
--
ALTER TABLE ONLY "soal"
    ADD CONSTRAINT "soal_fk_0"
    FOREIGN KEY("id_bab")
    REFERENCES "materi_bab"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "status_bab_siswa" table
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

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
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
    VALUES ('jeniuzkids', '20261210015338078', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261210015338078', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
