# 12 — Keputusan K-5: alat TTS untuk audio soal Level 1

Status: ready-for-human
Blocked by: —
Fase: Keputusan · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura
Rujukan: roadmap §7 K-5; PRD §5.13; ADR-0008

## Yang dibangun
Pilih alat TTS berbahasa Indonesia yang bisa dijalankan sekali di laptop saat menyiapkan seed. Hasilnya harus Opus atau MP3 ≤ 50 KB per soal dan boleh dipakai di repo publik (perhatikan lisensinya). Catat nama alat, suara yang dipakai, dan perintahnya.

## Kriteria penerimaan
- [x] Keputusan tercatat di README konten (tiket 25) atau sebagai catatan di tiket ini.
- [x] Satu contoh audio sudah dicoba dan ukurannya ≤ 50 KB.

## Comments

**Keputusan (2026-12-09, sesi grilling):**
- **Alat:** MMS-TTS [`facebook/mms-tts-ind`](https://huggingface.co/facebook/mms-tts-ind) (VITS, satu suara bahasa Indonesia), dijalankan sekali di laptop lewat `transformers`. Lisensi resminya **CC-BY-NC-4.0** (dicek di metadata model Hugging Face). Lisensi ini cocok untuk tugas kuliah non-komersial di repo publik, asalkan ada atribusi.
- **Ditolak:** Piper `id_ID-news_tts`. Model card resminya menulis lisensi dataset "See URL" dan merujuk ke korpus Kaggle *Malayalam*, sehingga asal-usul datanya tidak jelas. espeak-ng ditolak karena terlalu robotik untuk anak; Google/Edge TTS ditolak karena butuh internet/akun dan syarat redistribusinya tidak jelas. Rekaman suara manusia ditunda ke pascademo.
- **Format:** MP3 mono 32 kbps, 22,05 kHz, bukan Opus, karena dukungan Ogg/Opus di Android 8 belum pasti.
- **Contoh yang sudah dicoba:** "Dengarkan baik-baik. Mana gambar yang menunjukkan tiga buah mangga?" → 4,6 detik, **18,9 KB**.

```python
# gen.py: uv run --with torch --with transformers --with scipy python -I gen.py "<teks>" keluar.wav
import sys, torch, scipy.io.wavfile as w
from transformers import VitsModel, AutoTokenizer
m = VitsModel.from_pretrained("facebook/mms-tts-ind"); t = AutoTokenizer.from_pretrained("facebook/mms-tts-ind")
torch.manual_seed(0)  # VITS stokastik; seed tetap agar hasil bisa diulang
with torch.no_grad(): out = m(**t(sys.argv[1], return_tensors="pt")).waveform
w.write(sys.argv[2], m.config.sampling_rate, out.squeeze().numpy())
```
```sh
ffmpeg -y -i keluar.wav -ac 1 -ar 22050 -b:a 32k keluar.mp3
```
Semua audio hasil alat ini ditandai `draf: true` (tiket 26).
