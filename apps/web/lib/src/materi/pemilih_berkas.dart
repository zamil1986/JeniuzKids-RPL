import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

/// Membuka pemilih berkas peramban untuk [JenisBerkasSoal]; `null` bila guru
/// membatalkan. Isinya belum diperiksa.
typedef PemilihBerkas = Future<Uint8List?> Function(JenisBerkasSoal jenis);

final pemilihBerkasProvider = Provider<PemilihBerkas>((ref) => _pilih);

Future<Uint8List?> _pilih(JenisBerkasSoal jenis) async {
  final format = FormatBerkasSoal.values.where((f) => f.jenis == jenis);
  final berkas = await openFile(
    acceptedTypeGroups: [
      XTypeGroup(
        label: switch (jenis) {
          JenisBerkasSoal.audio => 'Rekaman suara',
          JenisBerkasSoal.ilustrasi => 'Gambar',
        },
        extensions: [for (final f in format) f.ekstensi],
        mimeTypes: [for (final f in format) f.mime],
      ),
    ],
  );
  return berkas?.readAsBytes();
}
