import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:test/test.dart';

void main() {
  test('Client hasil generate bisa dibuat dengan alamat server', () {
    final client = Client('http://localhost:8080/');
    addTearDown(client.close);

    expect(client.host, 'http://localhost:8080/');
  });
}
