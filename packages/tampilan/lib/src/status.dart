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

  /// Siswa berstatus `SIAP_ASESMEN_ULANG`.
  static const siapAsesmenUlang = GayaStatus(
    label: 'Siap Asesmen Ulang',
    ikon: IkonJeniuzKids.siapAsesmenUlang,
    warna: WarnaJeniuzKids.babSiap,
    warnaLatar: WarnaJeniuzKids.babSiapLembut,
    warnaTeks: WarnaJeniuzKids.babSiap,
  );

  /// Siswa berstatus `BELUM_ASESMEN_AWAL`; labelnya menurut Layar 3 (PRD §9).
  static const ujiAsesmenAwal = GayaStatus(
    label: 'Uji Asesmen Awal',
    ikon: IkonJeniuzKids.ujiAsesmenAwal,
    warna: WarnaJeniuzKids.tintaLembut,
    warnaLatar: WarnaJeniuzKids.permukaanRedup,
    warnaTeks: WarnaJeniuzKids.tintaLembut,
  );

  static const lulusFase = GayaStatus(
    label: 'Lulus Fase',
    ikon: IkonJeniuzKids.lulusFase,
    warna: WarnaJeniuzKids.babTuntas,
    warnaLatar: WarnaJeniuzKids.babTuntasLembut,
    warnaTeks: WarnaJeniuzKids.babTuntas,
  );

  /// Percobaan di Antrean Tertunda: sudah tersimpan di HP, belum diterima
  /// server. Keadaan normal, jadi warnanya sama dengan [offline].
  static const tertunda = GayaStatus(
    label: 'Tertunda',
    ikon: IkonJeniuzKids.waktu,
    warna: WarnaJeniuzKids.offline,
    warnaLatar: WarnaJeniuzKids.offlineLembut,
    warnaTeks: WarnaJeniuzKids.offline,
  );

  /// Percobaan yang sudah diterima server (ack sinkronisasi). Netral seperti
  /// [tertunda]; keduanya dibedakan ikon dan label.
  static const diterima = GayaStatus(
    label: 'Diterima',
    ikon: IkonJeniuzKids.centang,
    warna: WarnaJeniuzKids.offline,
    warnaLatar: WarnaJeniuzKids.offlineLembut,
    warnaTeks: WarnaJeniuzKids.offline,
  );

  static const offline = GayaStatus(
    label: 'Offline',
    ikon: IkonJeniuzKids.offline,
    warna: WarnaJeniuzKids.offline,
    warnaLatar: WarnaJeniuzKids.offlineLembut,
    warnaTeks: WarnaJeniuzKids.offline,
  );

  /// HP tersambung ke jaringan (indikator Layar 1). Sama netralnya dengan
  /// [offline]; keduanya dibedakan ikon dan label.
  static const online = GayaStatus(
    label: 'Online',
    ikon: IkonJeniuzKids.online,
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

  /// Semua gaya status, untuk galeri dan uji.
  static const semua = [
    babTuntas,
    babWajibUlang,
    remedialBab,
    babSiap,
    perluPendampinganKhusus,
    siapAsesmenUlang,
    ujiAsesmenAwal,
    lulusFase,
    tertunda,
    diterima,
    offline,
    online,
    galat,
  ];
}
