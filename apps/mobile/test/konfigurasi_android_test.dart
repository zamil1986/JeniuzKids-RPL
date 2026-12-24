import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// ADR-0012 (K-1, tiket 46): satu APK rilis menjangkau laptop demo lewat
/// HTTP polos di alamat apa pun, karena IP laptop di hotspot berasal dari
/// DHCP dan `network_security_config` tidak menerima rentang IP. Laptop ini
/// tidak bisa membangun APK, jadi uji ini memeriksa berkas yang dibaca Gradle.
void main() {
  final manifest = File(
    'android/app/src/main/AndroidManifest.xml',
  ).readAsStringSync();
  final konfigurasi = File(
    'android/app/src/main/res/xml/network_security_config.xml',
  ).readAsStringSync();

  test('manifest utama meminta izin INTERNET', () {
    expect(manifest, contains('android.permission.INTERNET'));
  });

  test('manifest utama memakai network_security_config', () {
    expect(
      manifest,
      contains('android:networkSecurityConfig="@xml/network_security_config"'),
    );
  });

  test('cleartext diizinkan untuk semua alamat, tanpa batas domain', () {
    expect(
      konfigurasi,
      matches(RegExp(r'<base-config\s+cleartextTrafficPermitted="true"')),
    );
    expect(konfigurasi, isNot(contains('<domain-config')));
  });

  test('build rilis tidak punya manifest yang menimpa izin itu', () {
    expect(
      File('android/app/src/release/AndroidManifest.xml').existsSync(),
      isFalse,
    );
  });
}
