import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// `packages/tampilan` tidak bergantung pada `packages/domain`, jadi label
/// penanda Perlu Pendampingan Khusus ditulis di kedua paket. Uji ini menjaga
/// keduanya tetap sama (REQ-D07: teks tanpa label medis).
void main() {
  test('label Perlu Pendampingan Khusus sama di domain dan tampilan', () {
    expect(
      StatusJeniuzKids.perluPendampinganKhusus.label,
      teksPerluPendampinganKhusus,
    );
  });
}
