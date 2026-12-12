import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_web/aplikasi.dart';

UuidValue idUji(int nomor) => UuidValue.fromString(
  '00000000-0000-4000-8000-${'$nomor'.padLeft(12, '0')}',
);

RingkasanRombel rombelUji(int nomor, String nama, {int tingkatKelas = 1}) =>
    RingkasanRombel(
      id: idUji(nomor),
      namaRombel: nama,
      tingkatKelas: tingkatKelas,
      tahunAjaran: '2026/2027',
      kuotaMaksimal: 28,
      jumlahSiswaAktif: 0,
    );

SiswaRombel siswaUji(
  int nomor,
  String nama, {
  required RingkasanRombel rombel,
  Level? level,
  StatusBelajar? statusBelajar,
  double progres = 0,
  StatusKeanggotaan keanggotaan = StatusKeanggotaan.aktif,
  bool dianonimkan = false,
  bool perluPendampinganKhusus = false,
  List<int> nomorBabRemedial = const [],
  List<SinkronPerangkat> sinkronPerangkat = const [],
}) => SiswaRombel(
  id: idUji(nomor),
  idRombel: rombel.id,
  nisnLokal: 'NISN-$nomor',
  namaLengkap: nama,
  namaPanggilan: nama.split(' ').first,
  idLevelAktif: level?.kode,
  statusBelajar:
      (statusBelajar ??
              (level == null
                  ? StatusBelajar.belumAsesmenAwal
                  : StatusBelajar.berlatih))
          .kode,
  persentaseProgres: progres,
  perluPendampinganKhusus: perluPendampinganKhusus,
  statusKeanggotaan: keanggotaan.kode,
  sudahDianonimkan: dianonimkan,
  nomorBabRemedial: nomorBabRemedial,
  sinkronPerangkat: sinkronPerangkat,
);

/// Server palsu di memori. [galat] dilempar sekali oleh panggilan berikutnya.
class LayananRombelPalsu implements LayananRombel {
  LayananRombelPalsu({this.rombel = const [], this.siswa = const []});

  List<RingkasanRombel> rombel;
  List<SiswaRombel> siswa;
  Object? galat;
  DataSiswaBaru? dataTerkirim;
  final perangkat = <(UuidValue, String, String)>[];

  void _mungkinGagal() {
    final g = galat;
    galat = null;
    if (g != null) throw g;
  }

  @override
  Future<List<RingkasanRombel>> daftarRombel() async {
    _mungkinGagal();
    return [
      for (final r in rombel)
        r.copyWith(
          jumlahSiswaAktif: siswa
              .where(
                (s) => s.idRombel == r.id && s.statusKeanggotaan == 'AKTIF',
              )
              .length,
        ),
    ];
  }

  @override
  Future<RingkasanRombel> buatRombel({
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
  }) async {
    _mungkinGagal();
    final baru = rombelUji(
      900 + rombel.length,
      namaRombel,
      tingkatKelas: tingkatKelas,
    ).copyWith(tahunAjaran: tahunAjaran);
    rombel = [...rombel, baru];
    return baru;
  }

  @override
  Future<List<SiswaRombel>> daftarSiswa(UuidValue idRombel) async {
    _mungkinGagal();
    return siswa.where((s) => s.idRombel == idRombel).toList();
  }

  @override
  Future<HasilPendaftaranSiswa> daftarkanSiswa(
    UuidValue idRombel,
    DataSiswaBaru data,
  ) async {
    _mungkinGagal();
    dataTerkirim = data;
    final baru = siswaUji(
      800 + siswa.length,
      data.namaLengkap,
      rombel: rombel.singleWhere((r) => r.id == idRombel),
    ).copyWith(namaWali: data.namaWali ?? 'Pak Slamet');
    siswa = [...siswa, baru];
    return HasilPendaftaranSiswa(
      siswa: baru,
      waliSudahPunyaAkun: data.namaWali == null,
    );
  }

  @override
  Future<SiswaRombel> ubahStatusKeanggotaan(
    UuidValue idSiswa,
    StatusKeanggotaan status,
  ) async {
    _mungkinGagal();
    siswa = [
      for (final s in siswa)
        s.id == idSiswa ? s.copyWith(statusKeanggotaan: status.kode) : s,
    ];
    return siswa.singleWhere((s) => s.id == idSiswa);
  }

  @override
  Future<String> buatPerangkatKelas(
    UuidValue idRombel, {
    required String username,
    required String kataSandi,
  }) async {
    _mungkinGagal();
    perangkat.add((idRombel, username, kataSandi));
    return username.toLowerCase();
  }
}
