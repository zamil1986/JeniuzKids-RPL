import 'dart:async';

/// Hitung mundur jeda berupa teks yang berganti tiap detik, tanpa kedip.
///
/// Setiap detik [sisaDetik] dibaca ulang dan hasilnya diberikan ke
/// [onDetik]; timer berhenti sendiri setelah memberikan 0. Mengembalikan
/// `null` bila tidak ada jeda. Pemakai membatalkan timer saat ditutup.
Timer? mulaiHitungMundur(
  int Function() sisaDetik,
  void Function(int sisa) onDetik,
) {
  if (sisaDetik() == 0) return null;
  return Timer.periodic(const Duration(seconds: 1), (t) {
    final sisa = sisaDetik();
    if (sisa == 0) t.cancel();
    onDetik(sisa);
  });
}
