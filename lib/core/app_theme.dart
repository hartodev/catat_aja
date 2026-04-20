import 'package:flutter/material.dart';
import 'app_colors.dart';

// ============================================================
//  LifeOS · app_typography.dart
//  Design System — Typography Tokens
// ============================================================
//
//  Font stack:
//  • Display / heading  → 'Georgia' (serif, built-in iOS/Android)
//  • Body / UI          → System default (SF Pro on iOS, Roboto Android)
//
//  Jika ingin custom font (misal DM Sans), tambahkan di pubspec.yaml:
//  fonts:
//    - family: DMSans
//      fonts:
//        - asset: assets/fonts/DMSans-Regular.ttf
//        - asset: assets/fonts/DMSans-Medium.ttf  weight: 500
//        - asset: assets/fonts/DMSans-SemiBold.ttf weight: 600
//  Lalu ganti fontFamily di _body* menjadi 'DMSans'
//
// ============================================================

class AppTypography {

  // ── Font Families ─────────────────────────────────────────
  static const String _serif  = 'Georgia';
  static const String _sans   = ''; // '' = system default

  // ── Base Text Styles (mode-agnostic — warna di-inject per mode) ──

  /// Judul halaman utama — Georgia 28 Bold
  /// Contoh: "Dashboard", "Keuangan"
  static const TextStyle displayLarge = TextStyle(
    fontFamily: _serif,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.2,
  );

  /// Judul section / card besar — Georgia 22 SemiBold
  /// Contoh: "Ringkasan Bulan Ini", "Kebiasaan Aktif"
  static const TextStyle displayMedium = TextStyle(
    fontFamily: _serif,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.3,
  );

  /// Navbar / AppBar title — 17 SemiBold
  static const TextStyle titleLarge = TextStyle(
    fontFamily: _serif,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.3,
  );

  /// Card title, list item title — 15 SemiBold
  static const TextStyle titleMedium = TextStyle(
    fontFamily: _sans,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  /// Sub-title kecil, nama transaksi — 13 SemiBold
  static const TextStyle titleSmall = TextStyle(
    fontFamily: _sans,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  /// Body utama — 14 Regular
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _sans,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  /// Body isi catatan / deskripsi — 13 Regular
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _sans,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  /// Caption / hint — 11 Regular
  static const TextStyle bodySmall = TextStyle(
    fontFamily: _sans,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Label uppercase — 10 SemiBold + letter spacing
  /// Contoh: "KEBIASAAN AKTIF", "SALDO"
  static const TextStyle labelUppercase = TextStyle(
    fontFamily: _sans,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.7,
    height: 1.4,
  );

  /// Label pill / badge — 11 SemiBold
  static const TextStyle labelBadge = TextStyle(
    fontFamily: _sans,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  /// Angka metrik besar — Georgia 32 Bold
  /// Contoh: saldo "Rp 2.400.000", streak "7"
  static const TextStyle metricLarge = TextStyle(
    fontFamily: _serif,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.1,
  );

  /// Angka metrik medium — Georgia 24 Bold
  static const TextStyle metricMedium = TextStyle(
    fontFamily: _serif,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 1.2,
  );

  /// Angka metrik kecil — Georgia 18 SemiBold
  static const TextStyle metricSmall = TextStyle(
    fontFamily: _serif,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  /// Tombol primary/outlined — 14 SemiBold
  static const TextStyle button = TextStyle(
    fontFamily: _sans,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.3,
  );

  /// Tombol kecil / aksi inline — 13 Medium
  static const TextStyle buttonSmall = TextStyle(
    fontFamily: _sans,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.3,
  );

  // ── Helpers: inject warna per mode ───────────────────────
  //
  //  Contoh penggunaan:
  //    Text('Saldo', style: AppTypography.labelUppercase.secondary(b))
  //    Text('Rp 2.400.000', style: AppTypography.metricLarge.gold)
  //    Text('Dashboard', style: AppTypography.displayLarge.primary(b))
}

// ── Extension: warna shorthand ────────────────────────────────
extension AppTextStyleX on TextStyle {

  // Warna berdasarkan brightness
  TextStyle primary(Brightness b) =>
      copyWith(color: AppColors.textPrimary(b));

  TextStyle secondary(Brightness b) =>
      copyWith(color: AppColors.textSecondary(b));

  TextStyle tertiary(Brightness b) =>
      copyWith(color: AppColors.textTertiary(b));

  // Warna brand — tidak berubah per mode
  TextStyle get gold    => copyWith(color: AppColors.goldPrimary);
  TextStyle get purple  => copyWith(color: AppColors.accentPurple);
  TextStyle get teal    => copyWith(color: AppColors.successTeal);
  TextStyle get red     => copyWith(color: AppColors.dangerRed);
  TextStyle get blue    => copyWith(color: AppColors.infoBlue);

  // Warna note kategori
  TextStyle get noteIde     => copyWith(color: AppColors.noteIde);
  TextStyle get notePribadi => copyWith(color: AppColors.notePribadi);
  TextStyle get noteBelajar => copyWith(color: AppColors.noteBelajar);
  TextStyle get noteKerja   => copyWith(color: AppColors.noteKerja);
}

// ── TextTheme builder (dipakai di app_theme.dart) ─────────────
TextTheme buildTextTheme(Brightness b) {
  return TextTheme(
    displayLarge:  AppTypography.displayLarge.primary(b),
    displayMedium: AppTypography.displayMedium.primary(b),
    titleLarge:    AppTypography.titleLarge.primary(b),
    titleMedium:   AppTypography.titleMedium.primary(b),
    titleSmall:    AppTypography.titleSmall.primary(b),
    bodyLarge:     AppTypography.bodyLarge.primary(b),
    bodyMedium:    AppTypography.bodyMedium.secondary(b),
    bodySmall:     AppTypography.bodySmall.tertiary(b),
    labelLarge:    AppTypography.button.primary(b),
    labelMedium:   AppTypography.buttonSmall.secondary(b),
    labelSmall:    AppTypography.labelUppercase.tertiary(b),
  );
}

// ============================================================
//  QUICK REFERENCE
// ============================================================
//
//  Style                Size   Weight  Font       Contoh pakai
//  ─────────────────────────────────────────────────────────────
//  displayLarge         28     700     Georgia    Page title
//  displayMedium        22     600     Georgia    Section title
//  titleLarge           17     600     Georgia    AppBar title
//  titleMedium          15     600     Sans       Card title
//  titleSmall           13     600     Sans       List item title
//  bodyLarge            14     400     Sans       Body text
//  bodyMedium           13     400     Sans       Note content
//  bodySmall            11     400     Sans       Caption/date
//  labelUppercase       10     600     Sans       "SALDO", "HABIT"
//  labelBadge           11     600     Sans       Chip/badge text
//  metricLarge          32     700     Georgia    Rp 2.400.000
//  metricMedium         24     700     Georgia    Streak "7"
//  metricSmall          18     600     Georgia    Card number
//  button               14     600     Sans       ElevatedButton
//  buttonSmall          13     500     Sans       TextButton
// ============================================================