# Sintesis suara MMS-TTS facebook/mms-tts-ind (CC-BY-NC-4.0, keputusan K-5).
# Dipanggil oleh tool/buat_audio.dart; jangan dijalankan langsung.
#
#   uv run --with torch --with transformers --with scipy \
#     python -I tool/tts_mms.py tugas.json
#
# tugas.json: [{"teks": "...", "wav": "/path/keluar.wav"}, ...]
import json
import sys

import scipy.io.wavfile as wavfile
import torch
from transformers import AutoTokenizer, VitsModel

MODEL = "facebook/mms-tts-ind"


def main() -> None:
    with open(sys.argv[1], encoding="utf-8") as f:
        tugas = json.load(f)
    model = VitsModel.from_pretrained(MODEL)
    tokenizer = AutoTokenizer.from_pretrained(MODEL)
    for i, t in enumerate(tugas, 1):
        # VITS stokastik: seed tetap per teks agar hasilnya bisa diulang.
        torch.manual_seed(0)
        with torch.no_grad():
            gelombang = model(**tokenizer(t["teks"], return_tensors="pt")).waveform
        wavfile.write(t["wav"], model.config.sampling_rate, gelombang.squeeze().numpy())
        print(f"[{i}/{len(tugas)}] {t['teks']}", flush=True)


if __name__ == "__main__":
    main()
