import 'package:flutter/material.dart';

import 'ikon.dart';
import 'teks.dart';
import 'ukuran.dart';
import 'warna.dart';

/// Numpad untuk PIN Profil (Layar 0) dan Token Sesi Asesmen (Layar 6).
///
/// Isiannya dipegang pemakai: [onBerubah] memberi isian baru, dan pemakai
/// memeriksa sendiri saat panjangnya mencapai [panjang] lalu mengosongkannya
/// bila salah. Dipakai anak, jadi tombolnya ≥ 64 dp di register mana pun.
class Numpad extends StatelessWidget {
  const Numpad({
    super.key,
    required this.isi,
    required this.onBerubah,
    this.panjang = 4,
    this.aktif = true,
    this.tersembunyi = false,
  });

  /// Angka yang sudah diketik.
  final String isi;
  final ValueChanged<String> onBerubah;
  final int panjang;

  /// `false` mematikan semua tombol, mis. selama jeda setelah 5 kali salah.
  final bool aktif;

  /// `true` menampilkan titik, bukan angka (PIN Profil).
  final bool tersembunyi;

  void _tambah(String angka) {
    if (isi.length < panjang) onBerubah('$isi$angka');
  }

  void _hapus() => onBerubah(isi.substring(0, isi.length - 1));

  Widget _angka(String angka) => _Tombol(
    onPressed: aktif ? () => _tambah(angka) : null,
    child: Text(angka),
  );

  @override
  Widget build(BuildContext context) {
    final baris = [
      for (final angka in const ['123', '456', '789'])
        [for (final a in angka.characters) _angka(a)],
      [
        const SizedBox(width: UkuranNumpad.lebarTombol),
        _angka('0'),
        _Tombol(
          onPressed: aktif && isi.isNotEmpty ? _hapus : null,
          child: const Icon(
            IkonJeniuzKids.hapus,
            semanticLabel: 'Hapus angka terakhir',
          ),
        ),
      ],
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: Ruang.r2,
      children: [
        _Isian(isi: isi, panjang: panjang, tersembunyi: tersembunyi),
        const SizedBox(height: Ruang.r2),
        for (final tombol in baris)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Ruang.r2,
            children: tombol,
          ),
      ],
    );
  }
}

class _Tombol extends StatelessWidget {
  const _Tombol({required this.onPressed, required this.child});

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(
        UkuranNumpad.lebarTombol,
        UkuranNumpad.tinggiTombol,
      ),
      padding: EdgeInsets.zero,
      backgroundColor: WarnaJeniuzKids.permukaan,
      textStyle: TeksAnak.judul,
      iconSize: TeksAnak.judul.fontSize,
    ),
    child: child,
  );
}

/// Satu kotak per angka, diumumkan ke pembaca layar sebagai satu kalimat.
class _Isian extends StatelessWidget {
  const _Isian({
    required this.isi,
    required this.panjang,
    required this.tersembunyi,
  });

  final String isi;
  final int panjang;
  final bool tersembunyi;

  @override
  Widget build(BuildContext context) {
    final terisi = '${isi.length} dari $panjang angka terisi';
    return Semantics(
      container: true,
      liveRegion: true,
      label: tersembunyi || isi.isEmpty
          ? terisi
          : '$terisi: ${isi.characters.join(' ')}',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Ruang.r2,
          children: [
            for (var i = 0; i < panjang; i++)
              Container(
                constraints: const BoxConstraints(
                  minWidth: UkuranNumpad.lebarKotak,
                  minHeight: UkuranNumpad.tinggiKotak,
                ),
                decoration: BoxDecoration(
                  color: WarnaJeniuzKids.permukaan,
                  border: Border.all(color: WarnaJeniuzKids.garisKuat),
                  borderRadius: const BorderRadius.all(RadiusJeniuzKids.kecil),
                ),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: i >= isi.length
                      ? null
                      : tersembunyi
                      ? const _Titik()
                      : Text(isi[i], style: TeksAnak.judul),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Titik extends StatelessWidget {
  const _Titik();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: UkuranNumpad.titik,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: WarnaJeniuzKids.tinta,
        shape: BoxShape.circle,
      ),
    ),
  );
}
