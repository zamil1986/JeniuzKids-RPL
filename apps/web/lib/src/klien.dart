import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';

/// Klien Serverpod untuk semua endpoint selain login. Dipasang di `main.dart`
/// dari `LayananAkunServerpod.klien`, sehingga token login ikut terkirim.
/// Layar memakainya lewat layanan per fitur, bukan langsung.
final klienProvider = Provider<Client>(
  (ref) => throw UnimplementedError(
    'klienProvider wajib di-override di main.dart atau di uji.',
  ),
);
