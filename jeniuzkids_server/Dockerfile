# Image server JeniuzKids. Dibangun oleh `docker compose` dari root repo:
#   docker build -f jeniuzkids_server/Dockerfile .
# Konteks build dibatasi .dockerignore di root.

# Tahap build. Versi Dart mengikuti batas bawah `sdks.dart` di pubspec.lock.
FROM dart:3.13 AS build

# Workspace kecil berisi server dan paket domain. pubspec.lock root dipakai
# sebagai titik awal resolusi; pub boleh membuang entri anggota lain
# (tampilan, client) yang tidak ikut, jadi --enforce-lockfile tidak dipakai.
WORKDIR /app
COPY pubspec.lock .
COPY packages/domain packages/domain
COPY jeniuzkids_server jeniuzkids_server
RUN printf '%s\n' \
  'name: jeniuzkids_workspace' \
  'publish_to: none' \
  'environment:' \
  '  sdk: ^3.12.2' \
  'workspace:' \
  '  - jeniuzkids_server' \
  '  - packages/domain' \
  > pubspec.yaml
RUN dart pub get

WORKDIR /app/jeniuzkids_server
RUN dart build cli --target bin/main.dart --output build
RUN mv build/bundle/bin/main build/bundle/bin/server
RUN mkdir -p config web migrations

# Tahap akhir.
FROM alpine:3
WORKDIR /app

ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith

COPY --from=build /runtime/ /
COPY --from=build /app/jeniuzkids_server/build/bundle/ ./
COPY --from=build /app/jeniuzkids_server/config/ config/
COPY --from=build /app/jeniuzkids_server/web/ web/
COPY --from=build /app/jeniuzkids_server/migrations/ migrations/
# Konten seed, dibaca saat seed dipulihkan (demo.resetDataDemo).
COPY --from=build /app/jeniuzkids_server/konten/ konten/
COPY --from=build /app/jeniuzkids_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

EXPOSE 8080

# Migrasi diterapkan setiap kali server menyala. `exec` membuat server menjadi
# PID 1 sehingga menerima SIGTERM dari `docker compose stop`.
ENTRYPOINT exec ./bin/server --mode=$runmode --server-id=$serverid --logging=$logging --role=$role --apply-migrations
