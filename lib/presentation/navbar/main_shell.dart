import 'package:catat_aja/core/app_colors.dart';
import 'package:catat_aja/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// ============================================================
//  LifeOS · main_shell.dart
//
//  Pola: setiap tab punya Navigator sendiri (nested navigation)
//  → back button iOS tetap kerja di dalam tab
//  → state tiap tab tidak hilang saat ganti tab
//  → FAB muncul/hilang sesuai tab aktif
// ============================================================

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  /// Akses shell dari mana saja untuk ganti tab secara programatik
  /// Contoh: MainShell.of(context).jumpTo(2);
  static MainShellState of(BuildContext context) =>
      context.findAncestorStateOfType<MainShellState>()!;

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {

  // ── State ─────────────────────────────────────────────────
  int _currentIndex = 0;

  // Satu GlobalKey per tab — supaya Navigator state tidak hilang
  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );

  // Tab animation
  late final AnimationController _tabAnimCtrl;
  late final Animation<double>   _tabFadeAnim;

  // ── Tab definitions ───────────────────────────────────────
  static const List<_TabItem> _tabs = [
    _TabItem(
      label:       'Home',
      icon:        CupertinoIcons.house,
      activeIcon:  CupertinoIcons.house_fill,
      fabIcon:     null, // Dashboard tidak punya FAB
    ),
    _TabItem(
      label:       'Catatan',
      icon:        CupertinoIcons.doc_text,
      activeIcon:  CupertinoIcons.doc_text_fill,
      fabIcon:     CupertinoIcons.pencil,
      fabTooltip:  'Catatan baru',
    ),
    _TabItem(
      label:       'Dompet',
      icon:        CupertinoIcons.money_dollar_circle,
      activeIcon:  CupertinoIcons.money_dollar_circle_fill,
      fabIcon:     CupertinoIcons.plus,
      fabTooltip:  'Tambah transaksi',
    ),
    _TabItem(
      label:       'Habit',
      icon:        CupertinoIcons.flame,
      activeIcon:  CupertinoIcons.flame_fill,
      fabIcon:     CupertinoIcons.plus_circle,
      fabTooltip:  'Tambah kebiasaan',
    ),
    _TabItem(
      label:       'Lainnya',
      icon:        CupertinoIcons.ellipsis_circle,
      activeIcon:  CupertinoIcons.ellipsis_circle_fill,
      fabIcon:     null,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..value = 1.0;
    _tabFadeAnim = CurvedAnimation(
      parent: _tabAnimCtrl,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _tabAnimCtrl.dispose();
    super.dispose();
  }

  // ── Public API ────────────────────────────────────────────

  /// Pindah ke tab tertentu dari widget mana saja
  void jumpTo(int index) {
    if (index == _currentIndex) {
      // Tap tab yang sama → pop ke root screen tab itu
      _navigatorKeys[index].currentState?.popUntil((r) => r.isFirst);
      return;
    }
    _switchTab(index);
  }

  int get currentIndex => _currentIndex;

  // ── Internal ──────────────────────────────────────────────
  Future<void> _switchTab(int index) async {
    await _tabAnimCtrl.reverse();
    setState(() => _currentIndex = index);
    await _tabAnimCtrl.forward();
  }

  // Android back button: pop dalam tab dulu sebelum keluar app
  Future<bool> _onWillPop() async {
    final nav = _navigatorKeys[_currentIndex].currentState;
    if (nav != null && nav.canPop()) {
      nav.pop();
      return false;
    }
    if (_currentIndex != 0) {
      _switchTab(0);
      return false;
    }
    return true; // biarkan sistem handle (exit app)
  }

  // ── Build ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bg(b),

        // ── Body: Stack of Navigators ──────────────────────
        body: Stack(
          children: List.generate(_tabs.length, (i) {
            return Offstage(
              offstage: _currentIndex != i,
              child: FadeTransition(
                opacity: _currentIndex == i ? _tabFadeAnim : const AlwaysStoppedAnimation(0),
                child: _TabNavigator(
                  navigatorKey: _navigatorKeys[i],
                  tabIndex:     i,
                ),
              ),
            );
          }),
        ),

        // ── FAB ────────────────────────────────────────────
        floatingActionButton: _buildFAB(b),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

        // ── Bottom Navigation Bar ──────────────────────────
        bottomNavigationBar: _buildNavBar(b),
      ),
    );
  }

  // ── FAB ───────────────────────────────────────────────────
  Widget? _buildFAB(Brightness b) {
    final tab = _tabs[_currentIndex];
    if (tab.fabIcon == null) return null;

    return FloatingActionButton(
      onPressed: () => _onFabPressed(_currentIndex),
      tooltip:   tab.fabTooltip,
      backgroundColor: AppColors.goldPrimary,
      foregroundColor: const Color(0xFF1A1508),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(tab.fabIcon, size: 24),
    );
  }

  void _onFabPressed(int tabIndex) {
    // Tiap tab handle FAB-nya sendiri via route atau callback
    // Contoh implementasi nanti di masing-masing screen:
    //   Tab 1 (Catatan)  → push AddNoteScreen
    //   Tab 2 (Dompet)   → push AddTransactionScreen
    //   Tab 3 (Habit)    → push AddHabitScreen
    switch (tabIndex) {
      case 1:
        _navigatorKeys[1].currentState?.pushNamed('/catatan/tambah');
        break;
      case 2:
        _navigatorKeys[2].currentState?.pushNamed('/keuangan/tambah');
        break;
      case 3:
        _navigatorKeys[3].currentState?.pushNamed('/habit/tambah');
        break;
    }
  }

  // ── Bottom Navigation Bar ──────────────────────────────────
  Widget _buildNavBar(Brightness b) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card(b),
        border: Border(
          top: BorderSide(color: AppColors.border(b), width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: List.generate(_tabs.length, (i) {
              final isActive = _currentIndex == i;
              return Expanded(
                child: _NavBarItem(
                  tab:      _tabs[i],
                  isActive: isActive,
                  b:        b,
                  onTap:    () => jumpTo(i),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ============================================================
//  NAV BAR ITEM  — animasi scale + warna
// ============================================================
class _NavBarItem extends StatefulWidget {
  final _TabItem   tab;
  final bool       isActive;
  final Brightness b;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.tab,
    required this.isActive,
    required this.b,
    required this.onTap,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem>
    with SingleTickerProviderStateMixin {

  late final AnimationController _ctrl;
  late final Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _ctrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    await _ctrl.forward();
    await _ctrl.reverse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final activeColor   = AppColors.goldPrimary;
    final inactiveColor = AppColors.textTertiary(widget.b);

    return GestureDetector(
      onTap:           _onTap,
      behavior:        HitTestBehavior.opaque,
      child: ScaleTransition(
        scale: _scale,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                widget.isActive
                    ? widget.tab.activeIcon
                    : widget.tab.icon,
                key:   ValueKey(widget.isActive),
                color: widget.isActive ? activeColor : inactiveColor,
                size:  22,
              ),
            ),

            const SizedBox(height: 3),

            // Label
            Text(
              widget.tab.label,
              style: AppTypography.labelUppercase.copyWith(
                fontSize:   9,
                fontWeight: widget.isActive
                    ? FontWeight.w700
                    : FontWeight.w400,
                color: widget.isActive ? activeColor : inactiveColor,
              ),
            ),

            const SizedBox(height: 3),

            // Active dot indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve:    Curves.easeOut,
              width:    widget.isActive ? 4 : 0,
              height:   widget.isActive ? 4 : 0,
              decoration: const BoxDecoration(
                color: AppColors.goldPrimary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
//  TAB NAVIGATOR  — nested Navigator per tab
// ============================================================
class _TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final int                       tabIndex;

  const _TabNavigator({
    required this.navigatorKey,
    required this.tabIndex,
  });

  // Mapping tabIndex → screen widget
  Widget _buildRootScreen(int index) {
    switch (index) {
      case 0:  return const _PlaceholderScreen(label: 'Dashboard',  emoji: '🏠');
      case 1:  return const _PlaceholderScreen(label: 'Catatan',    emoji: '📝');
      case 2:  return const _PlaceholderScreen(label: 'Keuangan',   emoji: '💰');
      case 3:  return const _PlaceholderScreen(label: 'Kebiasaan',  emoji: '🔥');
      default: return const _PlaceholderScreen(label: 'Lainnya',    emoji: '⚙️');
    }
    // Nanti ganti dengan screen yang sudah jadi:
    // case 0: return const DashboardScreen();
    // case 1: return const CatatanScreen();
    // case 2: return const KeuanganScreen();
    // case 3: return const HabitScreen();
    // case 4: return const LainnyaScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        Widget page;

        // Root route tiap tab
        if (settings.name == '/' || settings.name == null) {
          page = _buildRootScreen(tabIndex);
        }
        // Sub-routes tiap tab
        else if (settings.name == '/catatan/tambah') {
          page = const _PlaceholderScreen(label: 'Tambah Catatan', emoji: '📝');
        } else if (settings.name == '/keuangan/tambah') {
          page = const _PlaceholderScreen(label: 'Tambah Transaksi', emoji: '💰');
        } else if (settings.name == '/habit/tambah') {
          page = const _PlaceholderScreen(label: 'Tambah Kebiasaan', emoji: '🔥');
        } else {
          page = const _PlaceholderScreen(label: '404', emoji: '❓');
        }

        // iOS-style slide transition
        return CupertinoPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}

// ============================================================
//  PLACEHOLDER SCREEN  — ganti satu per satu dengan screen asli
// ============================================================
class _PlaceholderScreen extends StatelessWidget {
  final String label;
  final String emoji;
  const _PlaceholderScreen({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    return Scaffold(
      backgroundColor: AppColors.bg(b),
      appBar: AppBar(
        leading: Navigator.of(context).canPop()
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => Navigator.of(context).pop(),
                child: const Icon(
                  CupertinoIcons.chevron_back,
                  color: AppColors.goldPrimary,
                  size: 22,
                ),
              )
            : null,
        title: Text(label),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 16),
            Text(
              label,
              style: AppTypography.displayMedium.primary(b),
            ),
            const SizedBox(height: 8),
            Text(
              'Segera hadir',
              style: AppTypography.bodyMedium.tertiary(b),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
//  TAB ITEM MODEL
// ============================================================
class _TabItem {
  final String    label;
  final IconData  icon;
  final IconData  activeIcon;
  final IconData? fabIcon;
  final String?   fabTooltip;

  const _TabItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    this.fabIcon,
    this.fabTooltip,
  });
}

// ============================================================
//  UPDATE main.dart — ganti home:
// ============================================================
//
//  home: SplashScreen(nextScreen: const MainShell()),
//
//  Lalu di _TabNavigator._buildRootScreen ganti placeholder:
//  case 0: return const DashboardScreen();
//  case 1: return const CatatanScreen();
//  dst.
//
// ============================================================