/// Alur Perangkat Kelas (Layar 6, PRD §5.6): token → sapaan → soal → terkirim.
/// Sesi dan jawaban hanya ada di memori; skor tidak pernah sampai ke HP.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'jam.dart';
import 'klien.dart';
import 'pemutar_audio.dart';

const panjangToken = 4;
const _pembatas = PembatasPercobaan.tokenPerangkatKelas;

/// Pesan untuk anak. [offline] membedakan sambungan terputus (keadaan biasa)
/// dari galat.
class PesanPerangkat {
  const PesanPerangkat(this.teks, {this.offline = false});
  final String teks;
  final bool offline;
}

sealed class KeadaanPerangkat {
  const KeadaanPerangkat();
}

final class MenungguToken extends KeadaanPerangkat {
  const MenungguToken({
    this.isi = '',
    this.memeriksa = false,
    this.sisaDetik = 0,
    this.pesan,
  });

  /// Angka token yang sudah diketik.
  final String isi;
  final bool memeriksa;

  /// Lebih dari 0 selama terkunci setelah 5 kali salah token.
  final int sisaDetik;
  final PesanPerangkat? pesan;
}

final class SiapMulai extends KeadaanPerangkat {
  const SiapMulai(this.sesi);
  final SesiAsesmenMasuk sesi;
}

final class Mengerjakan extends KeadaanPerangkat {
  const Mengerjakan(
    this.sesi, {
    this.indeks = 0,
    this.jawaban = const {},
    this.memuatAudio = false,
    this.mengirim = false,
    this.ditolak = false,
    this.pesan,
  });

  final SesiAsesmenMasuk sesi;
  final int indeks;

  /// Pilihan `A`, `B`, atau `C` per id soal.
  final Map<UuidValue, String> jawaban;
  final bool memuatAudio;
  final bool mengirim;

  /// Server menolak jawabannya, jadi mengirim lagi belum tentu berhasil.
  final bool ditolak;
  final PesanPerangkat? pesan;

  SoalAsesmenUlang get soal => sesi.soal[indeks];
  String? get pilihan => jawaban[soal.id];
  bool get soalTerakhir => indeks == sesi.soal.length - 1;

  /// [pesan] dan [ditolak] kembali kosong bila tidak diisi.
  Mengerjakan salin({
    int? indeks,
    Map<UuidValue, String>? jawaban,
    bool? memuatAudio,
    bool? mengirim,
    bool ditolak = false,
    PesanPerangkat? pesan,
  }) =>
      Mengerjakan(
        sesi,
        indeks: indeks ?? this.indeks,
        jawaban: jawaban ?? this.jawaban,
        memuatAudio: memuatAudio ?? this.memuatAudio,
        mengirim: mengirim ?? this.mengirim,
        ditolak: ditolak,
        pesan: pesan,
      );
}

final class JawabanTerkirim extends KeadaanPerangkat {
  const JawabanTerkirim();
}

class SesiPerangkatKelas extends Notifier<KeadaanPerangkat> {
  Timer? _hitungMundur;

  /// Audio yang sudah diambil selama sesi ini, per id soal.
  final _audio = <UuidValue, Uint8List>{};

  @override
  KeadaanPerangkat build() {
    final pemutar = ref.watch(pemutarAudioProvider);
    ref.onDispose(() {
      _hitungMundur?.cancel();
      unawaited(pemutar.berhenti());
    });
    return _numpad();
  }

  /// Isian numpad berubah. Token langsung diperiksa saat lengkap.
  Future<void> ketik(String isi) async {
    final kini = state;
    if (kini is! MenungguToken || kini.memeriksa || kini.sisaDetik > 0) return;
    if (isi.length < panjangToken) {
      state = MenungguToken(isi: isi);
      return;
    }
    state = MenungguToken(isi: isi, memeriksa: true);
    final penyimpanan = ref.read(penyimpananProvider);
    final jam = ref.read(jamProvider);
    PesanPerangkat pesan;
    try {
      final sesi = await ref.read(klienProvider).asesmen.masukSesi(isi);
      await penyimpanan.simpanGagalToken(const []);
      if (ref.mounted) state = SiapMulai(sesi);
      return;
    } on GalatJeniuzKids catch (g) {
      pesan = PesanPerangkat(g.pesan);
      switch (_kode(g)) {
        case KodeGalat.prerequisiteNotMet || KodeGalat.tidakBerhak:
          pesan = const PesanPerangkat(
            'Token belum benar atau sudah dipakai. Coba lagi, atau minta '
            'token baru ke Bu Guru.',
          );
          await penyimpanan.simpanGagalToken(
            _pembatas.catatGagal(penyimpanan.gagalToken, jam()),
          );
        case KodeGalat.terlaluBanyakPercobaan:
          // Server sudah mengunci walau HP ini tidak mencatatnya.
          await penyimpanan.simpanGagalToken(
            List.filled(_pembatas.batasGagal, jam()),
          );
        default:
      }
    } on Exception catch (e) {
      pesan = _pesanSambungan(
        e,
        'Perangkat belum tersambung ke server. Periksa sambungan, lalu '
        'ketik token lagi.',
      );
    }
    if (ref.mounted) state = _numpad(pesan);
  }

  void mulai() {
    if (state case SiapMulai(:final sesi)) state = Mengerjakan(sesi);
  }

  void pilih(String opsi) {
    final kini = state;
    if (kini is! Mengerjakan || kini.mengirim) return;
    state = kini.salin(jawaban: {...kini.jawaban, kini.soal.id: opsi});
  }

  /// Memutar audio soal ini. Audio yang sudah diambil bisa didengar lagi
  /// walau sambungan terputus.
  Future<void> dengarkan() async {
    final awal = state;
    if (awal is! Mengerjakan || awal.memuatAudio || awal.mengirim) return;
    final idSoal = awal.soal.id;
    final pemutar = ref.read(pemutarAudioProvider);
    state = awal.salin(memuatAudio: true);
    PesanPerangkat? pesan;
    try {
      final isi = _audio[idSoal] ??= _keByte(
        await ref
            .read(klienProvider)
            .asesmen
            .audioSoal(awal.sesi.idSesi, idSoal),
      );
      // Anak bisa sudah pindah soal atau mengirim selama audio diambil.
      if (!_masihDiSoal(idSoal)) return;
      await pemutar.putar(AudioByte(isi));
    } on GagalMemutarAudio {
      pesan = const PesanPerangkat(
        'Suara belum bisa diputar. Coba lagi, atau panggil Bu Guru.',
      );
    } on GalatJeniuzKids {
      pesan = const PesanPerangkat('Suara belum ada. Panggil Bu Guru.');
    } on Exception catch (e) {
      pesan = _pesanSambungan(
        e,
        'Suara belum bisa diambil karena perangkat belum tersambung. '
        'Jawabanmu tetap aman.',
      );
    }
    if (!_masihDiSoal(idSoal)) return;
    state = (state as Mengerjakan).salin(memuatAudio: false, pesan: pesan);
  }

  /// Ke soal berikutnya, atau mengirim jawaban bila ini soal terakhir. Soal
  /// yang belum dijawab tidak bisa dilewati.
  Future<void> lanjut() async {
    final kini = state;
    if (kini is! Mengerjakan || kini.mengirim || kini.pilihan == null) return;
    unawaited(ref.read(pemutarAudioProvider).berhenti());
    if (!kini.soalTerakhir) {
      state = kini.salin(indeks: kini.indeks + 1, memuatAudio: false);
      return;
    }
    final mengirim = kini.salin(mengirim: true, memuatAudio: false);
    state = mengirim;
    try {
      await ref.read(klienProvider).asesmen.kirimJawaban(kini.sesi.idSesi, [
        for (final s in kini.sesi.soal)
          JawabanSesi(idSoal: s.id, jawaban: kini.jawaban[s.id]!),
      ]);
      if (ref.mounted) state = const JawabanTerkirim();
    } on GalatJeniuzKids {
      if (!ref.mounted) return;
      state = mengirim.salin(
        mengirim: false,
        ditolak: true,
        pesan: const PesanPerangkat(
          'Jawaban belum bisa diterima. Panggil Bu Guru.',
        ),
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = mengirim.salin(
        mengirim: false,
        pesan: _pesanSambungan(
          e,
          'Perangkat belum tersambung ke server. Jawabanmu tetap aman. '
          'Periksa sambungan, lalu tekan Kirim jawaban lagi.',
        ),
      );
    }
  }

  /// Kembali ke numpad untuk siswa berikutnya: sesudah jawaban terkirim, atau
  /// bila server menolak jawabannya.
  void kembaliKeNumpad() {
    final boleh = switch (state) {
      JawabanTerkirim() => true,
      Mengerjakan(:final ditolak) => ditolak,
      _ => false,
    };
    if (!boleh) return;
    _audio.clear();
    state = _numpad();
  }

  bool _masihDiSoal(UuidValue idSoal) {
    if (!ref.mounted) return false;
    final kini = state;
    return kini is Mengerjakan && !kini.mengirim && kini.soal.id == idSoal;
  }

  /// Numpad kosong; hitung mundurnya berjalan bila token sedang terkunci.
  MenungguToken _numpad([PesanPerangkat? pesan]) {
    final sisa = _sisaDetik();
    if (sisa == 0) return MenungguToken(pesan: pesan);
    _hitungMundur?.cancel();
    _hitungMundur = Timer.periodic(const Duration(seconds: 1), (t) {
      final sisa = _sisaDetik();
      if (sisa == 0) t.cancel();
      state = MenungguToken(sisaDetik: sisa);
    });
    return MenungguToken(sisaDetik: sisa);
  }

  int _sisaDetik() {
    final sisa = _pembatas.sisaJeda(
      ref.read(penyimpananProvider).gagalToken,
      ref.read(jamProvider)(),
    );
    return (sisa.inMilliseconds / Duration.millisecondsPerSecond).ceil();
  }
}

/// `null` untuk kode yang belum dikenal aplikasi ini.
KodeGalat? _kode(GalatJeniuzKids g) =>
    KodeGalat.values.where((k) => k.kode == g.kode).firstOrNull;

PesanPerangkat _pesanSambungan(Exception e, String teksOffline) =>
    e is ServerpodClientUnauthorized
        ? const PesanPerangkat(
            'Perangkat Kelas perlu masuk lagi. Panggil Bu Guru.',
          )
        : PesanPerangkat(teksOffline, offline: true);

Uint8List _keByte(ByteData data) =>
    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

/// Dibuang saat Layar 6 ditutup (logout), bersama sesi dan jawabannya.
final sesiPerangkatKelasProvider =
    NotifierProvider.autoDispose<SesiPerangkatKelas, KeadaanPerangkat>(
  SesiPerangkatKelas.new,
);
