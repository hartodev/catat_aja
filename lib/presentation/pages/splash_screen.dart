import 'package:catat_aja/core/app_colors.dart';
import 'package:catat_aja/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

// ============================================================
//  LifeOS · splash_screen.dart
//  Animasi: Logo fade+scale → tagline slide up → progress bar
//  Durasi total: ~2.8 detik lalu push ke MainShell
// ============================================================

class SplashScreen extends StatefulWidget {
  /// Screen tujuan setelah splash selesai
  final Widget nextScreen;

  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  // ── Controllers ───────────────────────────────────────────
  late final AnimationController _logoCtrl;
  late final AnimationController _taglineCtrl;
  late final AnimationController _progressCtrl;
  late final AnimationController _exitCtrl;

  // ── Animations ────────────────────────────────────────────
  late final Animation<double>  _logoFade;
  late final Animation<double>  _logoScale;
  late final Animation<double>  _taglineFade;
  late final Animation<Offset>  _taglineSlide;
  late final Animation<double>  _dotsFade;
  late final Animation<double>  _progress;
  late final Animation<double>  _exitFade;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startSequence();
  }

  void _setupAnimations() {
    // Logo: fade + scale  (600ms)
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut);
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOutBack),
    );

    // Tagline: fade + slide up  (500ms)
    _taglineCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _taglineFade = CurvedAnimation(parent: _taglineCtrl, curve: Curves.easeOut);
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end:   Offset.zero,
    ).animate(CurvedAnimation(parent: _taglineCtrl, curve: Curves.easeOutCubic));

    // Dots blink (muncul bersamaan tagline)
    _dotsFade = CurvedAnimation(parent: _taglineCtrl, curve: Curves.easeIn);

    // Progress bar (1000ms, mulai setelah tagline)
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _progress = CurvedAnimation(
      parent: _progressCtrl,
      curve: Curves.easeInOut,
    );

    // Exit: fade out seluruh layar (350ms)
    _exitCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _exitFade = CurvedAnimation(parent: _exitCtrl, curve: Curves.easeIn);
  }

  Future<void> _startSequence() async {
    // Status bar transparan selama splash
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor:          Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    await Future.delayed(const Duration(milliseconds: 200));
    await _logoCtrl.forward();                           // logo muncul

    await Future.delayed(const Duration(milliseconds: 100));
    await _taglineCtrl.forward();                        // tagline muncul

    await Future.delayed(const Duration(milliseconds: 150));
    await _progressCtrl.forward();                       // loading bar

    await Future.delayed(const Duration(milliseconds: 200));
    await _exitCtrl.forward();                           // fade out

    if (!mounted) return;
    _navigateNext();
  }

  void _navigateNext() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => widget.nextScreen,
        transitionDuration: const Duration(milliseconds: 400),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(
          opacity: anim,
          child: child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _taglineCtrl.dispose();
    _progressCtrl.dispose();
    _exitCtrl.dispose();
    super.dispose();
  }

  // ── Build ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 1, end: 0).animate(_exitFade),
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: SafeArea(
          child: Stack(
            children: [
              // ── Background accent dots ─────────────────
              Positioned(
                top: -60, right: -60,
                child: _AccentCircle(
                  size: 220,
                  color: AppColors.goldPrimary.withOpacity(0.04),
                ),
              ),
              Positioned(
                bottom: 100, left: -80,
                child: _AccentCircle(
                  size: 200,
                  color: AppColors.accentPurple.withOpacity(0.04),
                ),
              ),

              // ── Main content ───────────────────────────
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // Logo mark + wordmark
                    ScaleTransition(
                      scale: _logoScale,
                      child: FadeTransition(
                        opacity: _logoFade,
                        child: const _LogoMark(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Wordmark
                    FadeTransition(
                      opacity: _logoFade,
                      child: Text(
                        'LifeOS',
                        style: AppTypography.displayLarge.copyWith(
                          color: AppColors.textPrimaryDark,
                          fontSize: 40,
                          letterSpacing: -1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Tagline
                    SlideTransition(
                      position: _taglineSlide,
                      child: FadeTransition(
                        opacity: _taglineFade,
                        child: Text(
                          'Catatan · Keuangan · Kebiasaan',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textTertiaryDark,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Bottom: progress bar + version ─────────
              Positioned(
                left: 48, right: 48, bottom: 52,
                child: FadeTransition(
                  opacity: _dotsFade,
                  child: Column(
                    children: [
                      // Progress bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: SizedBox(
                          height: 2,
                          child: AnimatedBuilder(
                            animation: _progress,
                            builder: (_, __) => LinearProgressIndicator(
                              value:           _progress.value,
                              backgroundColor: AppColors.borderDark,
                              valueColor: const AlwaysStoppedAnimation(
                                AppColors.goldPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Version label
                      Text(
                        'v1.0.0 · Offline First',
                        style: AppTypography.labelUppercase.copyWith(
                          color: AppColors.textTertiaryDark,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Logo Mark Widget ──────────────────────────────────────────
class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color:        AppColors.cardDark,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.goldPrimary.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ring luar
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.goldPrimary.withOpacity(0.15),
                width: 1,
              ),
            ),
          ),
          // Ring dalam
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.goldPrimary.withOpacity(0.3),
                width: 1.5,
              ),
            ),
          ),
          // Icon tengah
          Icon(
            CupertinoIcons.leaf_arrow_circlepath,
            color: AppColors.goldPrimary,
            size: 28,
          ),
        ],
      ),
    );
  }
}

// ── Accent Circle ─────────────────────────────────────────────
class _AccentCircle extends StatelessWidget {
  final double size;
  final Color  color;
  const _AccentCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

// ============================================================
//  CARA PAKAI DI main.dart
// ============================================================
//
//  home: SplashScreen(
//    nextScreen: const MainShell(),   // atau DashboardScreen()
//  ),
//
// ============================================================