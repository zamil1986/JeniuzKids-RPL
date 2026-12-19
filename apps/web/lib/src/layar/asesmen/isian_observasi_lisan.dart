import 'package:flutter/material.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

String labelIndikator(IndikatorObservasiLisan indikator) => switch (indikator) {
  IndikatorObservasiLisan.ketepatanBunyi =>
    'Ketepatan bunyi huruf dan suku kata',
  IndikatorObservasiLisan.kelancaranDekode => 'Kelancaran membaca kata',
  IndikatorObservasiLisan.pemahamanMakna => 'Pemahaman isi yang dibaca',
};

/// Tiga slider Observasi Lisan (Layar 4; asesmen awal dan asesmen ulang
/// Level 1). Indikator yang belum disentuh tidak ada di [skor], agar skor 0
/// dan "belum dinilai" tidak tertukar.
class IsianObservasiLisan extends StatelessWidget {
  const IsianObservasiLisan({
    super.key,
    required this.skor,
    required this.onBerubah,
  });

  final Map<IndikatorObservasiLisan, double> skor;
  final void Function(IndikatorObservasiLisan indikator, double skor) onBerubah;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Ruang.r4,
    children: [
      Text('Membaca lisan', style: Theme.of(context).textTheme.titleLarge),
      const Text(
        'Minta anak membaca nyaring, lalu geser penanda sesuai kemampuannya '
        '(0 sampai 100).',
      ),
      for (final i in IndikatorObservasiLisan.values) _slider(i),
    ],
  );

  Widget _slider(IndikatorObservasiLisan indikator) {
    final skorIndikator = skor[indikator];
    void ubah(double baru) => onBerubah(indikator, baru);
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: Ruang.r2,
            children: [
              Expanded(child: Text(labelIndikator(indikator))),
              Text(
                skorIndikator == null
                    ? 'Belum dinilai'
                    : '${skorIndikator.round()}',
              ),
            ],
          ),
          Slider(
            key: ValueKey(indikator),
            value: skorIndikator ?? 0,
            max: skorObservasiMaks,
            divisions: skorObservasiMaks ~/ langkahSkorObservasi,
            semanticFormatterCallback: (v) => '${v.round()}',
            onChanged: ubah,
            // onChanged tidak dipanggil bila skornya tetap 0.
            onChangeEnd: skorIndikator == null ? ubah : null,
          ),
        ],
      ),
    );
  }
}
