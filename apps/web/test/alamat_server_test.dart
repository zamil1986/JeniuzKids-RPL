import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_web/src/alamat_server.dart';

/// K9 (tiket 46): tanpa `ALAMAT_SERVER`, JeniuzKids Sekolah mencari server
/// di host yang sama dengan halaman, port 8080. Dengan begitu halaman yang
/// dibuka dari HP lewat `http://<IP laptop>:8000/` menjangkau server di
/// `http://<IP laptop>:8080/`, tanpa build ulang saat IP laptop berganti.
void main() {
  test('dibuka dari HP di hotspot: host halaman dengan port server', () {
    expect(
      alamatServerWeb(
        dariBuild: '',
        halaman: Uri.parse('http://192.168.43.10:8000/#/'),
      ),
      'http://192.168.43.10:8080/',
    );
  });

  test('dibuka di laptop: localhost dengan port server', () {
    expect(
      alamatServerWeb(
        dariBuild: '',
        halaman: Uri.parse('http://localhost:5050/'),
      ),
      'http://localhost:8080/',
    );
  });

  test('ALAMAT_SERVER yang diisi saat build menang, ditambah garis miring', () {
    expect(
      alamatServerWeb(
        dariBuild: 'http://10.0.0.5:9000',
        halaman: Uri.parse('http://192.168.43.10:8000/'),
      ),
      'http://10.0.0.5:9000/',
    );
  });

  test('halaman tanpa host (mis. berkas lokal) memakai localhost', () {
    expect(
      alamatServerWeb(dariBuild: '', halaman: Uri.parse('file:///tmp/a.html')),
      'http://localhost:8080/',
    );
  });
}
