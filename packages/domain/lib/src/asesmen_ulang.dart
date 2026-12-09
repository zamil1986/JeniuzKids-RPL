/// Akibat asesmen ulang yang gagal pada status bab dan penanda pendampingan
/// (PRD §5.7). Nilai Total dan keputusan asesmen ditambahkan di tiket 17.
library;

import 'pembulatan.dart';
import 'status_bab.dart';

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
  final remedial = skorAsesmen < ambangTuntasAsesmen;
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

/// Apakah siswa Perlu Pendampingan Khusus setelah [gagalBeruntun] kali gagal
/// asesmen ulang berturut-turut.
bool perluPendampinganKhusus({required int gagalBeruntun}) =>
    gagalBeruntun >= ambangPendampinganKhusus;
