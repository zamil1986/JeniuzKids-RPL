final _polaTanggal = RegExp(
  r'^(?<hari>\d{1,2})[-/. ](?<bulan>\d{1,2})[-/. ](?<tahun>\d{4})$',
);

/// Tanggal dari ketikan hari-bulan-tahun, mis. `17-05-2019`, sebagai tengah
/// malam UTC. `null` bila bentuknya salah atau tanggalnya tidak ada
/// (31-02-2019).
DateTime? bacaTanggal(String teks) {
  final cocok = _polaTanggal.firstMatch(teks.trim());
  if (cocok == null) return null;
  int bagian(String nama) => int.parse(cocok.namedGroup(nama)!);
  final tanggal = DateTime.utc(
    bagian('tahun'),
    bagian('bulan'),
    bagian('hari'),
  );
  // DateTime menggeser 31 Februari ke Maret, jadi cocokkan lagi.
  return tanggal.month == bagian('bulan') && tanggal.day == bagian('hari')
      ? tanggal
      : null;
}
