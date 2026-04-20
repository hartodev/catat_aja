import 'package:catat_aja/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

// ============================================================
//  LifeOS · app_theme.dart
//  Design System — ThemeData Dark & Light
//
//  Cara pakai di main.dart:
//    MaterialApp(
//      theme:      AppTheme.light,
//      darkTheme:  AppTheme.dark,
//      themeMode:  ThemeMode.dark,
//    )
// ============================================================

abstract class AppTheme {

  // ── Radius constants ──────────────────────────────────────
  static const double radiusXS  = 4;
  static const double radiusSM  = 8;
  static const double radiusMD  = 12;
  static const double radiusLG  = 16;
  static const double radiusXL  = 24;
  static const double radiusFull = 999; // pill shape

  // ── Spacing constants ─────────────────────────────────────
  static const double spaceXS  = 4;
  static const double spaceSM  = 8;
  static const double spaceMD  = 12;
  static const double spaceLG  = 16;
  static const double spaceXL  = 24;
  static const double spaceXXL = 32;

  // ── Border width ──────────────────────────────────────────
  static const double borderThin   = 0.5;
  static const double borderNormal = 1.0;
  static const double borderThick  = 1.5;

  // ── Elevation (semua 0 — flat design) ────────────────────
  static const double elevation = 0;

  // ── DARK THEME ────────────────────────────────────────────
  static ThemeData get dark => _build(Brightness.dark);

  // ── LIGHT THEME ───────────────────────────────────────────
  static ThemeData get light => _build(Brightness.light);

  // ── Builder ───────────────────────────────────────────────
  static ThemeData _build(Brightness b) {
    final isDark = b == Brightness.dark;

    return ThemeData(
      brightness: b,
      useMaterial3: true,

      // ── Scaffold ──────────────────────────────────────────
      scaffoldBackgroundColor: AppColors.bg(b),
      primaryColor: AppColors.goldPrimary,

      // ── ColorScheme ───────────────────────────────────────
      colorScheme: ColorScheme(
        brightness: b,
        primary:          AppColors.goldPrimary,
        onPrimary:        const Color(0xFF1A1508),
        primaryContainer: AppColors.goldOverlay,
        onPrimaryContainer: AppColors.goldPrimary,

        secondary:          AppColors.accentPurple,
        onSecondary:        Colors.white,
        secondaryContainer: AppColors.purpleOverlay,
        onSecondaryContainer: AppColors.accentPurple,

        tertiary:          AppColors.successTeal,
        onTertiary:        Colors.white,
        tertiaryContainer: AppColors.tealOverlay,
        onTertiaryContainer: AppColors.successTeal,

        error:          AppColors.dangerRed,
        onError:        Colors.white,
        errorContainer: AppColors.redOverlay,
        onErrorContainer: AppColors.dangerRed,

        surface:   AppColors.card(b),
        onSurface: AppColors.textPrimary(b),

        surfaceContainerHighest: AppColors.surface(b),
        onSurfaceVariant: AppColors.textSecondary(b),

        outline:        AppColors.border(b),
        outlineVariant: AppColors.border2(b),

        shadow:          Colors.black,
        scrim:           Colors.black54,
        inverseSurface:  isDark ? AppColors.bgLight : AppColors.bgDark,
        onInverseSurface: isDark ? AppColors.textPrimaryLight : AppColors.textPrimaryDark,
        inversePrimary:  AppColors.goldPrimary,
      ),

      // ── Text Theme ────────────────────────────────────────
      textTheme: buildTextTheme(b),

      // ── AppBar (iOS-style) ────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor:         AppColors.bg(b),
        surfaceTintColor:        Colors.transparent,
        elevation:               elevation,
        scrolledUnderElevation:  elevation,
        centerTitle:             true,
        iconTheme: const IconThemeData(
          color: AppColors.goldPrimary,
          size: 22,
        ),
        actionsIconTheme: const IconThemeData(
          color: AppColors.goldPrimary,
          size: 22,
        ),
        titleTextStyle: AppTypography.titleLarge.primary(b),
        toolbarHeight: 52,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor:              Colors.transparent,
          statusBarIconBrightness:     isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness:         isDark ? Brightness.dark  : Brightness.light,
          systemNavigationBarColor:    AppColors.card(b),
          systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        ),
      ),

      // ── Bottom Navigation Bar ─────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:        AppColors.card(b),
        selectedItemColor:      AppColors.goldPrimary,
        unselectedItemColor:    AppColors.textTertiary(b),
        type:                   BottomNavigationBarType.fixed,
        elevation:              elevation,
        showSelectedLabels:     true,
        showUnselectedLabels:   true,
        selectedLabelStyle: AppTypography.labelUppercase.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTypography.labelUppercase.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w400,
        ),
      ),

      // ── NavigationBar (Material 3 bottom nav) ─────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:         AppColors.card(b),
        surfaceTintColor:        Colors.transparent,
        elevation:               elevation,
        indicatorColor:          AppColors.goldOverlay,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.goldPrimary, size: 22);
          }
          return IconThemeData(color: AppColors.textTertiary(b), size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTypography.labelUppercase.gold;
          }
          return AppTypography.labelUppercase.tertiary(b);
        }),
      ),

      // ── Card ──────────────────────────────────────────────
      cardTheme: CardThemeData(
        color:          AppColors.card(b),
        surfaceTintColor: Colors.transparent,
        elevation:      elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLG),
          side: BorderSide(color: AppColors.border(b), width: borderThin),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // ── Input / TextField ─────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled:      true,
        fillColor:   AppColors.surface(b),
        isDense:     true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spaceLG,
          vertical:   spaceMD,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: BorderSide(color: AppColors.border(b), width: borderThin),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: BorderSide(color: AppColors.border(b), width: borderThin),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(
            color: AppColors.accentPurple,
            width: borderThick,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(
            color: AppColors.dangerRed,
            width: borderNormal,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          borderSide: const BorderSide(
            color: AppColors.dangerRed,
            width: borderThick,
          ),
        ),
        hintStyle:  AppTypography.bodyMedium.tertiary(b),
        labelStyle: AppTypography.bodySmall.secondary(b),
        errorStyle: AppTypography.bodySmall.red,
        prefixIconColor: AppColors.textTertiary(b),
        suffixIconColor: AppColors.textTertiary(b),
      ),

      // ── ElevatedButton (Primary) ──────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppColors.goldPrimary.withOpacity(0.4);
            }
            if (states.contains(WidgetState.pressed)) {
              return const Color(0xFFB8966A);
            }
            return AppColors.goldPrimary;
          }),
          foregroundColor: WidgetStateProperty.all(const Color(0xFF1A1508)),
          overlayColor:    WidgetStateProperty.all(Colors.black12),
          elevation:       WidgetStateProperty.all(elevation),
          shadowColor:     WidgetStateProperty.all(Colors.transparent),
          surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: spaceXL, vertical: spaceLG),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusMD),
            ),
          ),
          textStyle: WidgetStateProperty.all(AppTypography.button),
          minimumSize: WidgetStateProperty.all(const Size(double.infinity, 50)),
        ),
      ),

      // ── OutlinedButton (Secondary) ────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppColors.goldPrimary.withOpacity(0.4);
            }
            return AppColors.goldPrimary;
          }),
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
          overlayColor:    WidgetStateProperty.all(AppColors.goldOverlay),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return BorderSide(
                color: AppColors.goldPrimary.withOpacity(0.3),
                width: borderNormal,
              );
            }
            return const BorderSide(
              color: AppColors.goldPrimary,
              width: borderNormal,
            );
          }),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: spaceXL, vertical: spaceLG),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusMD),
            ),
          ),
          textStyle: WidgetStateProperty.all(AppTypography.button),
          minimumSize: WidgetStateProperty.all(const Size(double.infinity, 50)),
        ),
      ),

      // ── TextButton ────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.all(AppColors.goldPrimary),
          overlayColor:    WidgetStateProperty.all(AppColors.goldOverlay),
          textStyle:       WidgetStateProperty.all(AppTypography.buttonSmall),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: spaceMD, vertical: spaceSM),
          ),
        ),
      ),

      // ── FAB ───────────────────────────────────────────────
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor:  AppColors.goldPrimary,
        foregroundColor:  const Color(0xFF1A1508),
        elevation:        elevation,
        highlightElevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLG),
        ),
        extendedTextStyle: AppTypography.button,
      ),

      // ── Chip ──────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor:    AppColors.surface(b),
        selectedColor:      AppColors.goldOverlay,
        disabledColor:      AppColors.surface(b),
        deleteIconColor:    AppColors.textTertiary(b),
        labelStyle:         AppTypography.labelBadge.secondary(b),
        secondaryLabelStyle: AppTypography.labelBadge.gold,
        side: BorderSide(color: AppColors.border(b), width: borderThin),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusFull),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: spaceMD,
          vertical:   spaceXS,
        ),
        elevation:      elevation,
        pressElevation: elevation,
      ),

      // ── Divider ───────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color:     AppColors.border(b),
        thickness: borderThin,
        space:     0,
      ),

      // ── ListTile ──────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        tileColor:        Colors.transparent,
        contentPadding:   const EdgeInsets.symmetric(
          horizontal: spaceLG,
          vertical:   spaceSM,
        ),
        titleTextStyle:    AppTypography.titleSmall.primary(b),
        subtitleTextStyle: AppTypography.bodySmall.tertiary(b),
        iconColor:         AppColors.textTertiary(b),
        minLeadingWidth:   20,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMD),
        ),
      ),

      // ── Switch ────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return AppColors.textTertiary(b);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.goldPrimary;
          return AppColors.surface(b);
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return AppColors.border2(b);
        }),
      ),

      // ── Checkbox ──────────────────────────────────────────
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.accentPurple;
          return Colors.transparent;
        }),
        checkColor:   WidgetStateProperty.all(Colors.white),
        side: BorderSide(color: AppColors.border2(b), width: borderNormal),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSM),
        ),
      ),

      // ── SnackBar ──────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.elevatedDark : AppColors.elevatedLight,
        contentTextStyle: AppTypography.bodyMedium.primary(b),
        actionTextColor:  AppColors.goldPrimary,
        elevation:        elevation,
        behavior:         SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMD),
        ),
      ),

      // ── BottomSheet ───────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor:    AppColors.card(b),
        surfaceTintColor:   Colors.transparent,
        elevation:          elevation,
        modalElevation:     elevation,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusXL),
          ),
        ),
        showDragHandle:     true,
        dragHandleColor:    AppColors.border2(b),
        dragHandleSize:     const Size(36, 4),
      ),

      // ── Dialog ────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor:  AppColors.card(b),
        surfaceTintColor: Colors.transparent,
        elevation:        elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXL),
        ),
        titleTextStyle:   AppTypography.titleLarge.primary(b),
        contentTextStyle: AppTypography.bodyMedium.secondary(b),
      ),

      // ── PopupMenu ─────────────────────────────────────────
      popupMenuTheme: PopupMenuThemeData(
        color:           AppColors.card(b),
        surfaceTintColor: Colors.transparent,
        elevation:       elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMD),
          side: BorderSide(color: AppColors.border(b), width: borderThin),
        ),
        textStyle:       AppTypography.bodyMedium.primary(b),
        labelTextStyle:  WidgetStateProperty.all(AppTypography.bodyMedium.primary(b)),
      ),

      // ── Tab Bar ───────────────────────────────────────────
      tabBarTheme: TabBarThemeData(
        labelColor:         AppColors.goldPrimary,
        unselectedLabelColor: AppColors.textTertiary(b),
        labelStyle:         AppTypography.titleSmall,
        unselectedLabelStyle: AppTypography.bodyMedium,
        indicator: UnderlineTabIndicator(
          borderSide: const BorderSide(
            color: AppColors.goldPrimary,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        indicatorSize:      TabBarIndicatorSize.label,
        dividerColor:       AppColors.border(b),
        dividerHeight:      borderThin,
      ),

      // ── Progress Indicator ────────────────────────────────
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color:            AppColors.goldPrimary,
        linearTrackColor: AppColors.goldOverlay,
        circularTrackColor: AppColors.goldOverlay,
        linearMinHeight:  4,
      ),

      // ── Tooltip ───────────────────────────────────────────
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color:        isDark ? AppColors.elevatedDark : AppColors.elevatedLight,
          borderRadius: BorderRadius.circular(radiusSM),
          border: Border.all(
            color: AppColors.border(b),
            width: borderThin,
          ),
        ),
        textStyle: AppTypography.bodySmall.primary(b),
        padding: const EdgeInsets.symmetric(
          horizontal: spaceMD,
          vertical:   spaceSM,
        ),
      ),
    );
  }
}

// ============================================================
//  CUPERTINO THEME BUILDER
//  Pakai ini jika memakai CupertinoApp atau CupertinoPageScaffold
// ============================================================
CupertinoThemeData buildCupertinoTheme(Brightness b) {
  return CupertinoThemeData(
    brightness:           b,
    primaryColor:         AppColors.goldPrimary,
    primaryContrastingColor: const Color(0xFF1A1508),
    scaffoldBackgroundColor: AppColors.bg(b),
    barBackgroundColor:   AppColors.bg(b),
    textTheme: CupertinoTextThemeData(
      primaryColor: AppColors.goldPrimary,
      textStyle: AppTypography.bodyLarge.primary(b),
      actionTextStyle: AppTypography.button.gold,
      tabLabelTextStyle: AppTypography.labelUppercase.tertiary(b),
      navTitleTextStyle: AppTypography.titleLarge.primary(b),
      navLargeTitleTextStyle: AppTypography.displayMedium.primary(b),
      navActionTextStyle: AppTypography.buttonSmall.gold,
    ),
  );
}