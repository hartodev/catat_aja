import 'package:catat_aja/core/app_colors.dart';
import 'package:catat_aja/core/app_typography.dart';
import 'package:catat_aja/presentation/navbar/main_shell.dart';
import 'package:catat_aja/presentation/pages/dashboard_screen.dart';
import 'package:catat_aja/presentation/pages/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const LifeOSApp());
}

class LifeOSApp extends StatefulWidget {
  const LifeOSApp({super.key});
  static _LifeOSAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_LifeOSAppState>()!;
  @override
  State<LifeOSApp> createState() => _LifeOSAppState();
}

class _LifeOSAppState extends State<LifeOSApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  void toggleTheme() => setState(() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  });
  bool get isDark => _themeMode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeOS',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme:     AppTheme.light,   // ← dari app_theme.dart
      darkTheme: AppTheme.dark,    // ← dari app_theme.dart
home: SplashScreen(nextScreen: const MainShell()),
    );
  }
}
