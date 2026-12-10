/// Sesi asesmen ulang bertoken di Perangkat Kelas (PRD §5.6 butir 1–3;
/// ADR-0005). Waktu selalu dioper pemanggil (jam server).
///
/// Nilai Total dan keputusan asesmen ada di tiket 17, bukan di sini.
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'tipe_dasar.dart';

/// Token Sesi Asesmen berlaku 60 menit sejak dibuat (PRD §5.6 butir 1).
const masaBerlakuTokenSesi = Duration(minutes: 60);

/// Status sesi pada [sekarang]: sesi aktif (`MENUNGGU`/`DIKERJAKAN`) yang
/// sudah mencapai [kedaluwarsaPada] menjadi `KEDALUWARSA`. Batas 60 menit
/// berlaku sampai jawaban dikirim.
StatusSesi statusSesiPada(
  StatusSesi tersimpan, {
  required DateTime kedaluwarsaPada,
  required DateTime sekarang,
}) => tersimpan.aktif && !sekarang.isBefore(kedaluwarsaPada)
    ? StatusSesi.kedaluwarsa
    : tersimpan;

const _prasyarat = Gagal(KodeGalat.prerequisiteNotMet);

/// Guru membuat token hanya untuk siswa `SIAP_ASESMEN_ULANG`. Hasilnya waktu
/// kedaluwarsa token.
HasilDomain<DateTime> periksaBuatTokenSesi(
  StatusBelajar statusBelajar, {
  required DateTime sekarang,
}) => statusBelajar == StatusBelajar.siapAsesmenUlang
    ? Berhasil(sekarang.add(masaBerlakuTokenSesi))
    : _prasyarat;

/// Perangkat Kelas menukar token: hanya sesi `MENUNGGU` yang belum
/// kedaluwarsa yang bisa dibuka (token dipakai sekali). Hasilnya status baru.
HasilDomain<StatusSesi> masukSesiAsesmen(
  StatusSesi tersimpan, {
  required DateTime kedaluwarsaPada,
  required DateTime sekarang,
}) =>
    statusSesiPada(
          tersimpan,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: sekarang,
        ) ==
        StatusSesi.menunggu
    ? const Berhasil(StatusSesi.dikerjakan)
    : _prasyarat;

/// Jawaban hanya diterima dari sesi `DIKERJAKAN` yang belum kedaluwarsa.
HasilDomain<StatusSesi> kirimJawabanSesi(
  StatusSesi tersimpan, {
  required DateTime kedaluwarsaPada,
  required DateTime sekarang,
}) =>
    statusSesiPada(
          tersimpan,
          kedaluwarsaPada: kedaluwarsaPada,
          sekarang: sekarang,
        ) ==
        StatusSesi.dikerjakan
    ? const Berhasil(StatusSesi.dikirim)
    : _prasyarat;

/// Pilihan jawaban setiap soal pilihan ganda (PRD §5.3).
const opsiJawabanSoal = {'A', 'B', 'C'};

/// Jawaban yang dikirim Perangkat Kelas sah bila setiap jawaban untuk soal
/// di [idSoalSesi], paling banyak satu per soal, dan berisi
/// [opsiJawabanSoal]. Soal yang tidak dijawab boleh; nilainya salah.
HasilDomain<void> periksaJawabanSesi(
  Iterable<({String idSoal, String jawaban})> jawaban, {
  required Set<String> idSoalSesi,
}) {
  final dijawab = <String>{};
  for (final j in jawaban) {
    if (!idSoalSesi.contains(j.idSoal) ||
        !dijawab.add(j.idSoal) ||
        !opsiJawabanSoal.contains(j.jawaban)) {
      return _prasyarat;
    }
  }
  return const Berhasil(null);
}
