BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "token_sesi_gagal" (
    "id" bigserial PRIMARY KEY,
    "id_perangkat" uuid NOT NULL,
    "waktu" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_token_sesi_gagal_perangkat" ON "token_sesi_gagal" USING btree ("id_perangkat", "waktu");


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
