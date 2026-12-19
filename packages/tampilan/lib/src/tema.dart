import 'package:flutter/material.dart';

import 'teks.dart';
import 'ukuran.dart';
import 'warna.dart';

/// Dua register dalam satu design system (ADR-0007).
enum Register {
  /// Layar anak (Latihan Anak, Perangkat Kelas): target 64 dp, teks ≥ 18 dp.
  anak,

  /// Layar pendamping, guru, dan kepala sekolah: target 48 dp, teks 16 dp.
  pendamping,
}

/// Nilai yang berbeda antar-register, dibaca widget lewat
/// `Theme.of(context).extension<RegisterTampilan>()!`.
@immutable
class RegisterTampilan extends ThemeExtension<RegisterTampilan> {
  const RegisterTampilan({
    required this.register,
    required this.targetMinimum,
    required this.teksDasar,
    required this.teksTombol,
  });

  final Register register;
  final double targetMinimum;
  final TextStyle teksDasar;
  final TextStyle teksTombol;

  static RegisterTampilan untuk(Register register) => switch (register) {
        Register.anak => RegisterTampilan(
            register: register,
            targetMinimum: TargetSentuh.anak,
            teksDasar: TeksAnak.dasar,
            teksTombol: TeksAnak.tombol,
          ),
        Register.pendamping => RegisterTampilan(
            register: register,
            targetMinimum: TargetSentuh.pendamping,
            teksDasar: TeksPendamping.dasar,
            teksTombol: TeksPendamping.subjudul,
          ),
      };

  @override
  RegisterTampilan copyWith({
    Register? register,
    double? targetMinimum,
    TextStyle? teksDasar,
    TextStyle? teksTombol,
  }) =>
      RegisterTampilan(
        register: register ?? this.register,
        targetMinimum: targetMinimum ?? this.targetMinimum,
        teksDasar: teksDasar ?? this.teksDasar,
        teksTombol: teksTombol ?? this.teksTombol,
      );

  /// Register tidak dianimasikan: pergantian langsung, tanpa kedip.
  @override
  RegisterTampilan lerp(RegisterTampilan? other, double t) =>
      t < 0.5 ? this : (other ?? this);
}

/// Tema Terang JeniuzKids untuk satu register.
///
/// Pasang `temaJeniuzKids(Register.pendamping)` di `MaterialApp.theme`, lalu
/// bungkus Layar 1 dan Layar 6 dengan `Theme(data: temaJeniuzKids(Register.anak))`.
ThemeData temaJeniuzKids(Register register) {
  final reg = RegisterTampilan.untuk(register);
  final target = Size(reg.targetMinimum, reg.targetMinimum);
  final teks = register == Register.anak
      ? TextTheme(
          headlineMedium: TeksAnak.judul,
          bodyLarge: TeksAnak.bacaan,
          bodyMedium: TeksAnak.dasar,
          labelLarge: TeksAnak.tombol,
          labelMedium: TeksAnak.label,
        )
      : TextTheme(
          displaySmall: TeksPendamping.angka,
          headlineMedium: TeksPendamping.judul,
          titleLarge: TeksPendamping.subjudul,
          bodyMedium: TeksPendamping.isi,
          bodySmall: TeksPendamping.keterangan,
          labelLarge: TeksPendamping.subjudul,
        );

  const bentukTombol = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Nunito',
    package: 'jeniuzkids_tampilan',
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: WarnaJeniuzKids.aksi,
      onPrimary: WarnaJeniuzKids.padaAksi,
      primaryContainer: WarnaJeniuzKids.aksiLembut,
      onPrimaryContainer: WarnaJeniuzKids.aksiTekan,
      secondary: WarnaJeniuzKids.babSiap,
      onSecondary: WarnaJeniuzKids.permukaan,
      secondaryContainer: WarnaJeniuzKids.babSiapLembut,
      onSecondaryContainer: WarnaJeniuzKids.babSiap,
      error: WarnaJeniuzKids.galat,
      onError: WarnaJeniuzKids.padaGalat,
      errorContainer: WarnaJeniuzKids.galatLembut,
      onErrorContainer: WarnaJeniuzKids.galat,
      surface: WarnaJeniuzKids.permukaan,
      onSurface: WarnaJeniuzKids.tinta,
      onSurfaceVariant: WarnaJeniuzKids.tintaLembut,
      surfaceContainerHighest: WarnaJeniuzKids.permukaanRedup,
      outline: WarnaJeniuzKids.garisKuat,
      outlineVariant: WarnaJeniuzKids.garis,
      shadow: WarnaJeniuzKids.tinta,
    ),
    scaffoldBackgroundColor: WarnaJeniuzKids.kertas,
    textTheme: teks,
    // Riak sentuh lembut, bukan kilau berkedip.
    splashFactory: InkRipple.splashFactory,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: target,
        backgroundColor: WarnaJeniuzKids.aksi,
        foregroundColor: WarnaJeniuzKids.padaAksi,
        textStyle: reg.teksTombol,
        shape: bentukTombol,
        animationDuration: Gerak.durasi,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: target,
        foregroundColor: WarnaJeniuzKids.tinta,
        side: const BorderSide(color: WarnaJeniuzKids.garisKuat),
        textStyle: reg.teksTombol,
        shape: bentukTombol,
        animationDuration: Gerak.durasi,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: target,
        foregroundColor: WarnaJeniuzKids.aksi,
        textStyle: reg.teksTombol,
        shape: bentukTombol,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        minimumSize: target,
        foregroundColor: WarnaJeniuzKids.tinta,
      ),
    ),
    cardTheme: const CardThemeData(
      color: WarnaJeniuzKids.permukaan,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(RadiusJeniuzKids.besar),
        side: BorderSide(color: WarnaJeniuzKids.garis),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: WarnaJeniuzKids.garis,
      thickness: TebalGaris.tipis,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: WarnaJeniuzKids.permukaan,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        borderSide: BorderSide(color: WarnaJeniuzKids.garisKuat),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        borderSide: BorderSide(color: WarnaJeniuzKids.garisKuat),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        borderSide: BorderSide(color: WarnaJeniuzKids.tinta, width: CincinFokus.tebal),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(RadiusJeniuzKids.sedang),
        borderSide: BorderSide(color: WarnaJeniuzKids.galat, width: 2),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: WarnaJeniuzKids.permukaan,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: RadiusJeniuzKids.besar),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: WarnaJeniuzKids.tinta,
      contentTextStyle: TextStyle(color: WarnaJeniuzKids.kertas),
      behavior: SnackBarBehavior.floating,
    ),
    // Perpindahan layar memudar, tanpa geser cepat atau kilat.
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
      },
    ),
    extensions: [reg],
  );
}
