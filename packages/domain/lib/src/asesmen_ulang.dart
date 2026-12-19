/// Asesmen ulang: skor per bab, Nilai Total, keputusan, Remedial Bab, dan
/// Perlu Pendampingan Khusus (PRD §5.6, §5.7; REQ-F08, REQ-D07).
library;

import 'asesmen_awal.dart';
import 'hasil_domain.dart';
import 'pembulatan.dart';
import 'status_bab.dart';
import 'status_belajar.dart' as sb;
import 'tipe_dasar.dart';

/// Menerapkan skor satu bab dari asesmen ulang yang **gagal** (PRD §5.7):
///
/// - skor < 80 → penanda remedial dipasang pada [waktuPengesahan], bab tidak
///   tuntas;
/// - skor ≥ 80 → penanda lama dilepas, bab tuntas dengan sumber `ASESMEN`.
///
/// Skor Bab latihan tetap. [skor] dibulatkan 2 desimal half-up.
StatusBab terapkanSkorAsesmenUlangGagal(
  StatusBab lama, {
  required double skor,
  required DateTime waktuPengesahan,
  required double ambangLulusBab,
}) {
  if (skor < 0 || skor > 100) {
    throw ArgumentError.value(skor, 'skor', 'harus di antara 0 dan 100');
  }
  final skorAsesmen = bulatkanDuaDesimal(skor);
  final remedial = isBabRemedialAsesmenUlang(skor: skorAsesmen);
  final sumber = sumberKetuntasan(
    skorBab: lama.skorBab,
    skorAsesmenTerakhir: skorAsesmen,
    wajibUlangRemedial: remedial,
    ambangLulusBab: ambangLulusBab,
  );
  return StatusBab(
    skorBab: lama.skorBab,
    skorAsesmenTerakhir: skorAsesmen,
    isTuntas: sumber != null,
    sumberTuntas: sumber,
    waktuRemedialDitetapkan: remedial ? waktuPengesahan : null,
  );
}

/// Jumlah gagal asesmen ulang berturut-turut yang memasang penanda Perlu
/// Pendampingan Khusus (PRD §5.7).
const ambangPendampinganKhusus = 3;

/// Teks penanda Perlu Pendampingan Khusus yang ditampilkan ke guru dan wali.
/// Sengaja non-klinis (REQ-D07).
const teksPerluPendampinganKhusus =
    'Perlu Pendampingan Khusus Guru & Orang Tua';

/// Apakah siswa Perlu Pendampingan Khusus setelah [gagalBeruntun] kali gagal
/// asesmen ulang berturut-turut.
bool perluPendampinganKhusus({required int gagalBeruntun}) =>
    gagalBeruntun >= ambangPendampinganKhusus;

/// Skor satu bab di asesmen ulang: persentase soal bab itu yang dijawab
/// benar, dibulatkan 2 desimal half-up (PRD §5.6 butir 4).
///
/// [kunci] memetakan id setiap soal asesmen bab itu ke kunci jawabannya;
/// [jawaban] memetakan id soal ke jawaban siswa. Soal yang tidak dijawab
/// dihitung salah, dan jawaban untuk soal di luar [kunci] diabaikan.
double skorAsesmenBab({
  required Map<String, String> jawaban,
  required Map<String, String> kunci,
}) => skorPercobaan(
  jumlahBenar: kunci.entries.where((k) => jawaban[k.key] == k.value).length,
  jumlahSoal: kunci.length,
);

/// Nilai Total minimal agar asesmen ulang lulus (PRD §5.6).
const double ambangLulusAsesmenUlang = 80;

/// Apakah asesmen ulang dengan [nilaiTotal] lulus: ≥ 80,00 setelah
/// dibulatkan 2 desimal (PRD §5.6). Dipakai juga untuk perkiraan keputusan
/// di layar sebelum guru mengesahkan.
bool isLulusAsesmenUlang({required double nilaiTotal}) =>
    bulatkanDuaDesimal(nilaiTotal) >= ambangLulusAsesmenUlang;

/// Apakah bab dengan [skor] asesmen ulang menjadi Remedial Bab bila
/// asesmennya gagal: < 80,00 setelah dibulatkan 2 desimal (PRD §5.7).
bool isBabRemedialAsesmenUlang({required double skor}) =>
    bulatkanDuaDesimal(skor) < ambangTuntasAsesmen;

/// Nilai Total asesmen ulang (PRD §5.6 butir 5), dibulatkan 2 desimal
/// half-up:
///
/// - Level 2/3: rata-rata [skorPerBab], setiap bab berbobot sama;
///   [observasiLisan] diabaikan.
/// - Level 1: `0,4 × rata-rata Observasi Lisan + 0,6 × rata-rata skor per
///   bab`. [observasiLisan] yang kosong atau tidak berisi tepat 3
///   indikator → `ERR_OBSERVASI_WAJIB`.
///
/// Semua skor harus 0–100 dan [skorPerBab] tidak boleh kosong.
HasilDomain<double> hitungNilaiTotal({
  required Level level,
  required Iterable<double> skorPerBab,
  List<double>? observasiLisan,
}) {
  if (skorPerBab.isEmpty) {
    throw ArgumentError.value(skorPerBab, 'skorPerBab', 'tidak boleh kosong');
  }
  for (final skor in skorPerBab) {
    if (skor < 0 || skor > 100) {
      throw ArgumentError.value(skor, 'skor', 'harus di antara 0 dan 100');
    }
  }
  final rataBab = skorPerBab.reduce((a, b) => a + b) / skorPerBab.length;
  if (level != Level.level1) return Berhasil(bulatkanDuaDesimal(rataBab));
  // Rumusnya sama dengan skor awal: 0,4 × rata-rata observasi + 0,6 × skor.
  // Observasi kosong atau tidak lengkap → `ERR_OBSERVASI_WAJIB`.
  return hitungSkorAwal(
    observasiLisan: observasiLisan ?? const [],
    skorDiagnostik: rataBab,
  );
}

/// Hasil pengesahan asesmen ulang.
///
/// [statusBab] berisi status baru setiap bab level yang diuji bila asesmen
/// gagal, dan kosong bila lulus (status bab level lama tidak berubah).
/// [progresLevel] adalah Progres Level di [levelAktif] sesudah pengesahan.
typedef HasilEvaluasiAsesmenUlang = ({
  double nilaiTotal,
  KeputusanAsesmen keputusan,
  Level levelAktif,
  StatusBelajar statusBelajar,
  Map<String, StatusBab> statusBab,
  double progresLevel,
  int gagalBeruntun,
  bool perluPendampinganKhusus,
});

/// Mengevaluasi asesmen ulang yang disahkan guru (PRD §5.6 butir 5–6, §5.7).
///
/// - [skorPerBab] memetakan id **setiap** bab di [level] ke skor asesmennya;
///   [ambangLulusBab] memetakan id yang sama ke ambang lulus bab.
/// - [statusBab] berisi status bab saat ini; bab tanpa entri dianggap
///   [StatusBab.awal].
/// - [statusBelajar] harus `SIAP_ASESMEN_ULANG`, selain itu
///   `ERR_PREREQUISITE_NOT_MET`.
///
/// Nilai Total ≥ 80,00 → lulus (lihat `asesmenUlangLulus` di
/// `status_belajar.dart`). Selain itu gagal: setiap bab diterapkan dengan
/// [terapkanSkorAsesmenUlangGagal], gagal beruntun +1, lalu status belajar
/// dihitung ulang dengan `hitungUlangStatusBelajar`. Biasanya hasilnya
/// `REMEDIAL_BAB`. Di Level 1, siswa bisa gagal karena Observasi Lisan
/// walaupun semua bab ≥ 80; tidak ada bab remedial, semua bab tuntas, jadi
/// statusnya tetap `SIAP_ASESMEN_ULANG` (PRD §13 asumsi 7).
HasilDomain<HasilEvaluasiAsesmenUlang> evaluasiAsesmenUlang({
  required Level level,
  required StatusBelajar statusBelajar,
  required Map<String, double> skorPerBab,
  required Map<String, double> ambangLulusBab,
  required Map<String, StatusBab> statusBab,
  required int gagalBeruntun,
  required DateTime waktuPengesahan,
  List<double>? observasiLisan,
}) {
  final gagal = sb.asesmenUlangGagal(statusBelajar);
  if (gagal is Gagal) return gagal;
  final double nilaiTotal;
  switch (hitungNilaiTotal(
    level: level,
    skorPerBab: skorPerBab.values,
    observasiLisan: observasiLisan,
  )) {
    case Berhasil(:final isi):
      nilaiTotal = isi;
    case final Gagal galat:
      return galat;
  }
  if (isLulusAsesmenUlang(nilaiTotal: nilaiTotal)) {
    return _lulus(nilaiTotal, statusBelajar, level);
  }
  if (!skorPerBab.keys.every(ambangLulusBab.containsKey)) {
    throw ArgumentError.value(
      ambangLulusBab,
      'ambangLulusBab',
      'harus memuat setiap bab di skorPerBab',
    );
  }
  final statusBabBaru = {
    for (final MapEntry(key: idBab, value: skor) in skorPerBab.entries)
      idBab: terapkanSkorAsesmenUlangGagal(
        statusBab[idBab] ?? StatusBab.awal,
        skor: skor,
        waktuPengesahan: waktuPengesahan,
        ambangLulusBab: ambangLulusBab[idBab]!,
      ),
  };
  final gagalBaru = gagalBeruntun + 1;
  return Berhasil((
    nilaiTotal: nilaiTotal,
    keputusan: KeputusanAsesmen.tetapPadaLevelRemedial,
    levelAktif: level,
    statusBelajar: sb.hitungUlangStatusBelajar(
      statusBelajar,
      statusBabBaru.values,
      jumlahBabLevelAktif: skorPerBab.length,
    ),
    statusBab: statusBabBaru,
    progresLevel: sb.progresLevel(
      jumlahBabTuntas: statusBabBaru.values.where((b) => b.isTuntas).length,
      jumlahBab: skorPerBab.length,
    ),
    gagalBeruntun: gagalBaru,
    perluPendampinganKhusus: perluPendampinganKhusus(gagalBeruntun: gagalBaru),
  ));
}

/// Lulus (PRD §5.6 butir 6): naik satu level atau Lulus Fase, progres 0,
/// gagal beruntun 0, Perlu Pendampingan Khusus mati.
HasilDomain<HasilEvaluasiAsesmenUlang> _lulus(
  double nilaiTotal,
  StatusBelajar statusBelajar,
  Level level,
) {
  switch (sb.asesmenUlangLulus(statusBelajar, levelAktif: level)) {
    case Berhasil(isi: (:final levelAktif, :final status)):
      return Berhasil((
        nilaiTotal: nilaiTotal,
        keputusan: status == StatusBelajar.lulusFase
            ? KeputusanAsesmen.lulusFase
            : KeputusanAsesmen.naikLevel,
        levelAktif: levelAktif,
        statusBelajar: status,
        statusBab: const {},
        progresLevel: 0,
        gagalBeruntun: 0,
        perluPendampinganKhusus: false,
      ));
    case final Gagal galat:
      return galat;
  }
}
