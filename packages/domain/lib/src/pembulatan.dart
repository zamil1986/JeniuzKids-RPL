/// Membulatkan [nilai] ke 2 desimal dengan aturan half-up (PRD §5).
///
/// Semua ambang (85,00 progres level, 80,00 skor asesmen, ambang lulus bab)
/// dibandingkan setelah nilainya dibulatkan dengan fungsi ini.
///
/// Literal seperti `79.995` tidak bisa disimpan persis sebagai `double`
/// (nilainya 79,99499…). Karena itu nilai yang sudah dikali 100 digeser
/// sedikit menjauhi nol sebelum dibulatkan, supaya kasus "tepat ,5" tetap naik.
/// Pergeseran 1e-9 relatif jauh di bawah ketelitian skor (0,01), jadi tidak
/// mengubah hasil untuk nilai yang memang di bawah ,5.
double bulatkanDuaDesimal(double nilai) {
  final kaliSeratus = nilai * 100;
  final toleransi = 1e-9 * (kaliSeratus.abs() < 1 ? 1 : kaliSeratus.abs());
  final bergeser = kaliSeratus.isNegative
      ? kaliSeratus - toleransi
      : kaliSeratus + toleransi;
  return bergeser.round() / 100;
}

/// Skor, Nilai Total, atau persentase untuk ditampilkan: dibulatkan dengan
/// [bulatkanDuaDesimal], koma desimal, tanpa nol berlebih. Contoh: 80 →
/// "80", 42,5 → "42,5", 56,666 → "56,67". Dipakai JeniuzKids dan JeniuzKids
/// Sekolah agar angka yang sama tampil sama.
String tulisSkor(double skor) {
  final dibulatkan = bulatkanDuaDesimal(skor);
  if (dibulatkan == dibulatkan.truncateToDouble()) {
    return '${dibulatkan.toInt()}';
  }
  var teks = dibulatkan.toStringAsFixed(2);
  if (teks.endsWith('0')) teks = teks.substring(0, teks.length - 1);
  return teks.replaceAll('.', ',');
}
