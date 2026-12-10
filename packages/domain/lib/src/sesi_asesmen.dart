/// Sesi asesmen ulang bertoken di Perangkat Kelas (PRD §5.6 butir 1–3;
/// ADR-0005). Waktu selalu dioper pemanggil (jam server).
///
/// Nilai Total dan keputusan asesmen ada di tiket 17, bukan di sini.
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'status_bab.dart';
import 'tipe_dasar.dart';

/// Token Sesi Asesmen berlaku 60 menit sejak dibuat (PRD §5.6 butir 1).
const masaBerlakuTokenSesi = Duration(minutes: 60);

/// Status sesi asesmen ulang; `kode` sama dengan CHECK `status_sesi` PRD §7.
enum StatusSesi {
  menunggu('MENUNGGU'),
  dikerjakan('DIKERJAKAN'),
  dikirim('DIKIRIM'),
  disahkan('DISAHKAN'),
  kedaluwarsa('KEDALUWARSA');

  const StatusSesi(this.kode);
  final String kode;

  /// Token sesi yang aktif masih memegang tempat di `uq_token_aktif`.
  bool get aktif => this == menunggu || this == dikerjakan;

  static StatusSesi dariKode(String kode) {
    for (final s in values) {
      if (s.kode == kode) return s;
    }
    throw ArgumentError.value(kode, 'kode', 'bukan kode StatusSesi');
  }
}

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

/// Satu soal asesmen ulang beserta kuncinya, untuk penilaian di server.
typedef SoalBernilai = ({String idSoal, String idBab, String kunci});

/// Skor per bab sesi asesmen ulang = % benar soal bab itu (PRD §5.6 butir 4),
/// dibulatkan 2 desimal. Soal tanpa jawaban dihitung salah. Kunci peta hasil
/// adalah `idBab`, untuk setiap bab yang punya soal di [soal].
Map<String, double> skorPerBabSesi({
  required List<SoalBernilai> soal,
  required Map<String, String> jawaban,
}) {
  final jumlah = <String, ({int benar, int total})>{};
  for (final s in soal) {
    final lama = jumlah[s.idBab] ?? (benar: 0, total: 0);
    jumlah[s.idBab] = (
      benar: lama.benar + (jawaban[s.idSoal] == s.kunci ? 1 : 0),
      total: lama.total + 1,
    );
  }
  return {
    for (final MapEntry(key: idBab, value: j) in jumlah.entries)
      idBab: skorPercobaan(jumlahBenar: j.benar, jumlahSoal: j.total),
  };
}
