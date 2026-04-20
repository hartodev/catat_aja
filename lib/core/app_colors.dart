import 'package:flutter/material.dart';

// ============================================================
//  LifeOS · app_colors.dart
//  Design System — Color Tokens
//  Generated for Flutter · Dark & Light Mode
// ============================================================

// ------------------------------------------------------------
//  BRAND PALETTE  (raw hex — gunakan via AppColors saja)
// ------------------------------------------------------------
class _Palette {
  // Primary Gold
  static const Color gold50  = Color(0xFFFAEEDA);
  static const Color gold100 = Color(0xFFF5D9A0);
  static const Color gold300 = Color(0xFFD4B47A);
  static const Color gold400 = Color(0xFFC9A96E); // ← main brand
  static const Color gold600 = Color(0xFFA07C3E);
  static const Color gold900 = Color(0xFF3A2C10);

  // Accent Purple
  static const Color purple50  = Color(0xFFEEEDFE);
  static const Color purple200 = Color(0xFFAFA9EC);
  static const Color purple400 = Color(0xFF8B6FE8); // ← main accent
  static const Color purple600 = Color(0xFF534AB7);
  static const Color purple900 = Color(0xFF26215C);

  // Success Teal
  static const Color teal50  = Color(0xFFE1F5EE);
  static const Color teal200 = Color(0xFF5DCAA5);
  static const Color teal400 = Color(0xFF5ECFB1); // ← main success
  static const Color teal600 = Color(0xFF1D9E75);
  static const Color teal900 = Color(0xFF04342C);

  // Danger Red / Expense
  static const Color red50  = Color(0xFFFCEBEB);
  static const Color red200 = Color(0xFFF09595);
  static const Color red400 = Color(0xFFE8706F); // ← main danger
  static const Color red600 = Color(0xFFA32D2D);
  static const Color red900 = Color(0xFF501313);

  // Info Blue
  static const Color blue50  = Color(0xFFE6F1FB);
  static const Color blue200 = Color(0xFF85B7EB);
  static const Color blue400 = Color(0xFF5B9BD5); // ← main info
  static const Color blue600 = Color(0xFF185FA5);
  static const Color blue900 = Color(0xFF042C53);

  // Neutral Gray
  static const Color gray50  = Color(0xFFF1EFE8);
  static const Color gray100 = Color(0xFFD3D1C7);
  static const Color gray300 = Color(0xFFB4B2A9);
  static const Color gray500 = Color(0xFF888780);
  static const Color gray700 = Color(0xFF5F5E5A);
  static const Color gray900 = Color(0xFF2C2C2A);

  // Dark Mode Backgrounds
  static const Color darkBg        = Color(0xFF0F0F13); // scaffold
  static const Color darkCard      = Color(0xFF17171D); // cards
  static const Color darkSurface   = Color(0xFF1E1E26); // inputs, chips
  static const Color darkElevated  = Color(0xFF26262F); // elevated cards
  static const Color darkBorder    = Color(0xFF2E2E3A); // dividers, borders
  static const Color darkBorder2   = Color(0xFF3A3A48); // hover borders

  // Light Mode Backgrounds
  static const Color lightBg       = Color(0xFFF4F3EF); // scaffold
  static const Color lightCard     = Color(0xFFFFFFFF); // cards
  static const Color lightSurface  = Color(0xFFF0EFE9); // inputs, chips
  static const Color lightElevated = Color(0xFFE8E7E0); // subtle bg
  static const Color lightBorder   = Color(0xFFE0DFD8); // dividers
  static const Color lightBorder2  = Color(0xFFCCCBC2); // hover borders

  // Dark Mode Text
  static const Color darkTextPrimary   = Color(0xFFF0EFF4);
  static const Color darkTextSecondary = Color(0xFF9998A8);
  static const Color darkTextTertiary  = Color(0xFF5A5968);

  // Light Mode Text
  static const Color lightTextPrimary   = Color(0xFF1A1A1E);
  static const Color lightTextSecondary = Color(0xFF5A5968);
  static const Color lightTextTertiary  = Color(0xFF9998A8);
}

// ------------------------------------------------------------
//  APP COLORS  — gunakan class ini di seluruh project
// ------------------------------------------------------------
class AppColors {

  // ── Brand ────────────────────────────────────────────────
  /// Warna emas utama — tombol primary, aksen navbar, FAB
  static const Color goldPrimary = _Palette.gold400;

  /// Ungu aksen — habit tracker, badge aktif, progress
  static const Color accentPurple = _Palette.purple400;

  /// Hijau teal — pemasukan, sukses, centang
  static const Color successTeal = _Palette.teal400;

  /// Merah bahaya — pengeluaran, hapus, error
  static const Color dangerRed = _Palette.red400;

  /// Biru info — notifikasi, link, badge info
  static const Color infoBlue = _Palette.blue400;

  // ── Backgrounds ──────────────────────────────────────────
  static const Color bgDark        = _Palette.darkBg;
  static const Color bgLight       = _Palette.lightBg;

  static const Color cardDark      = _Palette.darkCard;
  static const Color cardLight     = _Palette.lightCard;

  static const Color surfaceDark   = _Palette.darkSurface;
  static const Color surfaceLight  = _Palette.lightSurface;

  static const Color elevatedDark  = _Palette.darkElevated;
  static const Color elevatedLight = _Palette.lightElevated;

  // ── Borders / Dividers ───────────────────────────────────
  static const Color borderDark    = _Palette.darkBorder;
  static const Color borderLight   = _Palette.lightBorder;

  static const Color borderDark2   = _Palette.darkBorder2;
  static const Color borderLight2  = _Palette.lightBorder2;

  // ── Text ─────────────────────────────────────────────────
  static const Color textPrimaryDark     = _Palette.darkTextPrimary;
  static const Color textSecondaryDark   = _Palette.darkTextSecondary;
  static const Color textTertiaryDark    = _Palette.darkTextTertiary;

  static const Color textPrimaryLight    = _Palette.lightTextPrimary;
  static const Color textSecondaryLight  = _Palette.lightTextSecondary;
  static const Color textTertiaryLight   = _Palette.lightTextTertiary;

  // ── Semantic Overlays (untuk icon bg, badge bg) ──────────
  static const Color goldOverlay    = Color(0x1AC9A96E); // gold   10%
  static const Color purpleOverlay  = Color(0x1A8B6FE8); // purple 10%
  static const Color tealOverlay    = Color(0x1A5ECFB1); // teal   10%
  static const Color redOverlay     = Color(0x1AE8706F); // red    10%
  static const Color blueOverlay    = Color(0x1A5B9BD5); // blue   10%

  // ── Category Note Colors ─────────────────────────────────
  static const Color noteIde      = _Palette.gold400;    // 💡 Ide
  static const Color notePribadi  = _Palette.purple400;  // 👤 Pribadi
  static const Color noteBelajar  = _Palette.teal400;    // 📚 Belajar
  static const Color noteKerja    = _Palette.red400;     // 💼 Kerja

  // ── Helper: resolve by brightness ────────────────────────

  /// Scaffold background
  static Color bg(Brightness b) =>
      b == Brightness.dark ? bgDark : bgLight;

  /// Card background
  static Color card(Brightness b) =>
      b == Brightness.dark ? cardDark : cardLight;

  /// Input / chip surface
  static Color surface(Brightness b) =>
      b == Brightness.dark ? surfaceDark : surfaceLight;

  /// Subtle elevated bg
  static Color elevated(Brightness b) =>
      b == Brightness.dark ? elevatedDark : elevatedLight;

  /// Default border
  static Color border(Brightness b) =>
      b == Brightness.dark ? borderDark : borderLight;

  /// Hover / focus border
  static Color border2(Brightness b) =>
      b == Brightness.dark ? borderDark2 : borderLight2;

  /// Primary text
  static Color textPrimary(Brightness b) =>
      b == Brightness.dark ? textPrimaryDark : textPrimaryLight;

  /// Secondary text (labels, captions)
  static Color textSecondary(Brightness b) =>
      b == Brightness.dark ? textSecondaryDark : textSecondaryLight;

  /// Tertiary text (timestamps, hints)
  static Color textTertiary(Brightness b) =>
      b == Brightness.dark ? textTertiaryDark : textTertiaryLight;
}

// ------------------------------------------------------------
//  USAGE EXAMPLES
// ------------------------------------------------------------
//
//  // Di widget — pakai Theme.of(context).brightness
//  final b = Theme.of(context).brightness;
//
//  Container(color: AppColors.card(b))
//  Text('Saldo', style: TextStyle(color: AppColors.textSecondary(b)))
//  Text('Rp 2.400.000', style: TextStyle(color: AppColors.goldPrimary))
//
//  // Warna konstan (tidak berubah per mode)
//  Icon(Icons.add, color: AppColors.goldPrimary)
//  Badge(color: AppColors.accentPurple)
//
//  // Overlay untuk icon background
//  Container(
//    color: AppColors.tealOverlay,
//    child: Icon(Icons.check, color: AppColors.successTeal),
//  )
//
// ------------------------------------------------------------