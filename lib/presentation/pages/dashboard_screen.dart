import 'package:catat_aja/core/app_colors.dart';
import 'package:catat_aja/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// ============================================================
//  LifeOS · dashboard_screen.dart  (v2 — full)
//
//  Sections:
//   1. SliverAppBar  — greeting, avatar, theme toggle
//   2. Stat Cards    — saldo, kebiasaan, pengingat
//   3. Week Chart    — bar chart pengeluaran 7 hari
//   4. Recent Notes  — 3 catatan terakhir
//   5. Monthly Chart — grafik pengeluaran 12 bulan
//   6. Today Reminders
//   7. Daily Quote
// ============================================================

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {

  // ── Entrance animation ────────────────────────────────────
  late final AnimationController _entranceCtrl;
  late final Animation<double>   _entranceFade;
  late final Animation<Offset>   _entranceSlide;

  // ── Dummy data ─────────────────────────────────────────────
  static const String _userName   = 'Rafi';
  static const double _saldo      = 2_400_000;
  static const int    _habitDone  = 3;
  static const int    _habitTotal = 5;
  static const int    _remActive  = 2;

  final List<_WeekData> _weekData = [
    _WeekData('Sen', 0),
    _WeekData('Sel', 180_000),
    _WeekData('Rab', 95_000),
    _WeekData('Kam', 320_000),
    _WeekData('Jum', 0),
    _WeekData('Sab', 145_000),
    _WeekData('Min', 35_000),
  ];

  final List<_MonthData> _monthData = [
    _MonthData('Jan', 1_200_000),
    _MonthData('Feb', 980_000),
    _MonthData('Mar', 1_450_000),
    _MonthData('Apr', 870_000),
    _MonthData('Mei', 1_100_000),
    _MonthData('Jun', 1_350_000),
    _MonthData('Jul', 920_000),
    _MonthData('Ags', 760_000),
    _MonthData('Sep', 1_050_000),
    _MonthData('Okt', 1_280_000),
    _MonthData('Nov', 0),
    _MonthData('Des', 0),
  ];

  final List<_NoteData> _recentNotes = [
    _NoteData('💡 Ide App Baru',  'Fitur gamification untuk habit tracker',   AppColors.goldPrimary,  '3 Apr'),
    _NoteData('🎯 Goals April',   'Selesaikan proyek Flutter, olahraga 3x',   AppColors.accentPurple, '1 Apr'),
    _NoteData('📚 Flutter Notes', 'Provider vs Riverpod — perbedaan utama',   AppColors.successTeal,  '2 Apr'),
  ];

  final List<_ReminderData> _reminders = [
    _ReminderData('💊', 'Minum vitamin',       '08:00', done: true),
    _ReminderData('📋', 'Review tugas',         '09:00', done: false),
    _ReminderData('💰', 'Catat pengeluaran',    '21:00', done: false),
  ];

  static const List<_QuoteData> _quotes = [
    _QuoteData('Perjalanan seribu mil dimulai dari satu langkah.',                              'Lao Tzu'),
    _QuoteData('Disiplin adalah jembatan antara tujuan dan pencapaian.',                        'Jim Rohn'),
    _QuoteData('Kamu tidak harus hebat untuk memulai, tapi harus memulai untuk menjadi hebat.','Zig Ziglar'),
    _QuoteData('Konsistensi kecil mengalahkan motivasi besar yang tidak konsisten.',            'James Clear'),
    _QuoteData('Sukses adalah jumlah dari usaha-usaha kecil yang diulang hari demi hari.',     'Robert Collier'),
    _QuoteData('Jangan hitung harinya, buat setiap hari berarti.',                             'Muhammad Ali'),
    _QuoteData('Fokus bukan mengatakan ya, tapi mengatakan tidak pada hal lainnya.',            'Steve Jobs'),
  ];

  _QuoteData get _todayQuote =>
      _quotes[DateTime.now().weekday % _quotes.length];

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 11) return 'Selamat pagi';
    if (h < 15) return 'Selamat siang';
    if (h < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  // ── Init ──────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _entranceFade = CurvedAnimation(
      parent: _entranceCtrl,
      curve:  Curves.easeOut,
    );
    _entranceSlide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end:   Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceCtrl,
      curve:  Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    super.dispose();
  }

  // ── Build ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;

    return Scaffold(
      backgroundColor: AppColors.bg(b),
      body: FadeTransition(
        opacity: _entranceFade,
        child: SlideTransition(
          position: _entranceSlide,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [

              // ── 1. SliverAppBar ───────────────────────────
              _buildSliverAppBar(b),

              // ── Content ───────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([

                    // 2. Stat cards
                    _buildStatRow(b),
                    const SizedBox(height: 14),

                    // 3. Week chart
                    _DashCard(
                      b:       b,
                      title:   'Pengeluaran 7 Hari',
                      trailing: _SeeAllButton(onTap: () {}),
                      child:   _WeekBarChart(data: _weekData, b: b),
                    ),
                    const SizedBox(height: 14),

                    // 4. Recent notes
                    _DashCard(
                      b:       b,
                      title:   'Catatan Terbaru',
                      trailing: _SeeAllButton(
                        onTap: () => _jumpToTab(1),
                      ),
                      child: Column(
                        children: _recentNotes.asMap().entries.map((e) =>
                          _NoteRow(
                            data:     e.value,
                            b:        b,
                            isLast:   e.key == _recentNotes.length - 1,
                          ),
                        ).toList(),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 5. Monthly chart
                    _DashCard(
                      b:     b,
                      title: 'Pengeluaran Bulanan',
                      child: _MonthBarChart(data: _monthData, b: b),
                    ),
                    const SizedBox(height: 14),

                    // 6. Reminders
                    _DashCard(
                      b:       b,
                      title:   'Pengingat Hari Ini',
                      trailing: _SeeAllButton(
                        onTap: () => _jumpToTab(4),
                      ),
                      child: Column(
                        children: _reminders.asMap().entries.map((e) =>
                          _ReminderRow(
                            data:   e.value,
                            b:      b,
                            isLast: e.key == _reminders.length - 1,
                            onTap:  () => setState(() =>
                                e.value.done = !e.value.done),
                          ),
                        ).toList(),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 7. Daily quote
                    _QuoteCard(data: _todayQuote, b: b),

                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── SliverAppBar ──────────────────────────────────────────
  Widget _buildSliverAppBar(Brightness b) {
    return SliverAppBar(
      backgroundColor:        AppColors.bg(b),
      surfaceTintColor:       Colors.transparent,
      floating:               true,
      snap:                   true,
      automaticallyImplyLeading: false,
      toolbarHeight:          64,
      titleSpacing:           16,
      title: Row(
        children: [
          // Avatar
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(
              color: AppColors.goldPrimary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              _userName[0],
              style: AppTypography.titleMedium.copyWith(
                color:      const Color(0xFF1A1508),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Greeting
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$_greeting 👋',
                  style: AppTypography.bodySmall.tertiary(b),
                ),
                Text(
                  _userName,
                  style: AppTypography.titleMedium.primary(b),
                ),
              ],
            ),
          ),

          // Notif bell
          _IconButton(
            icon:    CupertinoIcons.bell,
            b:       b,
            badge:   _remActive,
            onTap:   () {},
          ),
          const SizedBox(width: 4),

          // Theme toggle
          _IconButton(
            icon:  Theme.of(context).brightness == Brightness.dark
                ? CupertinoIcons.sun_max
                : CupertinoIcons.moon,
            b:     b,
            onTap: _toggleTheme,
          ),
        ],
      ),
    );
  }

  // ── Stat Row ──────────────────────────────────────────────
  Widget _buildStatRow(Brightness b) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label:      'Saldo',
            value:      _fmtRp(_saldo),
            valueColor: AppColors.goldPrimary,
            icon:       CupertinoIcons.money_dollar_circle_fill,
            iconBg:     AppColors.goldOverlay,
            b:          b,
            onTap:      () => _jumpToTab(2),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label:      'Kebiasaan',
            value:      '$_habitDone / $_habitTotal',
            valueColor: AppColors.accentPurple,
            icon:       CupertinoIcons.flame_fill,
            iconBg:     AppColors.purpleOverlay,
            b:          b,
            onTap:      () => _jumpToTab(3),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label:      'Pengingat',
            value:      '$_remActive aktif',
            valueColor: AppColors.dangerRed,
            icon:       CupertinoIcons.bell_fill,
            iconBg:     AppColors.redOverlay,
            b:          b,
            onTap:      () {},
          ),
        ),
      ],
    );
  }

  // ── Helpers ───────────────────────────────────────────────
  void _jumpToTab(int index) {
    // Akses MainShell dari context
    // MainShell.of(context).jumpTo(index);
    // (aktifkan setelah MainShell terpasang)
  }

  void _toggleTheme() {
    // LifeOSApp.of(context).toggleTheme();
  }

  String _fmtRp(double v) {
    if (v >= 1_000_000) return 'Rp ${(v / 1_000_000).toStringAsFixed(1)}jt';
    if (v >= 1_000)    return 'Rp ${(v / 1_000).toStringAsFixed(0)}rb';
    return 'Rp ${v.toStringAsFixed(0)}';
  }
}

// ============================================================
//  REUSABLE WIDGETS
// ============================================================

// ── Dashboard Card wrapper ────────────────────────────────────
class _DashCard extends StatelessWidget {
  final Brightness b;
  final String     title;
  final Widget?    trailing;
  final Widget     child;

  const _DashCard({
    required this.b,
    required this.title,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        AppColors.card(b),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(b), width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title.toUpperCase(),
                style: AppTypography.labelUppercase.secondary(b),
              ),
              const Spacer(),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

// ── Stat Card ─────────────────────────────────────────────────
class _StatCard extends StatefulWidget {
  final String     label;
  final String     value;
  final Color      valueColor;
  final IconData   icon;
  final Color      iconBg;
  final Brightness b;
  final VoidCallback onTap;

  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.icon,
    required this.iconBg,
    required this.b,
    required this.onTap,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {

  late final AnimationController _ctrl;
  late final Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _ctrl  = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => _ctrl.forward(),
      onTapUp:     (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: ()  => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color:        AppColors.card(widget.b),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color: AppColors.border(widget.b), width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color:        widget.iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(widget.icon,
                    color: widget.valueColor, size: 16),
              ),
              const SizedBox(height: 10),
              Text(widget.label.toUpperCase(),
                  style: AppTypography.labelUppercase
                      .tertiary(widget.b)),
              const SizedBox(height: 3),
              Text(
                widget.value,
                style: AppTypography.metricSmall.copyWith(
                  color:    widget.valueColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Week Bar Chart ────────────────────────────────────────────
class _WeekBarChart extends StatefulWidget {
  final List<_WeekData> data;
  final Brightness      b;
  const _WeekBarChart({required this.data, required this.b});

  @override
  State<_WeekBarChart> createState() => _WeekBarChartState();
}

class _WeekBarChartState extends State<_WeekBarChart>
    with SingleTickerProviderStateMixin {

  late final AnimationController _ctrl;
  late final Animation<double>   _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final max     = widget.data.map((d) => d.value)
        .reduce((a, b) => a > b ? a : b);
    final todayIdx = (DateTime.now().weekday - 1) % 7; // 0=Sen

    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => SizedBox(
        height: 100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: widget.data.asMap().entries.map((e) {
            final i       = e.key;
            final d       = e.value;
            final ratio   = max > 0 ? d.value / max : 0.0;
            final isToday = i == todayIdx;
            final hasVal  = d.value > 0;

            final barH    = (ratio * 68 * _anim.value).clamp(2.0, 68.0);
            final color   = isToday
                ? AppColors.goldPrimary
                : hasVal
                    ? AppColors.dangerRed
                    : AppColors.elevated(widget.b);

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Value tooltip (hanya bar aktif)
                    if (isToday && d.value > 0)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          _fmtShort(d.value),
                          style: AppTypography.bodySmall.copyWith(
                            color:    AppColors.goldPrimary,
                            fontSize: 8,
                          ),
                        ),
                      ),

                    // Bar
                    Container(
                      height: barH,
                      decoration: BoxDecoration(
                        color:        color,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 5),

                    // Day label
                    Text(
                      d.label,
                      style: AppTypography.labelUppercase.copyWith(
                        fontSize:   8.5,
                        fontWeight: isToday
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: isToday
                            ? AppColors.goldPrimary
                            : AppColors.textTertiary(widget.b),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  String _fmtShort(double v) {
    if (v >= 1_000_000) return '${(v / 1_000_000).toStringAsFixed(1)}jt';
    if (v >= 1_000)    return '${(v / 1_000).toStringAsFixed(0)}rb';
    return v.toStringAsFixed(0);
  }
}

// ── Monthly Bar Chart ─────────────────────────────────────────
class _MonthBarChart extends StatefulWidget {
  final List<_MonthData> data;
  final Brightness       b;
  const _MonthBarChart({required this.data, required this.b});

  @override
  State<_MonthBarChart> createState() => _MonthBarChartState();
}

class _MonthBarChartState extends State<_MonthBarChart>
    with SingleTickerProviderStateMixin {

  late final AnimationController _ctrl;
  late final Animation<double>   _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final max      = widget.data.map((d) => d.value)
        .reduce((a, b) => a > b ? a : b);
    final thisMonth = DateTime.now().month - 1;

    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => SizedBox(
        height: 90,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: widget.data.asMap().entries.map((e) {
            final i      = e.key;
            final d      = e.value;
            final ratio  = max > 0 ? d.value / max : 0.0;
            final isThis = i == thisMonth;
            final hasVal = d.value > 0;

            final barH   = (ratio * 64 * _anim.value).clamp(2.0, 64.0);
            final color  = isThis
                ? AppColors.goldPrimary
                : hasVal
                    ? AppColors.accentPurple.withOpacity(0.55)
                    : AppColors.elevated(widget.b);

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: barH,
                      decoration: BoxDecoration(
                        color:        color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      d.label,
                      style: AppTypography.labelUppercase.copyWith(
                        fontSize:   7.5,
                        fontWeight: isThis
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: isThis
                            ? AppColors.goldPrimary
                            : AppColors.textTertiary(widget.b),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ── Note Row ──────────────────────────────────────────────────
class _NoteRow extends StatelessWidget {
  final _NoteData  data;
  final Brightness b;
  final bool       isLast;

  const _NoteRow({
    required this.data,
    required this.b,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        children: [
          // Accent bar
          Container(
            width: 3, height: 38,
            decoration: BoxDecoration(
              color:        data.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: AppTypography.titleSmall.primary(b),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  data.preview,
                  style: AppTypography.bodySmall.tertiary(b),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Date
          Text(data.date,
              style: AppTypography.bodySmall.tertiary(b)),

          const SizedBox(width: 2),
          Icon(CupertinoIcons.chevron_right,
              color: AppColors.textTertiary(b), size: 12),
        ],
      ),
    );
  }
}

// ── Reminder Row ──────────────────────────────────────────────
class _ReminderRow extends StatelessWidget {
  final _ReminderData data;
  final Brightness    b;
  final bool          isLast;
  final VoidCallback  onTap;

  const _ReminderRow({
    required this.data,
    required this.b,
    required this.isLast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        children: [
          // Emoji icon bg
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: data.done
                  ? AppColors.tealOverlay
                  : AppColors.surface(b),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(data.emoji,
                style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(width: 10),

          // Title + time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: AppTypography.titleSmall.copyWith(
                    color: data.done
                        ? AppColors.textTertiary(b)
                        : AppColors.textPrimary(b),
                    decoration: data.done
                        ? TextDecoration.lineThrough
                        : null,
                    decorationColor: AppColors.textTertiary(b),
                  ),
                ),
                const SizedBox(height: 2),
                Text(data.time,
                    style: AppTypography.bodySmall.tertiary(b)),
              ],
            ),
          ),

          // Checkmark
          GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve:    Curves.easeOut,
              width: 22, height: 22,
              decoration: BoxDecoration(
                color: data.done
                    ? AppColors.successTeal
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: data.done
                      ? AppColors.successTeal
                      : AppColors.border2(b),
                  width: 1.5,
                ),
              ),
              child: data.done
                  ? const Icon(CupertinoIcons.checkmark,
                      color: Colors.white, size: 13)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Quote Card ────────────────────────────────────────────────
class _QuoteCard extends StatelessWidget {
  final _QuoteData data;
  final Brightness b;
  const _QuoteCard({required this.data, required this.b});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card(b),
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left:   const BorderSide(color: AppColors.goldPrimary, width: 3),
          top:    BorderSide(color: AppColors.border(b), width: 0.5),
          right:  BorderSide(color: AppColors.border(b), width: 0.5),
          bottom: BorderSide(color: AppColors.border(b), width: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '\u201C${data.text}\u201D',
            style: AppTypography.bodyMedium.copyWith(
              fontFamily:  'Georgia',
              fontStyle:   FontStyle.italic,
              color:       AppColors.textPrimary(b),
              height:      1.65,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\u2014 ${data.author}',
            style: AppTypography.bodySmall.tertiary(b),
          ),
        ],
      ),
    );
  }
}

// ── See All Button ────────────────────────────────────────────
class _SeeAllButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SeeAllButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        'Lihat semua',
        style: AppTypography.bodySmall.copyWith(
          color:      AppColors.goldPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// ── Icon Button with optional badge ───────────────────────────
class _IconButton extends StatelessWidget {
  final IconData   icon;
  final Brightness b;
  final int?       badge;
  final VoidCallback onTap;

  const _IconButton({
    required this.icon,
    required this.b,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color:        AppColors.surface(b),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: AppColors.border(b), width: 0.5),
            ),
            child: Icon(icon,
                color: AppColors.textSecondary(b), size: 18),
          ),
          if (badge != null && badge! > 0)
            Positioned(
              top: -3, right: -3,
              child: Container(
                width: 14, height: 14,
                decoration: const BoxDecoration(
                  color: AppColors.dangerRed,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$badge',
                  style: const TextStyle(
                    color:      Colors.white,
                    fontSize:   8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================
//  DATA MODELS
// ============================================================
class _WeekData {
  final String label;
  final double value;
  const _WeekData(this.label, this.value);
}

class _MonthData {
  final String label;
  final double value;
  const _MonthData(this.label, this.value);
}

class _NoteData {
  final String title;
  final String preview;
  final Color  color;
  final String date;
  const _NoteData(this.title, this.preview, this.color, this.date);
}

class _ReminderData {
  final String emoji;
  final String title;
  final String time;
  bool         done;
  _ReminderData(this.emoji, this.title, this.time, {required this.done});
}

class _QuoteData {
  final String text;
  final String author;
  const _QuoteData(this.text, this.author);
}