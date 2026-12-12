import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'teks.dart';
import 'warna.dart';

/// Avatar profil anak: ilustrasi hewan desa, tidak pernah foto.
@immutable
class AvatarHewan {
  const AvatarHewan({
    required this.id,
    required this.nama,
    required this.berkas,
    required this.latar,
    this.draf = true,
  });

  final String id;
  final String nama;

  /// Nama berkas SVG di `assets/avatar/`.
  final String berkas;
  final Color latar;

  /// Semua avatar masih `draf` sampai disetujui tim.
  final bool draf;

  String get jalurAset => 'assets/avatar/$berkas';
}

/// 12 avatar hewan desa. Urutan ini dipakai saat memberi avatar ke profil baru.
const daftarAvatar = <AvatarHewan>[
  AvatarHewan(id: 'ayam', nama: 'Ayam', berkas: 'ayam.svg', latar: WarnaJeniuzKids.babWajibUlangLembut),
  AvatarHewan(id: 'kambing', nama: 'Kambing', berkas: 'kambing.svg', latar: WarnaJeniuzKids.babTuntasLembut),
  AvatarHewan(id: 'kerbau', nama: 'Kerbau', berkas: 'kerbau.svg', latar: WarnaJeniuzKids.babSiapLembut),
  AvatarHewan(id: 'bebek', nama: 'Bebek', berkas: 'bebek.svg', latar: WarnaJeniuzKids.babSiapLembut),
  AvatarHewan(id: 'kucing', nama: 'Kucing', berkas: 'kucing.svg', latar: WarnaJeniuzKids.aksiLembut),
  AvatarHewan(id: 'ikan', nama: 'Ikan', berkas: 'ikan.svg', latar: WarnaJeniuzKids.babSiapLembut),
  AvatarHewan(id: 'sapi', nama: 'Sapi', berkas: 'sapi.svg', latar: WarnaJeniuzKids.babTuntasLembut),
  AvatarHewan(id: 'kelinci', nama: 'Kelinci', berkas: 'kelinci.svg', latar: WarnaJeniuzKids.pendampinganLembut),
  AvatarHewan(id: 'burung', nama: 'Burung', berkas: 'burung.svg', latar: WarnaJeniuzKids.babWajibUlangLembut),
  AvatarHewan(id: 'kura-kura', nama: 'Kura-kura', berkas: 'kura-kura.svg', latar: WarnaJeniuzKids.babTuntasLembut),
  AvatarHewan(id: 'katak', nama: 'Katak', berkas: 'katak.svg', latar: WarnaJeniuzKids.babSiapLembut),
  AvatarHewan(id: 'siput', nama: 'Siput', berkas: 'siput.svg', latar: WarnaJeniuzKids.babWajibUlangLembut),
];

/// Mencari avatar berdasarkan id; `null` bila tidak ada.
AvatarHewan? avatarDenganId(String id) {
  for (final a in daftarAvatar) {
    if (a.id == id) return a;
  }
  return null;
}

/// Avatar tetap untuk [kunci] (id siswa), karena pilihan avatar tidak disimpan
/// di skema. Hasilnya sama di setiap HP dan setiap versi aplikasi.
AvatarHewan avatarUntuk(String kunci) {
  var jumlah = 0;
  for (final k in kunci.codeUnits) {
    jumlah += k;
  }
  return daftarAvatar[jumlah % daftarAvatar.length];
}

/// Lingkaran avatar hewan dengan inisial nama panggilan di pojok kanan bawah.
class AvatarProfil extends StatelessWidget {
  const AvatarProfil({
    super.key,
    required this.avatar,
    required this.inisial,
    this.ukuran = 96,
  });

  final AvatarHewan avatar;

  /// Satu huruf dari nama panggilan, mis. "B" untuk Budi.
  final String inisial;
  final double ukuran;

  @override
  Widget build(BuildContext context) {
    final lencana = ukuran * 0.36;
    return Semantics(
      label: 'Avatar ${avatar.nama}',
      child: SizedBox.square(
        dimension: ukuran,
        child: Stack(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(color: avatar.latar, shape: BoxShape.circle),
              child: Padding(
                padding: EdgeInsets.all(ukuran * 0.14),
                child: SvgPicture.asset(
                  avatar.jalurAset,
                  package: 'jeniuzkids_tampilan',
                  width: ukuran,
                  height: ukuran,
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: lencana,
                height: lencana,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: WarnaJeniuzKids.tinta,
                  shape: BoxShape.circle,
                ),
                // Inisial hanya penanda visual; label aksesibilitasnya "Avatar <hewan>".
                child: ExcludeSemantics(
                  child: Text(
                    inisial.characters.take(1).toString().toUpperCase(),
                    style: TeksAnak.label.copyWith(
                      color: WarnaJeniuzKids.kertas,
                      fontSize: lencana * 0.5,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
