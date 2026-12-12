import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

/// Berkas [ukuran] byte yang diawali [kepala].
Uint8List _berkas(List<int> kepala, {int ukuran = 1024}) =>
    Uint8List(ukuran)..setAll(0, kepala);

final _id3 = 'ID3'.codeUnits;
final _opus = [
  ...'OggS'.codeUnits,
  ...List.filled(24, 0),
  ...'OpusHead'.codeUnits,
];
final _webp = [...'RIFF'.codeUnits, 0, 0, 0, 0, ...'WEBP'.codeUnits];

void main() {
  group('periksaBerkasSoal (PRD §5.13)', () {
    void uji(
      String nama,
      JenisBerkasSoal jenis,
      Uint8List isi,
      HasilDomain<FormatBerkasSoal> harapan,
    ) => test(nama, () => expect(periksaBerkasSoal(jenis, isi), harapan));

    const audio = JenisBerkasSoal.audio;
    const ilustrasi = JenisBerkasSoal.ilustrasi;
    const mp3 = Berhasil(FormatBerkasSoal.mp3);
    const salahBentuk = Gagal(KodeGalat.masukanTidakSah);
    const terlaluBesar = Gagal(KodeGalat.berkasTerlaluBesar);

    uji('MP3 dengan tag ID3', audio, _berkas(_id3), mp3);
    uji('MP3 tanpa tag', audio, _berkas([0xFF, 0xFB]), mp3);
    uji('Opus', audio, _berkas(_opus), const Berhasil(FormatBerkasSoal.opus));
    uji('Ogg selain Opus', audio, _berkas('OggS'.codeUnits), salahBentuk);
    uji(
      'WebP',
      ilustrasi,
      _berkas(_webp),
      const Berhasil(FormatBerkasSoal.webp),
    );
    uji('gambar sebagai audio', audio, _berkas(_webp), salahBentuk);
    uji('audio sebagai gambar', ilustrasi, _berkas(_id3), salahBentuk);
    uji('berkas kosong', audio, Uint8List(0), salahBentuk);
    uji('audio tepat 50 KB', audio, _berkas(_id3, ukuran: 51200), mp3);
    uji(
      'audio lebih dari 50 KB',
      audio,
      _berkas(_id3, ukuran: 51201),
      terlaluBesar,
    );
    uji(
      'gambar lebih dari 30 KB',
      ilustrasi,
      _berkas(_webp, ukuran: 30721),
      terlaluBesar,
    );
  });

  group('periksaOpsiBerbeda', () {
    test('tiga pilihan berbeda', () {
      expect(periksaOpsiBerbeda('ba', 'bi', 'bu'), const Berhasil<void>(null));
    });

    test('pilihan yang sama selain spasi tepi ditolak', () {
      expect(
        periksaOpsiBerbeda('ba', 'bi', ' ba '),
        const Gagal(KodeGalat.masukanTidakSah),
      );
    });
  });

  test('rapikanTeksWajib tanpa batas panjang tetap menolak teks kosong', () {
    expect(rapikanTeksWajib('a' * 5000), isA<Berhasil<String>>());
    expect(rapikanTeksWajib('  '), const Gagal(KodeGalat.masukanTidakSah));
  });
}
