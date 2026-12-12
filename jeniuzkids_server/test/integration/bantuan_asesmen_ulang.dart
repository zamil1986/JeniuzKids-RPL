import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Data asesmen ulang tanpa seed (pola `_Dasar` di `constraint_test.dart`):
/// satu guru berakun, satu rombel, satu siswa `SIAP_ASESMEN_ULANG` di
/// [level], dan [jumlahBab] bab di level itu. Setiap bab punya
/// [soalPerBab] soal asesmen ulang berkunci `A`, jadi skor bab bisa dipilih
/// per 100/[soalPerBab] (20 soal → kelipatan 5). Basis data uji kosong,
/// sehingga level itu hanya berisi bab-bab ini.
final class FixturAsesmenUlang {
  FixturAsesmenUlang._(this._db, this.guru, this.rombel, this.siswa, this.bab);

  static const usernameGuru = 'guru.ulang';
  static const sandiGuru = 'rahasia123';
  static const soalPerBab = 20;

  final Session _db;
  final Pengguna guru;
  final Rombel rombel;
  Siswa siswa;

  /// Urut menurut nomor bab, mulai dari Bab 1.
  final List<MateriBab> bab;

  static Future<FixturAsesmenUlang> buat(
    Session db, {
    required Level level,
    required int jumlahBab,
    int gagalBeruntun = 0,
  }) async {
    final guru = await buatAkun(
      db,
      namaLengkap: 'Ibu Guru Uji',
      username: usernameGuru,
      kataSandi: sandiGuru,
      peran: Peran.guruKelas,
    );
    final rombel = await Rombel.db.insertRow(
      db,
      Rombel(
        namaRombel: 'Kelas Uji',
        tingkatKelas: 1,
        tahunAjaran: '2026/2027',
        idGuruWali: guru.id!,
      ),
    );
    final siswa = await Siswa.db.insertRow(
      db,
      Siswa(
        nisnLokal: 'uji-ulang',
        namaLengkap: 'Budi Uji',
        namaPanggilan: 'Budi',
        idRombel: rombel.id!,
        idLevelAktif: level.kode,
        statusBelajar: StatusBelajar.siapAsesmenUlang.kode,
        persentaseProgres: 90,
        jumlahGagalAsesmenBeruntun: gagalBeruntun,
        perluPendampinganKhusus: perluPendampinganKhusus(
          gagalBeruntun: gagalBeruntun,
        ),
      ),
    );
    final bab = <MateriBab>[];
    for (var nomor = 1; nomor <= jumlahBab; nomor++) {
      bab.add(await babBaru(db, level, nomor));
    }
    return FixturAsesmenUlang._(db, guru, rombel, siswa, bab);
  }

  /// Bab [nomor] di [level] dengan [soalPerBab] soal asesmen ulang.
  static Future<MateriBab> babBaru(Session db, Level level, int nomor) async {
    final bab = await MateriBab.db.insertRow(
      db,
      MateriBab(
        idLevel: level.kode,
        kategoriKompetensi: 'LITERASI',
        nomorUrutBab: nomor,
        judulBab: 'Bab Uji $nomor',
        ukuranPaketKb: 100,
      ),
    );
    await Soal.db.insert(db, [
      for (var i = 0; i < soalPerBab; i++)
        Soal(
          idBab: bab.id,
          peruntukanSoal: 'ASESMEN_ULANG',
          jenisKompetensiSoal: 'PEMAHAMAN_ISI',
          pertanyaanTeks: 'Soal $i bab $nomor',
          opsiA: 'a',
          opsiB: 'b',
          opsiC: 'c',
          kunciJawaban: 'A',
        ),
    ]);
    return bab;
  }

  /// Sesi `DIKIRIM` dengan jawaban yang menghasilkan [skor] per bab (urut
  /// menurut [bab]); skor harus kelipatan 100/[soalPerBab].
  Future<SesiAsesmenUlang> sesiDikirim(
    List<double> skor, {
    String status = 'DIKIRIM',
  }) async {
    final jawaban = <JawabanSesi>[];
    for (final (i, b) in bab.indexed) {
      final soal = await Soal.db.find(
        _db,
        where: (s) => s.idBab.equals(b.id),
        orderBy: (s) => s.id,
      );
      final benar = (skor[i] / 100 * soalPerBab).round();
      for (final (j, s) in soal.indexed) {
        jawaban.add(JawabanSesi(idSoal: s.id!, jawaban: j < benar ? 'A' : 'B'));
      }
    }
    final mulai = DateTime.utc(2026, 12, 1, 8);
    return SesiAsesmenUlang.db.insertRow(
      _db,
      SesiAsesmenUlang(
        idSiswa: siswa.id!,
        idRombel: rombel.id!,
        idLevelDiuji: siswa.idLevelAktif!,
        idGuruPembuat: guru.id!,
        token: '1234',
        kedaluwarsaPada: mulai.add(masaBerlakuTokenSesi),
        statusSesi: status,
        jawaban: jawaban,
        waktuMulai: mulai,
        waktuDikirim: mulai.add(const Duration(minutes: 20)),
      ),
    );
  }

  /// Baris siswa terbaru dari basis data.
  Future<Siswa> siswaTerbaru() async =>
      siswa = (await Siswa.db.findById(_db, siswa.id!))!;

  /// Status bab siswa per nomor bab; bab tanpa baris tidak ada.
  Future<Map<int, StatusBabSiswa>> statusBab() async {
    final baris = await StatusBabSiswa.db.find(
      _db,
      where: (s) => s.idSiswa.equals(siswa.id),
    );
    return {
      for (final b in bab)
        if (baris.where((s) => s.idBab == b.id).firstOrNull case final s?)
          b.nomorUrutBab: s,
    };
  }
}
