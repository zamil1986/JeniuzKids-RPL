# Lisensi audio soal

## `tts/`: suara sintetis MMS-TTS (DRAF)

Semua berkas MP3 di `tts/` adalah **suara sintetis buatan mesin** dan berstatus **draf** (`draf: true` di `tts/manifest.yaml`) sampai diganti rekaman atau disetujui tim.

- **Model:** [`facebook/mms-tts-ind`](https://huggingface.co/facebook/mms-tts-ind), model VITS bahasa Indonesia dari proyek Massively Multilingual Speech (MMS), Meta AI.
- **Lisensi model dan hasilnya:** [Creative Commons Attribution-NonCommercial 4.0 International (CC-BY-NC-4.0)](https://creativecommons.org/licenses/by-nc/4.0/). Berkas ini boleh dipakai, dibagikan, dan diubah **untuk tujuan non-komersial** dengan mencantumkan atribusi di bawah. JeniuzKids adalah tugas kuliah non-komersial (keputusan K-5, tiket 12). Bila produk ini kelak dipakai secara komersial, seluruh audio di `tts/` wajib diganti.
- **Teks sumber:** `teks_audio_prompt` di berkas konten (juga tercatat per berkas di `tts/manifest.yaml`), ditulis tim JeniuzKids.
- **Cara membuat ulang:** `dart run tool/buat_audio.dart` dari `jeniuzkids_server/` (butuh `uv` dan `ffmpeg`). Hasilnya MP3 mono 32 kbps 22,05 kHz.

### Atribusi

> Suara dibuat dengan MMS-TTS `facebook/mms-tts-ind` oleh Meta AI, dilisensikan di bawah CC-BY-NC-4.0.
>
> Vineel Pratap, Andros Tjandra, Bowen Shi, Paden Tomasello, Arun Babu, Sayani Kundu, Ali Elkahky, Zhaoheng Ni, Apoorv Vyas, Maryam Fazel-Zarandi, Alexei Baevski, Yossi Adi, Xiaohui Zhang, Wei-Ning Hsu, Alexis Conneau, Michael Auli. 2023. *Scaling Speech Technology to 1,000+ Languages*. arXiv:2305.13516.
