import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

import '../../data/basis_data.dart';
import '../../keadaan/jam.dart';
import '../../keadaan/profil.dart';
import '../../keadaan/profil_anak_aktif.dart';

/// Layar 0: bottom sheet "Ganti Profil Anak" (PRD §9). Semua datanya dari HP,
/// jadi bisa dibuka 100% offline. PIN diperiksa dengan `verifikasiPin` dan
/// jeda 5 kali salah dengan `PembatasPercobaan.pinProfil` (PRD §5.10).
Future<void> bukaLembarGantiProfil(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => Theme(
        data: temaJeniuzKids(Register.anak),
        child: const LembarGantiProfil(),
      ),
    );

/// "Budi — Kelas I-A — Level 1".
String keteranganProfil(BarisProfilAnak p) {
  final level = p.levelAktif;
  final jenjang = level == null
      ? 'Belum asesmen awal'
      : 'Level ${level.urutan}';
  return '${p.namaPanggilan} — ${p.namaRombel} — $jenjang';
}

class LembarGantiProfil extends ConsumerStatefulWidget {
  const LembarGantiProfil({super.key});

  @override
  ConsumerState<LembarGantiProfil> createState() => _LembarGantiProfilState();
}

class _LembarGantiProfilState extends ConsumerState<LembarGantiProfil> {
  static const _pembatas = PembatasPercobaan.pinProfil;

  BarisProfilAnak? _terpilih;
  List<DateTime> _riwayatGagal = const [];
  String _isi = '';
  bool _memeriksa = false;
  bool _salah = false;
  int _sisaDetik = 0;
  Timer? _hitungMundur;

  @override
  void dispose() {
    _hitungMundur?.cancel();
    super.dispose();
  }

  Future<void> _pilih(BarisProfilAnak p) async {
    setState(() {
      _terpilih = p;
      _isi = '';
      _salah = false;
      _memeriksa = true;
    });
    final riwayat = await ref.read(simpananPinGagalProvider).baca(p.idSiswa);
    if (!mounted || _terpilih?.idSiswa != p.idSiswa) return;
    setState(() {
      _riwayatGagal = riwayat;
      _memeriksa = false;
    });
    _mulaiHitungMundur();
  }

  void _kembali() {
    _hitungMundur?.cancel();
    setState(() {
      _terpilih = null;
      _isi = '';
      _salah = false;
      _sisaDetik = 0;
    });
  }

  Future<void> _ketik(String isi) async {
    final p = _terpilih;
    if (p == null || _memeriksa || _sisaDetik > 0) return;
    setState(() {
      _isi = isi;
      if (isi.isNotEmpty) _salah = false;
    });
    if (isi.length < 4) return;

    final sekarang = ref.read(jamProvider)();
    if (_pembatas.periksa(_riwayatGagal, sekarang) is Gagal) {
      setState(() => _isi = '');
      _mulaiHitungMundur();
      return;
    }
    setState(() => _memeriksa = true);
    final cocok = await ref.read(pemeriksaPinProvider)(
      isi,
      p.pinSalt,
      p.pinHash,
    );
    final simpanan = ref.read(simpananPinGagalProvider);
    if (cocok) {
      await simpanan.simpan(p.idSiswa, const []);
      if (!mounted) return;
      ref.read(idProfilAktifProvider.notifier).buka(p.idSiswa);
      Navigator.of(context).pop();
      return;
    }
    final riwayat = _pembatas.catatGagal(_riwayatGagal, sekarang);
    await simpanan.simpan(p.idSiswa, riwayat);
    if (!mounted) return;
    setState(() {
      _riwayatGagal = riwayat;
      _isi = '';
      _salah = true;
      _memeriksa = false;
    });
    _mulaiHitungMundur();
  }

  /// Hitung mundur berupa teks yang berganti tiap detik, tanpa kedip.
  void _mulaiHitungMundur() {
    _hitungMundur?.cancel();
    _sisaDetik = _hitungSisaDetik();
    if (_sisaDetik == 0) return;
    setState(() {});
    _hitungMundur = Timer.periodic(const Duration(seconds: 1), (t) {
      final sisa = _hitungSisaDetik();
      if (sisa == 0) t.cancel();
      setState(() {
        _sisaDetik = sisa;
        if (sisa == 0) _salah = false;
      });
    });
  }

  int _hitungSisaDetik() {
    final sisa = _pembatas.sisaJeda(_riwayatGagal, ref.read(jamProvider)());
    return (sisa.inMilliseconds / Duration.millisecondsPerSecond).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final profil = ref.watch(profilPendampingProvider).value ?? const [];
    final terpilih = _terpilih;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(Ruang.r6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Ruang.r4,
        children: [
          Text('Ganti Profil Anak', style: TeksAnak.judul),
          if (terpilih == null) ...[
            Text('Pilih namamu.', style: TeksAnak.dasar),
            for (final p in profil) KartuProfilAnak(p, onPilih: _pilih),
          ] else
            ..._bagianPin(terpilih),
        ],
      ),
    );
  }

  List<Widget> _bagianPin(BarisProfilAnak p) {
    final terkunci = _sisaDetik > 0;
    final pesan = terkunci
        ? 'PIN salah 5 kali. Tunggu $_sisaDetik detik, lalu coba lagi.'
        : _salah
        ? 'PIN belum cocok. Coba lagi.'
        : null;
    return [
      KartuProfilAnak(p),
      Text('Ketik PIN ${p.namaPanggilan}.', style: TeksAnak.dasar),
      Center(
        child: Numpad(
          isi: _isi,
          onBerubah: _ketik,
          aktif: !terkunci && !_memeriksa,
          tersembunyi: true,
        ),
      ),
      if (pesan != null)
        Row(
          spacing: Ruang.r2,
          children: [
            Icon(terkunci ? IkonJeniuzKids.jeda : IkonJeniuzKids.info),
            Expanded(child: Text(pesan, style: TeksAnak.dasar)),
          ],
        ),
      OutlinedButton.icon(
        onPressed: _kembali,
        icon: const Icon(IkonJeniuzKids.kembali),
        label: const Text('Pilih teman lain'),
      ),
    ];
  }
}

/// Kartu avatar besar: avatar hewan, inisial, nama, rombel, dan level.
/// Profil yang belum asesmen awal tidak bisa dipilih karena belum punya
/// level untuk dilatih.
class KartuProfilAnak extends StatelessWidget {
  const KartuProfilAnak(this.profil, {super.key, this.onPilih});

  final BarisProfilAnak profil;

  /// `null` untuk kartu yang hanya ditampilkan.
  final ValueChanged<BarisProfilAnak>? onPilih;

  @override
  Widget build(BuildContext context) {
    final bisaDipilih = profil.levelAktif != null;
    final onPilih = this.onPilih;
    final isi = Padding(
      padding: const EdgeInsets.all(Ruang.r4),
      child: Row(
        spacing: Ruang.r4,
        children: [
          AvatarProfil(
            avatar: avatarUntuk(profil.idSiswa),
            inisial: profil.namaPanggilan,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Ruang.r1,
              children: [
                Text(keteranganProfil(profil), style: TeksAnak.dasar),
                if (!bisaDipilih)
                  Text(
                    'Bisa berlatih setelah asesmen awal dari guru.',
                    style: TeksAnak.label,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return Card(
      key: ValueKey('kartu-profil-${profil.namaPanggilan}'),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: TargetSentuh.anak),
        child: onPilih == null
            ? isi
            : InkWell(
                onTap: bisaDipilih ? () => onPilih(profil) : null,
                child: isi,
              ),
      ),
    );
  }
}
