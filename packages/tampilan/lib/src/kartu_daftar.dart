import 'package:flutter/material.dart';

import 'ukuran.dart';

/// Kartu berisi daftar baris (mis. `ListTile`) yang dipisah garis tipis.
/// Garis hanya ada di antara baris, tidak di atas atau di bawahnya.
class KartuDaftar extends StatelessWidget {
  const KartuDaftar({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, anak) in children.indexed) ...[
          if (i > 0) const Divider(height: TebalGaris.tipis),
          anak,
        ],
      ],
    ),
  );
}
