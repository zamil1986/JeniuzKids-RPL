#!/bin/sh
# Menjalankan seluruh uji otomatis dan merekam hasilnya ke hasil-uji.json (sumber status "lulus" di G3).
# Uji server dibagi per berkas. Tiap bagian memakai salinan kode dan PostgreSQL sementara sendiri:
# dua `dart test` di folder yang sama saling menimpa berkas native di .dart_tool, dan data demo di laptop tidak boleh tersentuh.
set -eu
cd "$(dirname "$0")"
SUMBER=$(pwd); ROOT=$(cd ../.. && pwd); BAGIAN=${BAGIAN:-3}
KERJA=$(mktemp -d); LOG="$KERJA/log"; mkdir "$LOG"
bersih() { for i in $(seq 0 $((BAGIAN - 1))); do docker rm -f "jeniuzkids-g3-uji-$i" >/dev/null 2>&1 || true; done; rm -rf "$KERJA"; }
trap bersih EXIT
trap 'exit 1' INT TERM
cd "$ROOT"
set -a; . ./.env.example; set +a
export SERVERPOD_DATABASE_HOST=localhost SERVERPOD_DATABASE_NAME="$POSTGRES_DB" SERVERPOD_DATABASE_USER="$POSTGRES_USER"
export SERVERPOD_PASSWORD_database="$POSTGRES_PASSWORD" SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey="$JWT_HMAC_SHA512_KEY" SERVERPOD_PASSWORD_jwtRefreshTokenHashPepper="$JWT_REFRESH_TOKEN_PEPPER"

catat() { nama=$1; shift; if "$@" >"$LOG/$nama.json" 2>"$LOG/$nama.err"; then echo "$nama: selesai"; else echo "$nama: ADA YANG GAGAL"; tail -3 "$LOG/$nama.err"; fi; }
for i in $(seq 0 $((BAGIAN - 1))); do
  (
    mkdir "$KERJA/$i"
    git ls-files -co --exclude-standard -- . ':!Dokumen Proyek RPL' ':!diagram' | rsync -a --ignore-missing-args --files-from=- ./ "$KERJA/$i/" 2>/dev/null ||
      git ls-files -co --exclude-standard -- . ':!Dokumen Proyek RPL' ':!diagram' | tar -cf - -T - | tar -xf - -C "$KERJA/$i"
    cd "$KERJA/$i" && dart pub get --offline >/dev/null
    docker run -d --name "jeniuzkids-g3-uji-$i" -e POSTGRES_USER -e POSTGRES_PASSWORD -e POSTGRES_DB -p "127.0.0.1:$((18090 + i)):5432" postgres:16 >/dev/null
    until docker exec "jeniuzkids-g3-uji-$i" pg_isready -h localhost -q; do sleep 1; done
    export SERVERPOD_DATABASE_PORT=$((18090 + i))
    cd jeniuzkids_server
    catat "server-$i" dart test -j 2 --reporter json $(find test -name '*_test.dart' | sort | awk -v n="$BAGIAN" -v i="$i" 'NR % n == i')
  ) &
done
(
  (cd packages/domain && catat domain dart test --reporter json)
  (cd packages/tampilan && catat tampilan flutter test --reporter json)
  (cd apps/web && catat web flutter test --reporter json)
  (cd apps/mobile && catat mobile flutter test --reporter json)
) &
wait
node "$SUMBER/rekam-uji.mjs" "$LOG"
