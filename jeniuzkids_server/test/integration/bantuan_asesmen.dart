import 'package:jeniuzkids_server/src/generated/protocol.dart';

/// `skor_observasi_lisan` dengan kunci PRD §8.2.
Map<String, double> observasiUji(
  double ketepatan,
  double kelancaran,
  double pemahaman,
) => {
  'ketepatan_bunyi_huruf_suku_kata': ketepatan,
  'kelancaran_dekode_kata': kelancaran,
  'pemahaman_makna_lisan': pemahaman,
};

/// Jawaban untuk semua [soal]; [benar] yang pertama benar, sisanya salah.
List<JawabanSesi> jawabanUji(List<SoalDiagnostik> soal, {required int benar}) =>
    [
      for (final (i, s) in soal.indexed)
        JawabanSesi(
          idSoal: s.id,
          jawaban: i < benar
              ? s.kunciJawaban
              : s.kunciJawaban == 'A'
              ? 'B'
              : 'A',
        ),
    ];
