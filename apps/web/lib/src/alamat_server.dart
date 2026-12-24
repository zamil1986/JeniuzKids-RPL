/// Alamat server Serverpod untuk JeniuzKids Sekolah (ADR-0012, K9 tiket 46).
library;

/// Port server API di laptop demo, sama dengan `SERVER_PORT` bawaan di
/// `.env.example`. Ditulis sebagai teks karena dipakai sebagai bagian alamat.
const portServerBawaan = '8080';

/// Alamat server yang dipakai klien.
///
/// [dariBuild] adalah isi `--dart-define=ALAMAT_SERVER=...`; bila diisi,
/// nilainya dipakai (ditambah `/` di akhir). Bila kosong, server dicari di
/// host yang sama dengan [halaman] (`Uri.base`) pada [portServerBawaan], jadi
/// satu build bisa dibuka dari laptop maupun dari HP di hotspot walau IP
/// laptop berganti. Halaman tanpa host memakai `localhost`.
String alamatServerWeb({required String dariBuild, required Uri halaman}) {
  final isian = dariBuild.trim();
  if (isian.isNotEmpty) return isian.endsWith('/') ? isian : '$isian/';
  return Uri(
    scheme: halaman.scheme == 'https' ? 'https' : 'http',
    host: halaman.host.isEmpty ? 'localhost' : halaman.host,
    port: int.parse(portServerBawaan),
    path: '/',
  ).toString();
}
