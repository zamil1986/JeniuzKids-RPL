import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  const saltA = '00112233445566778899aabbccddeeff';
  const saltB = 'ffeeddccbbaa99887766554433221100';

  group('hashPin: PBKDF2-SHA256 dengan salt per siswa (PRD §5.10)', () {
    test('cocok dengan vektor dari implementasi rujukan (Python hashlib)', () {
      // hashlib.pbkdf2_hmac('sha256', b'1234', salt, 20000).hex()
      expect(
        hashPin(pin: '1234', saltHex: saltA),
        '1eeaf002a05b931ed2f5dd9fd99fc48b215f8e2dc3f300d356eb83bfe6a4adb4',
      );
    });

    test('salt berbeda menghasilkan hash berbeda', () {
      expect(
        hashPin(pin: '1234', saltHex: saltA),
        isNot(hashPin(pin: '1234', saltHex: saltB)),
      );
    });

    test('PIN bukan 4 digit adalah kesalahan pemrogram', () {
      expect(() => hashPin(pin: '123', saltHex: saltA), throwsArgumentError);
      expect(() => hashPin(pin: '12a4', saltHex: saltA), throwsArgumentError);
    });
  });

  group('verifikasiPin', () {
    final hash = hashPin(pin: '1234', saltHex: saltA);

    test('PIN benar lolos', () {
      expect(verifikasiPin(pin: '1234', saltHex: saltA, hashHex: hash), isTrue);
    });

    test('PIN salah gagal', () {
      expect(
        verifikasiPin(pin: '4321', saltHex: saltA, hashHex: hash),
        isFalse,
      );
    });

    test('PIN benar dengan salt lain gagal', () {
      expect(
        verifikasiPin(pin: '1234', saltHex: saltB, hashHex: hash),
        isFalse,
      );
    });
  });
}
