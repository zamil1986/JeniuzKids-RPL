# shellcheck shell=sh
# Sumber (source) berkas ini agar server yang dijalankan di HOST membaca
# konfigurasi basis data dari .env root, sama dengan yang dipakai compose.yaml:
#
#   . ./jeniuzkids_server/env-lokal.sh   # dari root repo (atau set JENIUZKIDS_ROOT)
#   (cd jeniuzkids_server && dart test)
#
# Server di dalam compose tidak memakai berkas ini; compose.yaml mengisi
# variabel yang sama dari .env. Dipakai juga oleh ./periksa.

# Root repo: JENIUZKIDS_ROOT, atau folder kerja, atau induknya (bila
# di-source dari dalam jeniuzkids_server/).
if [ -n "${JENIUZKIDS_ROOT:-}" ]; then
  _env_lokal_root=$JENIUZKIDS_ROOT
elif [ -f ./.env ] || [ ! -f ../.env ]; then
  _env_lokal_root=$(pwd)
else
  _env_lokal_root=$(cd .. && pwd)
fi
if [ ! -f "$_env_lokal_root/.env" ]; then
  echo "env-lokal: $_env_lokal_root/.env tidak ada. Salin dulu: cp .env.example .env" >&2
  return 1 2>/dev/null || exit 1
fi

set -a
# shellcheck disable=SC1091
. "$_env_lokal_root/.env"
set +a

export SERVERPOD_DATABASE_HOST=localhost
export SERVERPOD_DATABASE_PORT="${POSTGRES_PORT:?isi POSTGRES_PORT di .env}"
export SERVERPOD_DATABASE_NAME="${POSTGRES_DB:?isi POSTGRES_DB di .env}"
export SERVERPOD_DATABASE_USER="${POSTGRES_USER:?isi POSTGRES_USER di .env}"
export SERVERPOD_PASSWORD_database="${POSTGRES_PASSWORD:?isi POSTGRES_PASSWORD di .env}"
export SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey="${JWT_HMAC_SHA512_KEY:?isi JWT_HMAC_SHA512_KEY di .env}"
export SERVERPOD_PASSWORD_jwtRefreshTokenHashPepper="${JWT_REFRESH_TOKEN_PEPPER:?isi JWT_REFRESH_TOKEN_PEPPER di .env}"
unset _env_lokal_root
