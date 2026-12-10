# Konten seed JeniuzKids

Bab, soal, dan soal diagnostik asesmen awal untuk seed SD Negeri Jlarem 1 (PRD §10). Seed memuat folder ini ke tabel `materi_bab` dan `soal`.

**Semua isi folder ini DRAF buatan AI** (`draf: true`) sampai direview Nadine (Literasi) dan In Sola (Numerasi). Nama tokoh di soal fiktif.

## Susunan

```
konten/
  asesmen_awal.yaml     15 soal diagnostik (tidak terikat bab)
  level_1/bab_01.yaml   satu berkas per bab (Level 1 = Jenjang A)
  ...
  level_1/bab_10.yaml
  level_2/              Level 2 = Jenjang B1–B3, susunan sama
  level_3/              Level 3 = Jenjang C, susunan sama
  audio/tts/            audio TTS draf buatan tool/buat_audio.dart + manifest.yaml
  audio/LISENSI.md      sumber, lisensi CC-BY-NC-4.0, dan atribusi audio TTS
```

- Setiap folder `level_N` berisi 10 bab: Literasi bernomor 1–5 dan Numerasi bernomor 6–10. Nomor urut berlaku untuk seluruh level, jadi "Bab 9" Level 1 adalah bab Numerasi.
- Setiap bab punya 10 soal latihan dan 2–3 soal asesmen ulang. Minimal 40% soal latihan bab Literasi berjenis `PEMAHAMAN_ISI`.
- Konten seed memakai 3 soal asesmen ulang per bab di semua level (PRD §10). Soal Level 2 dan Level 3 tidak wajib punya audio.

## Format bab

```yaml
draf: true                  # wajib true
level: LEVEL_1              # harus cocok dengan nama folder
kompetensi: LITERASI        # LITERASI | NUMERASI
nomor_urut: 1
judul: "Huruf Vokal"        # ≤ 120 karakter
ambang_lulus: 80            # opsional, bawaan 80
teks_bacaan: |              # opsional
  ...
soal_latihan:               # tepat 10
  - jenis: DEKODE_KATA      # DEKODE_KATA | PEMAHAMAN_ISI | HITUNG_DASAR | CERITA_KONTEKSTUAL
    pertanyaan: "..."
    teks_audio_prompt: "..."  # kalimat yang dibacakan; sumber berkas audio
    opsi: {a: "...", b: "...", c: "..."}   # ≤ 150 karakter, saling berbeda
    kunci: A                # A | B | C
    audio: audio/...mp3     # opsional: rekaman sendiri, relatif ke folder ini, ≤ 50 KB
    ilustrasi: gambar/...webp  # opsional, ≤ 30 KB
soal_asesmen_ulang:         # 2–3 soal, format sama
  - ...
```

`asesmen_awal.yaml` berisi `draf: true` dan daftar `soal:` (tepat 15) dengan format soal yang sama.

## Audio soal

Soal Level 1 dan soal diagnostik wajib punya audio (PRD §5.13). Soal tanpa field `audio` memakai audio TTS `audio/tts/<16 heksa SHA-256 teks_audio_prompt>.mp3`. Jadi, bila `teks_audio_prompt` diubah, validator menolak soal itu sampai audionya dibuat ulang:

```sh
cd jeniuzkids_server && dart run tool/buat_audio.dart   # butuh uv dan ffmpeg
```

Alat ini hanya menyintesis teks yang belum punya audio (MMS-TTS `facebook/mms-tts-ind`, keputusan K-5), mengubahnya ke MP3 mono 32 kbps 22,05 kHz, menghapus audio TTS yang tidak dipakai lagi, lalu menulis ulang `audio/tts/manifest.yaml`. Manifest itu menandai semua audio TTS `draf: true`; validator menolak audio TTS yang tidak tercatat di sana. Lisensi dan atribusi: `audio/LISENSI.md`.

Seed menyimpan setiap berkas audio ke storage `private` server dan mengisi `soal.url_audio_prompt` dengan kuncinya (`konten/audio/tts/...mp3`).

## Validasi

```sh
cd jeniuzkids_server && dart run tool/periksa_konten.dart
```

Validator (`lib/src/konten/konten.dart`) memakai aturan `jeniuzkids_domain` (susunan soal, media, audio wajib Level 1, ukuran paket bab ≤ 1.536 KB, istilah klinis) dan ikut berjalan di `./periksa` lewat `test/unit/konten_test.dart`.
