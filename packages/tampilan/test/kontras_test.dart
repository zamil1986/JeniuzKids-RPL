import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Rasio kontras WCAG 2.x.
double kontras(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

typedef W = WarnaJeniuzKids;

void main() {
  group('teks ≥ 4,5:1', () {
    final pasangan = <String, (Color, Color)>{
      'tinta di kertas': (W.tinta, W.kertas),
      'tinta di permukaan redup': (W.tinta, W.permukaanRedup),
      'tinta lembut di kertas': (W.tintaLembut, W.kertas),
      'tinta lembut di permukaan redup': (W.tintaLembut, W.permukaanRedup),
      'pada aksi di aksi': (W.padaAksi, W.aksi),
      'pada aksi di aksi tekan': (W.padaAksi, W.aksiTekan),
      'aksi di aksi lembut': (W.aksi, W.aksiLembut),
      'aksi di kertas': (W.aksi, W.kertas),
      'tinta lembut di permukaan': (W.tintaLembut, W.permukaan),
      'bab tuntas di lembutnya': (W.babTuntas, W.babTuntasLembut),
      'bab tuntas di kertas': (W.babTuntas, W.kertas),
      'pada wajib ulang di wajib ulang': (W.padaBabWajibUlang, W.babWajibUlang),
      'teks wajib ulang di lembutnya': (W.babWajibUlangTeks, W.babWajibUlangLembut),
      'bab siap di lembutnya': (W.babSiap, W.babSiapLembut),
      'pendampingan di lembutnya': (W.pendampingan, W.pendampinganLembut),
      'pada galat di galat': (W.padaGalat, W.galat),
      'galat di lembutnya': (W.galat, W.galatLembut),
      'offline di lembutnya': (W.offline, W.offlineLembut),
      'pada demo di demo': (W.padaDemo, W.demo),
    };
    pasangan.forEach((nama, p) {
      test(nama, () => expect(kontras(p.$1, p.$2), greaterThanOrEqualTo(4.5)));
    });
  });

  test('label setiap GayaStatus terbaca di latarnya (≥ 4,5:1)', () {
    for (final s in [
      StatusJeniuzKids.babTuntas,
      StatusJeniuzKids.babWajibUlang,
      StatusJeniuzKids.remedialBab,
      StatusJeniuzKids.babSiap,
      StatusJeniuzKids.perluPendampinganKhusus,
      StatusJeniuzKids.offline,
      StatusJeniuzKids.galat,
    ]) {
      expect(kontras(s.warnaTeks, s.warnaLatar), greaterThanOrEqualTo(4.5), reason: s.label);
    }
  });

  test('tepi kontrol ≥ 3:1', () {
    expect(kontras(W.garisKuat, W.kertas), greaterThanOrEqualTo(3));
    expect(kontras(W.garisKuat, W.permukaan), greaterThanOrEqualTo(3));
  });

  test('aksi, Bab Siap, dan Bab Tuntas memakai warna berbeda (ADR-0009)', () {
    expect(W.aksi, isNot(W.babSiap));
    expect(W.aksi, isNot(W.babTuntas));
    expect(W.babSiap, isNot(W.babTuntas));
  });

  test('status siswa tidak pernah memakai merah galat', () {
    for (final s in [
      StatusJeniuzKids.babTuntas,
      StatusJeniuzKids.babWajibUlang,
      StatusJeniuzKids.remedialBab,
      StatusJeniuzKids.babSiap,
      StatusJeniuzKids.perluPendampinganKhusus,
      StatusJeniuzKids.offline,
    ]) {
      expect(s.warna, isNot(W.galat), reason: s.label);
      expect(s.warnaTeks, isNot(W.galat), reason: s.label);
    }
  });
}
