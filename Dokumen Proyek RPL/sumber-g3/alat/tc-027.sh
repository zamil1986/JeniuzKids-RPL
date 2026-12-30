#!/bin/bash
# Bagian laptop untuk TC-027 (7 hari tanpa internet). Panduannya: ../TC-027.md
#
#   alat/tc-027.sh cek         keadaan server; tidak mengubah apa pun
#   alat/tc-027.sh cadangkan   26 Des, SESUDAH mode pesawat menyala
#   alat/tc-027.sh pulihkan    2 Jan, SEBELUM mode pesawat dimatikan
#   alat/tc-027.sh hasil       percobaan Budi yang masuk sesudah cadangan; tidak mengubah apa pun
#
# Cadangan berisi hash sandi, hash PIN, dan token login, jadi disimpan di luar repo publik.
set -euo pipefail
cd "$(dirname "$0")/../../.."

DIR=${CADANGAN_DIR:-$HOME/JeniuzKids-TC027}
DUMP=$DIR/tc027.dump
CATATAN=$DIR/tc027.env
WALI=wali_slamet
ANAK='Budi Raharjo'

gagal() { echo "BERHENTI: $*" >&2; exit 1; }
jam() { TZ=Asia/Jakarta date -r "$1" '+%d-%m-%Y %H:%M WIB' 2>/dev/null || TZ=Asia/Jakarta date -d "@$1" '+%d-%m-%Y %H:%M WIB'; }
yakin() { local j; read -r -p "$1 Ketik YA: " j || true; [ "$j" = YA ] || gagal "dibatalkan, tidak ada yang diubah."; }

ENV_FILE=${COMPOSE_ENV_FILES:-.env}
[ -f "$ENV_FILE" ] || gagal "$ENV_FILE belum ada. Jalankan: cp .env.example .env"
set -a
# shellcheck disable=SC1090
. "$ENV_FILE"
set +a
URL=http://localhost:${SERVER_PORT:-8080}/readyz

pg() { docker compose exec -T postgres "$@"; }
sql() { local db=$1; shift; pg psql -U "$POSTGRES_USER" -d "$db" -v ON_ERROR_STOP=1 -At -F ' | ' "$@" </dev/null; }
simpan() { pg pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" -Fc </dev/null >"$1.sebagian" && mv "$1.sebagian" "$1"; }
isi_ulang() { pg pg_restore -U "$POSTGRES_USER" -d "$1" --exit-on-error <"$DUMP"; }
kunci_jwt() { printf '%s|%s' "$JWT_HMAC_SHA512_KEY" "$JWT_REFRESH_TOKEN_PEPPER" | shasum -a 256 | cut -c1-16; }
siap() { curl -fsS -o /dev/null --max-time 5 "$URL" 2>/dev/null; }

# Satu baris yang harus sama persis antara basis data asli dan cadangannya.
SIDIK="select (select count(*) from siswa), (select count(*) from riwayat_latihan),
  (select count(*) from serverpod_auth_core_jwt_refresh_token),
  (select string_agg(id::text, ',' order by id) from pengguna where no_hp_atau_username = '$WALI')"
# Umur (menit) sesi masuk wali yang terakhir dipakai; kosong bila belum pernah masuk.
UMUR_SESI="select floor(extract(epoch from (now() at time zone 'UTC') - max(t.\"lastUpdatedAt\")) / 60)
  from serverpod_auth_core_jwt_refresh_token t join pengguna p on p.id = t.\"authUserId\"
  where p.no_hp_atau_username = '$WALI'"

cek() {
  siap || gagal "server tidak menjawab di $URL."
  echo "Server       : siap di port ${SERVER_PORT:-8080}"
  echo "Kode repo    : $(git rev-parse --short HEAD) ($(git branch --show-current))"
  local wadah; wadah=$(docker compose ps -q server)
  echo "Image server : dibangun $(docker image inspect "$(docker inspect "$wadah" --format '{{.Image}}')" --format '{{.Created}}' | cut -c1-16)"
  local repo db
  repo=$(find jeniuzkids_server/migrations -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort | tail -1)
  db=$(sql "$POSTGRES_DB" -c "select version from serverpod_migrations where module = 'jeniuzkids'")
  [ "$repo" = "$db" ] || gagal "server memakai kode lama (migrasi $db, repo $repo). Bangun ulang: docker compose up -d --build --wait"
  echo "Migrasi      : $db (sama dengan repo)"
  sql "$POSTGRES_DB" -c "select 'Budi         : ' || status_belajar || ', progres ' || persentase_progres || '%' from siswa where nama_lengkap = '$ANAK'"
  local umur; umur=$(sql "$POSTGRES_DB" -c "$UMUR_SESI")
  if [ -n "$umur" ]; then echo "Sesi wali    : terakhir dipakai $umur menit lalu"; else echo "Sesi wali    : belum ada HP yang masuk"; fi
}

cadangkan() {
  cek
  [ ! -e "$DUMP" ] || gagal "cadangan sudah ada di $DUMP. Pindahkan dulu bila memang mau mengulang dari awal."
  local umur; umur=$(sql "$POSTGRES_DB" -c "$UMUR_SESI")
  [ -n "$umur" ] || gagal "belum ada HP yang masuk sebagai $WALI. Masuk dulu di HP, unduh paket, lalu nyalakan mode pesawat."
  [ "$umur" -le 60 ] || gagal "sesi $WALI terakhir dipakai $umur menit lalu. Pastikan HP uji masuk ke server INI, lalu ulangi."
  yakin "Mode pesawat di HP uji sudah menyala dan Wi-Fi-nya mati?"

  mkdir -p "$DIR"; chmod 700 "$DIR"; umask 077
  local asli salinan mulai coba=tc027_coba
  asli=$(sql "$POSTGRES_DB" -c "$SIDIK")
  mulai=$(date +%s)
  simpan "$DUMP"
  # Cadangan yang belum pernah dipulihkan belum tentu bisa dipakai, jadi langsung dicoba.
  sql postgres -c "drop database if exists $coba" -c "create database $coba" >/dev/null 2>&1
  isi_ulang "$coba"
  salinan=$(sql "$coba" -c "$SIDIK")
  sql postgres -c "drop database $coba" >/dev/null
  [ "$asli" = "$salinan" ] || { mv "$DUMP" "$DUMP.rusak"; gagal "isi cadangan berbeda dari aslinya. Ulangi."; }
  {
    echo "MULAI=$mulai"
    echo "KUNCI=$(kunci_jwt)"
    echo "COMMIT=$(git rev-parse --short HEAD)"
    echo "SIDIK_ASLI='$asli'"
  } >"$CATATAN"
  echo
  echo "CADANGAN SIAP, dan sudah dicoba dipulihkan: $DUMP"
  echo "Dibuat          : $(jam "$mulai")"
  echo "Genap 7 x 24 jam: $(jam $((mulai + 604800)))"
  echo "Paling lambat   : $(jam $((mulai + 1123200))) (sesudahnya sesi masuk di HP kedaluwarsa)"
}

pulihkan() {
  [ -f "$DUMP" ] && [ -f "$CATATAN" ] || gagal "cadangan tidak ditemukan di $DIR."
  # shellcheck disable=SC1090
  . "$CATATAN"
  [ "$(kunci_jwt)" = "$KUNCI" ] || gagal "kunci JWT di $ENV_FILE berubah sejak pencadangan. Kembalikan dulu; kalau tidak, HP dianggap belum masuk."
  local lewat=$(($(date +%s) - MULAI))
  [ "$lewat" -ge 604800 ] || yakin "Baru $((lewat / 3600)) dari 168 jam. Tetap lanjut?"
  yakin "HP uji MASIH dalam mode pesawat, dan data server sekarang boleh diganti dengan cadangan 26 Des?"

  umask 077
  local cap baru=tc027_pulih lama i
  cap=$(date +%Y%m%d_%H%M%S); lama=sebelum_tc027_$cap
  sql postgres -c "drop database if exists $baru" -c "create database $baru" >/dev/null 2>&1
  isi_ulang "$baru"
  [ "$(sql "$baru" -c "$SIDIK")" = "$SIDIK_ASLI" ] || gagal "isi cadangan tidak cocok dengan catatannya. Data server TIDAK diganti. HP tetap di mode pesawat."

  # Apa pun yang gagal sesudah ini, server dinyalakan lagi.
  trap 'docker compose start server' EXIT
  docker compose stop server
  # Data tim (uji 30-31 Des) tidak dihapus: ada di berkas ini dan di basis data $lama.
  simpan "$DIR/sebelum-pulih-$cap.dump"
  # Satu perintah = satu transaksi: keduanya berganti nama, atau tidak sama sekali.
  sql postgres -c "alter database \"$POSTGRES_DB\" rename to $lama; alter database $baru rename to \"$POSTGRES_DB\"" >/dev/null
  trap - EXIT
  docker compose start server
  for i in $(seq 1 60); do siap && break; [ "$i" -lt 60 ] || gagal "server belum menjawab. HP tetap di mode pesawat; lihat: docker compose logs server"; sleep 1; done
  echo
  echo "SERVER KEMBALI KE 26 DES. Sekarang mode pesawat boleh dimatikan, lalu tekan \"Sinkronkan Sekarang\"."
  echo "Data sebelum dipulihkan disimpan di $DIR/sebelum-pulih-$cap.dump"
}

hasil() {
  [ -f "$CATATAN" ] || gagal "catatan pencadangan tidak ditemukan di $DIR."
  # shellcheck disable=SC1090
  . "$CATATAN"
  local dari="from riwayat_latihan r join siswa s on s.id = r.id_siswa join materi_bab b on b.id = r.id_bab
    where s.nama_lengkap = '$ANAK' and r.waktu_sinkron_server > to_timestamp($MULAI) at time zone 'UTC'"
  echo "Tanggal dan jam (WIB) | Bab | Skor | HP"
  sql "$POSTGRES_DB" -c "select to_char(r.waktu_kerja_asli + interval '7 hours', 'DD-MM-YYYY HH24:MI'), b.nomor_urut_bab, r.skor_latihan, left(r.id_perangkat, 8) $dari order by r.waktu_kerja_asli"
  echo
  sql "$POSTGRES_DB" -c "select 'Jumlah percobaan di server : ' || count(*) $dari"
  sql "$POSTGRES_DB" -c "select 'Hari berbeda (WIB)         : ' || count(distinct (r.waktu_kerja_asli + interval '7 hours')::date) $dari"
  sql "$POSTGRES_DB" -c "select 'Percobaan ganda            : ' || count(*) - count(distinct (r.id_perangkat, r.id_bab, r.waktu_kerja_asli)) $dari"
  echo "Cocokkan jumlah dan tiap barisnya dengan catatan harian. Selisih apa pun berarti TC-027 gagal."
}

case ${1:-} in
  cek | cadangkan | pulihkan | hasil) "$1" ;;
  *) sed -n '2,9s/^# \{0,1\}//p' "$0"; exit 1 ;;
esac
