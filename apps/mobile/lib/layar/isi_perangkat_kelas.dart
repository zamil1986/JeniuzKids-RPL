import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../keadaan/sesi_perangkat_kelas.dart';
import 'bagian_soal.dart';
import 'pesan_galat.dart';

/// Isi Layar 6 menurut tahap sesi. Tidak pernah menampilkan daftar siswa atau
/// skor (PRD §5.6, REQ-N02).
class IsiPerangkatKelas extends ConsumerWidget {
  const IsiPerangkatKelas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final keadaan = ref.watch(sesiPerangkatKelasProvider);
    final sesi = ref.read(sesiPerangkatKelasProvider.notifier);
    return Center(
      // Setiap soal mulai dari atas layar, bukan dari posisi gulir soal lama.
      key: ValueKey(keadaan is Mengerjakan ? keadaan.indeks : null),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Ruang.r4),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: LebarIsi.formulir),
          child: switch (keadaan) {
            MenungguToken() => _Token(keadaan, onBerubah: sesi.ketik),
            SiapMulai(sesi: final masuk) => _Pemberitahuan(
                ikon: IkonJeniuzKids.siap,
                teks: 'Halo, ${masuk.namaPanggilan}! Siap mulai?',
                tombol: 'Mulai',
                onPressed: sesi.mulai,
              ),
            Mengerjakan() => _Soal(keadaan, sesi),
            JawabanTerkirim() => _Pemberitahuan(
                ikon: IkonJeniuzKids.tuntas,
                teks: 'Jawaban terkirim, kembalikan ke Bu Guru',
                tombol: 'Selesai',
                onPressed: sesi.kembaliKeNumpad,
              ),
          },
        ),
      ),
    );
  }
}

class _Token extends StatelessWidget {
  const _Token(this.keadaan, {required this.onBerubah});

  final MenungguToken keadaan;
  final ValueChanged<String> onBerubah;

  @override
  Widget build(BuildContext context) {
    final terkunci = keadaan.sisaDetik > 0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: Ruang.r4,
      children: [
        // Pesan menggantikan judul agar numpad tidak terdorong ke bawah layar.
        if (terkunci)
          _Pesan(
            PesanPerangkat(
              'Terlalu banyak token yang salah. Tunggu ${keadaan.sisaDetik} '
              'detik, lalu coba lagi.',
            ),
          )
        else if (keadaan.pesan case final pesan?)
          _Pesan(pesan)
        else if (keadaan.memeriksa)
          const Text('Memeriksa token…')
        else
          Text(
            'Ketik token dari Bu Guru',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
        Numpad(
          isi: keadaan.isi,
          onBerubah: onBerubah,
          panjang: panjangToken,
          aktif: !terkunci && !keadaan.memeriksa,
        ),
      ],
    );
  }
}

class _Soal extends StatelessWidget {
  const _Soal(this.keadaan, this.sesi);

  final Mengerjakan keadaan;
  final SesiPerangkatKelas sesi;

  @override
  Widget build(BuildContext context) {
    final soal = keadaan.soal;
    final bisaLanjut = keadaan.pilihan != null && !keadaan.mengirim;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: Ruang.r4,
      children: [
        Text(
          'Soal ${keadaan.indeks + 1} dari ${keadaan.sesi.soal.length}',
          style: Theme.of(context).textTheme.labelMedium,
        ),
        BagianSoal(
          bacaan: soal.teksBacaan,
          pertanyaan: soal.pertanyaanTeks,
          opsi: {'A': soal.opsiA, 'B': soal.opsiB, 'C': soal.opsiC},
          pilihan: keadaan.pilihan,
          onPilih: keadaan.mengirim ? null : sesi.pilih,
          punyaAudio: soal.urlAudioPrompt != null,
          onDengarkan: keadaan.memuatAudio || keadaan.mengirim
              ? null
              : sesi.dengarkan,
        ),
        if (keadaan.pesan case final pesan?) _Pesan(pesan),
        FilledButton(
          onPressed: bisaLanjut ? sesi.lanjut : null,
          child: Text(
            keadaan.mengirim
                ? 'Mengirim…'
                : keadaan.soalTerakhir
                    ? 'Kirim jawaban'
                    : 'Lanjut',
          ),
        ),
        if (keadaan.ditolak)
          OutlinedButton(
            onPressed: sesi.kembaliKeNumpad,
            child: const Text('Ketik token lain'),
          ),
      ],
    );
  }
}

class _Pemberitahuan extends StatelessWidget {
  const _Pemberitahuan({
    required this.ikon,
    required this.teks,
    required this.tombol,
    required this.onPressed,
  });

  final IconData ikon;
  final String teks;
  final String tombol;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        spacing: Ruang.r6,
        children: [
          Icon(ikon, size: TargetSentuh.anak, color: WarnaJeniuzKids.aksi),
          Text(
            teks,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          FilledButton(onPressed: onPressed, child: Text(tombol)),
        ],
      );
}

/// Sambungan terputus tampil netral; merah hanya untuk galat.
class _Pesan extends StatelessWidget {
  const _Pesan(this.pesan);

  final PesanPerangkat pesan;

  @override
  Widget build(BuildContext context) => Semantics(
        container: true,
        liveRegion: true,
        child: pesan.offline
            ? Lencana(StatusJeniuzKids.offline, label: pesan.teks)
            : PesanGalat(pesan.teks),
      );
}
