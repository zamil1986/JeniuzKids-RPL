import 'package:flutter/widgets.dart';

import 'ikon.dart';
import 'warna.dart';

/// Tampilan satu status: selalu warna + ikon + label, tidak pernah warna saja.
@immutable
class GayaStatus {
  const GayaStatus({
    required this.label,
    required this.ikon,
    required this.warna,
    required this.warnaLatar,
    required this.warnaTeks,
  });

  /// Label status sesuai glosarium (CONTEXT.md).
  final String label;
  final IconData ikon;

  /// Warna ikon dan tepi.
  final Color warna;

  /// Latar lencana.
  final Color warnaLatar;

  /// Warna teks label di atas [warnaLatar] (kontras ≥ 4,5:1).
  final Color warnaTeks;
}

/// Gaya status yang dipakai bersama layar anak dan layar pendamping, agar
/// Bab Tuntas di peta bab dan di dasbor wali tampak sebagai benda yang sama.
abstract final class StatusJeniuzKids {
  static const babTuntas = GayaStatus(
    label: 'Tuntas',
    ikon: IkonJeniuzKids.tuntas,
    warna: WarnaJeniuzKids.babTuntas,
    warnaLatar: WarnaJeniuzKids.babTuntasLembut,
    warnaTeks: WarnaJeniuzKids.babTuntas,
  );

  static const babWajibUlang = GayaStatus(
    label: 'Wajib Ulang',
    ikon: IkonJeniuzKids.wajibUlang,
    warna: WarnaJeniuzKids.babWajibUlang,
    warnaLatar: WarnaJeniuzKids.babWajibUlangLembut,
    warnaTeks: WarnaJeniuzKids.babWajibUlangTeks,
  );

  static const remedialBab = GayaStatus(
    label: 'Remedial Bab',
    ikon: IkonJeniuzKids.wajibUlang,
    warna: WarnaJeniuzKids.babWajibUlang,
    warnaLatar: WarnaJeniuzKids.babWajibUlangLembut,
    warnaTeks: WarnaJeniuzKids.babWajibUlangTeks,
  );

  static const babSiap = GayaStatus(
    label: 'Siap Dikerjakan',
    ikon: IkonJeniuzKids.siap,
    warna: WarnaJeniuzKids.babSiap,
    warnaLatar: WarnaJeniuzKids.babSiapLembut,
    warnaTeks: WarnaJeniuzKids.babSiap,
  );

  static const perluPendampinganKhusus = GayaStatus(
    label: 'Perlu Pendampingan Khusus Guru & Orang Tua',
    ikon: IkonJeniuzKids.pendampingan,
    warna: WarnaJeniuzKids.pendampingan,
    warnaLatar: WarnaJeniuzKids.pendampinganLembut,
    warnaTeks: WarnaJeniuzKids.pendampingan,
  );

  static const offline = GayaStatus(
    label: 'Offline',
    ikon: IkonJeniuzKids.offline,
    warna: WarnaJeniuzKids.offline,
    warnaLatar: WarnaJeniuzKids.offlineLembut,
    warnaTeks: WarnaJeniuzKids.offline,
  );

  /// Hanya untuk galat sistem (token salah, gagal kirim, istilah klinis ditolak).
  static const galat = GayaStatus(
    label: 'Galat',
    ikon: IkonJeniuzKids.galat,
    warna: WarnaJeniuzKids.galat,
    warnaLatar: WarnaJeniuzKids.galatLembut,
    warnaTeks: WarnaJeniuzKids.galat,
  );
}
