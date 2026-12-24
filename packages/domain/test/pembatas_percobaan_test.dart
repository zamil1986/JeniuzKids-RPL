import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 9, 8);
  DateTime pada({int menit = 0, int detik = 0}) =>
      t0.add(Duration(minutes: menit, seconds: detik));

  const ditolak = Gagal(KodeGalat.terlaluBanyakPercobaan);
  const diizinkan = Berhasil<void>(null);

  List<DateTime> gagalBerturut(
    PembatasPercobaan p,
    List<DateTime> waktu, [
    List<DateTime> awal = const [],
  ]) {
    var riwayat = awal;
    for (final w in waktu) {
      riwayat = p.catatGagal(riwayat, w);
    }
    return riwayat;
  }

  group('PIN Profil: 5 kali salah → jeda 30 dtk (PRD §5.10)', () {
    const p = PembatasPercobaan.pinProfil;

    test('gagal ke-5 pada t=0 → ditolak pada t=29, diizinkan pada t=30', () {
      final riwayat = gagalBerturut(p, [
        pada(detik: -40),
        pada(detik: -30),
        pada(detik: -20),
        pada(detik: -10),
        pada(),
      ]);
      expect(p.periksa(riwayat, pada(detik: 29)), ditolak);
      expect(p.periksa(riwayat, pada(detik: 30)), diizinkan);
    });

    test('4 kali salah belum ditolak', () {
      final riwayat = gagalBerturut(p, [pada(), pada(), pada(), pada()]);
      expect(p.periksa(riwayat, pada(detik: 1)), diizinkan);
    });

    test('setelah jeda habis, satu kali salah lagi tidak langsung menolak', () {
      var riwayat = gagalBerturut(p, List.filled(5, pada()));
      riwayat = p.catatGagal(riwayat, pada(detik: 31));
      expect(p.periksa(riwayat, pada(detik: 32)), diizinkan);
    });

    test('riwayat kosong (sesudah PIN benar) diizinkan', () {
      expect(p.periksa(const [], pada()), diizinkan);
    });
  });

  group('Token Perangkat Kelas: 5 kali salah → jeda 60 dtk (PRD §5.6)', () {
    const p = PembatasPercobaan.tokenPerangkatKelas;

    test('ditolak pada t=59, diizinkan pada t=60', () {
      final riwayat = gagalBerturut(p, List.filled(5, pada()));
      expect(p.periksa(riwayat, pada(detik: 59)), ditolak);
      expect(p.periksa(riwayat, pada(detik: 60)), diizinkan);
    });
  });

  group('sisaJeda untuk hitung mundur di layar', () {
    const p = PembatasPercobaan.tokenPerangkatKelas;

    test('setelah 5 kali salah, sisanya dihitung dari gagal terakhir', () {
      final riwayat = gagalBerturut(p, List.filled(5, pada()));
      expect(p.sisaJeda(riwayat, pada()), const Duration(seconds: 60));
      expect(
        p.sisaJeda(riwayat, pada(detik: 45)),
        const Duration(seconds: 15),
      );
    });

    test('nol bila tidak sedang dijeda', () {
      final empatKali = gagalBerturut(p, List.filled(4, pada()));
      final limaKali = gagalBerturut(p, List.filled(5, pada()));
      expect(p.sisaJeda(const [], pada()), Duration.zero);
      expect(p.sisaJeda(empatKali, pada()), Duration.zero);
      expect(p.sisaJeda(limaKali, pada(detik: 60)), Duration.zero);
    });

    test('dalam detik untuk layar, dibulatkan ke atas', () {
      final riwayat = gagalBerturut(p, List.filled(5, pada()));
      final lewatSedikit = pada(detik: 45).add(const Duration(milliseconds: 1));
      expect(p.sisaJedaDetik(riwayat, pada(detik: 45)), 15);
      expect(p.sisaJedaDetik(riwayat, lewatSedikit), 15);
      expect(p.sisaJedaDetik(riwayat, pada(detik: 60)), 0);
    });
  });

  group('Login server: 5 gagal per 15 menit (PRD §5.14)', () {
    const p = PembatasPercobaan.loginServer;

    test('5 gagal dalam 15 menit → ditolak 429 sampai jendela berakhir', () {
      final riwayat = gagalBerturut(p, [
        pada(),
        pada(menit: 1),
        pada(menit: 2),
        pada(menit: 3),
        pada(menit: 4),
      ]);
      final hasil = p.periksa(riwayat, pada(menit: 5));
      expect(hasil, ditolak);
      expect((hasil as Gagal).kode.kategori.angka, 429);
      expect(p.periksa(riwayat, pada(menit: 18, detik: 59)), ditolak);
      expect(p.periksa(riwayat, pada(menit: 19)), diizinkan);
    });

    test('5 gagal yang tersebar lebih dari 15 menit tidak menolak', () {
      final riwayat = gagalBerturut(p, [
        pada(),
        pada(menit: 5),
        pada(menit: 10),
        pada(menit: 15),
        pada(menit: 20),
      ]);
      expect(p.periksa(riwayat, pada(menit: 21)), diizinkan);
    });
  });
}
