import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/notifications/notification_coordinator.dart';
import '../../../core/season/season_service.dart';
import '../../../core/theme/season_theme.dart';
import '../../sahaba_quiz/presentation/screens/sahaba_quiz_screen.dart';
import '../../tracker/data/hijri_calendar.dart';
import '../data/rajab_store.dart';
import 'rajab_sky.dart';
import 'rajab_widgets.dart';

/// "Rajab → Ramadan": the countdown ring, the season tree (daily habits), the Rajab calendar,
/// the White Days fasting challenge, the road, short stories of the month and the daily question.
class RajabScreen extends StatefulWidget {
  const RajabScreen({super.key});

  @override
  State<RajabScreen> createState() => _RajabScreenState();
}

class _RajabScreenState extends State<RajabScreen> {
  final _store = RajabStore.instance;
  final _sc = ScrollController();
  final _offset = ValueNotifier<double>(0);

  /// null = automatic (the picker shows while no habit is chosen). true/false = the user decided.
  bool? _pick;

  static const p = SeasonPalette.rajab;

  @override
  void initState() {
    super.initState();
    _store.load(fresh: true);
    _sc.addListener(() => _offset.value = _sc.hasClients ? _sc.offset : 0);
  }

  @override
  void dispose() {
    _sc.dispose();
    _offset.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------ helpers
  /// While the season is simulated the "today" of the habits is the simulated Rajab day.
  DateTime _today(SeasonInfo info) => info.isPreview ? info.dateOfDay(info.hijriDay) : DateTime.now();

  DateTime _rajabDate(SeasonInfo info, int d) => HijriCalendar.toGregorian(info.hijriYear, 7, d);

  /// Which day of Rajab it is: 0 before Rajab, 99 after it.
  int _rajabToday(SeasonInfo info) => info.hijriMonth == 7 ? info.hijriDay : (info.hijriMonth > 7 ? 99 : 0);

  void _toast(String m) {
    final ms = ScaffoldMessenger.of(context);
    ms.hideCurrentSnackBar();
    ms.showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: p.indigo,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: p.gold.withValues(alpha: 0.3))),
      content: Text(m, style: TextStyle(color: p.mist, fontWeight: FontWeight.w600)),
    ));
  }

  /// Status-bar height that survives ancestors which consume MediaQuery padding (SafeArea / Scaffold):
  /// the largest of padding, viewPadding and the raw window inset.
  double _topInset(BuildContext context) {
    final a = MediaQuery.paddingOf(context).top;
    final b = MediaQuery.viewPaddingOf(context).top;
    double c = 0;
    try {
      c = MediaQueryData.fromView(View.of(context)).padding.top;
    } catch (_) {}
    return [a, b, c].reduce((x, y) => x > y ? x : y);
  }

  Widget _pad(Widget c) => Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: c);

  Widget _gap([double h = 28]) => SizedBox(height: h);

  // ------------------------------------------------------------------ build
  @override
  Widget build(BuildContext context) {
    final info = context.watch<SeasonProvider>().info;
    final top = _topInset(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
      backgroundColor: p.ink,
      body: AnimatedBuilder(
        animation: _store,
        builder: (context, _) {
          return Stack(
            children: [
              _backdrop(),
              CustomScrollView(
                controller: _sc,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: _hero(info, top)),
                  SliverList(
                    delegate: SliverChildListDelegate([
                      _pad(_treeCard(info)),
                      _gap(),
                      _pad(_calendar(info)),
                      _gap(),
                      _pad(_whiteSection(info)),
                      _gap(),
                      _pad(_roadSection(info)),
                      _gap(),
                      _storiesSection(),
                      _gap(),
                      _pad(_quizBanner()),
                      _gap(20),
                      _pad(_note()),
                      SizedBox(height: 40 + bottom),
                    ]),
                  ),
                ],
              ),
              _topBar(top),
            ],
          );
        },
      ),
      ),
    );
  }

  /// The night sky scrolls away slower than the content (parallax) and fades out.
  Widget _backdrop() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 600,
      child: ValueListenableBuilder<double>(
        valueListenable: _offset,
        builder: (_, off, child) {
          final o = off < 0 ? 0.0 : (off > 600 ? 600.0 : off);
          return Opacity(
            opacity: (1 - o / 480).clamp(0.0, 1.0),
            child: Transform.translate(offset: Offset(0, -o * 0.35), child: child),
          );
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [p.indigo, p.ink]))),
            const RajabSky(stars: 80, crescent: false),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, stops: const [0.6, 1.0], colors: [p.ink.withValues(alpha: 0), p.ink]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(double top) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: _offset,
        builder: (context, off, _) {
          final o = ((off - 110) / 80).clamp(0.0, 1.0); // title bar
          final st = (off / 24).clamp(0.0, 1.0); // status strip: solid almost immediately, so nothing shows under the clock
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(height: top, color: p.ink.withValues(alpha: 0.97 * st)),
              Container(
                height: 56,
                decoration: BoxDecoration(
                  color: p.ink.withValues(alpha: 0.97 * (o > st ? o : st)),
                  border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.07 * o))),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    _backButton(context),
                    Expanded(child: Center(child: Opacity(opacity: o, child: RajabTitle(rj(context, 'رجب', 'Rajab'), size: 26)))),
                    const SizedBox(width: 56),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _backButton(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.maybePop(context),
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            ),
            child: IconTheme(data: IconThemeData(color: p.mist, size: 20), child: const Center(child: BackButtonIcon())),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ hero
  Widget _hero(SeasonInfo info, double top) {
    return Stack(children: [
      PositionedDirectional(top: top + 2, end: 6, child: const RajabMoon(radius: 15)),
      Padding(
      padding: EdgeInsets.fromLTRB(20, top + 60, 20, 24),
      child: Column(
        children: [
          RajabTitle(rj(context, 'رجب', 'Rajab'), size: 68),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: p.gold.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: p.gold.withValues(alpha: 0.3)),
            ),
            child: Text(
              rj(context, 'اليوم ${rjN(context, info.hijriDay)} من رجب · ${rjN(context, info.hijriYear)} هـ', 'Day ${info.hijriDay} of Rajab · ${info.hijriYear} AH'),
              style: TextStyle(color: p.gold, fontSize: 13, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 6),
          Text(rj(context, 'من الأشهر الحُرم', 'One of the sacred months'), style: TextStyle(color: p.mist.withValues(alpha: 0.7), fontSize: 12.5)),
          const SizedBox(height: 20),
          CountdownRing(info: info),
          const SizedBox(height: 18),
          Text(
            rj(context, 'رجب يزرع، وشعبان يسقي، ورمضان يحصد.', 'Rajab plants, Sha‘ban waters, Ramadan harvests.'),
            textAlign: TextAlign.center,
            style: TextStyle(color: p.mist.withValues(alpha: 0.92), fontSize: 14.5, height: 1.5),
          ),
          const SizedBox(height: 22),
          _todayStats(info),
        ],
      ),
    ),
    ]);
  }

  Widget _todayStats(SeasonInfo info) {
    final today = _today(info);
    final total = _store.habits.length;
    final done = _store.doneCountOn(today);
    final streak = _store.streak(today);
    final white = _store.whiteFasted(info);

    Widget cell(IconData ic, String v, String l) => Expanded(
          child: Column(children: [
            Icon(ic, size: 20, color: p.gold),
            const SizedBox(height: 6),
            Text(v, style: TextStyle(color: p.mist, fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(l, textAlign: TextAlign.center, style: TextStyle(color: p.mist.withValues(alpha: 0.7), fontSize: 11.5)),
          ]),
        );
    Widget div() => Container(width: 1, height: 38, color: Colors.white.withValues(alpha: 0.10));

    return RajabGlass(
      radius: 22,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      child: Row(children: [
        cell(Icons.task_alt_rounded, total == 0 ? '—' : '${rjN(context, done)}/${rjN(context, total)}', rj(context, 'عادات اليوم', 'Today’s habits')),
        div(),
        cell(Icons.local_fire_department_rounded, rjN(context, streak), rj(context, 'أيام متتالية', 'Day streak')),
        div(),
        cell(Icons.brightness_2_rounded, '${rjN(context, white)}/${rjN(context, 3)}', rj(context, 'الأيام البيض', 'White Days')),
      ]),
    );
  }

  // ------------------------------------------------------------------ 1) the tree
  String _stageLabel(double g) {
    if (g < 0.02) return rj(context, 'بذرة تنتظر أول عمل', 'A seed waiting for its first deed');
    if (g < 0.25) return rj(context, 'نبتة صغيرة', 'A young sprout');
    if (g < 0.55) return rj(context, 'شجرة تنمو', 'A growing tree');
    if (g < 0.8) return rj(context, 'شجرة وارفة', 'A leafy tree');
    return rj(context, 'شجرة مثمرة', 'A fruiting tree');
  }

  Widget _treeCard(SeasonInfo info) {
    final today = _today(info);
    final growth = _store.growth(info);
    final pts = _store.pointsInRajab(info);
    final streak = _store.streak(today);
    final chosen = _store.habits;
    final showPicker = _pick ?? chosen.isEmpty;

    Widget stat(String v, String l) => Expanded(
          child: Column(children: [
            Text(v, style: TextStyle(color: p.gold, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(l, style: TextStyle(color: p.mist.withValues(alpha: 0.7), fontSize: 11.5)),
          ]),
        );

    return RajabGlass(
      highlight: true,
      radius: 28,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RajabSectionHeader(
            title: rj(context, 'شجرة موسمك', 'Your season tree'),
            subtitle: rj(context, 'كل عادة تُنجزها تكبّر شجرتك، لتصل رمضان وهي مثمرة.', 'Every deed you tick grows your tree, so it reaches Ramadan in fruit.'),
            icon: Icons.park_rounded,
            trailing: chosen.isEmpty
                ? null
                : TextButton(
                    onPressed: () => setState(() => _pick = !showPicker),
                    child: Text(showPicker ? rj(context, 'تم', 'Done') : rj(context, 'تغيير', 'Edit'), style: TextStyle(color: p.gold, fontWeight: FontWeight.w800)),
                  ),
          ),
          const SizedBox(height: 8),
          SeasonTree(growth: growth, height: 230),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.07), borderRadius: BorderRadius.circular(20)),
              child: Text(_stageLabel(growth), style: TextStyle(color: p.mist, fontSize: 12.5, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 14),
          Row(children: [
            stat(rjN(context, (growth * 100).round()) + (rjAr(context) ? '٪' : '%'), rj(context, 'نمو الشجرة', 'Tree growth')),
            stat(rjN(context, pts), rj(context, 'عادات منجزة', 'Deeds done')),
            stat(rjN(context, streak), rj(context, 'أيام متتالية', 'Day streak')),
          ]),
          const SizedBox(height: 16),
          Divider(height: 1, color: Colors.white.withValues(alpha: 0.08)),
          const SizedBox(height: 16),
          if (showPicker) _picker(chosen) else _todayHabits(chosen, today),
        ],
      ),
    );
  }

  Widget _picker(List<String> chosen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(
            child: Text(rj(context, 'اختر حتى ٣ عادات صغيرة', 'Pick up to 3 small habits'),
                style: TextStyle(color: p.mist, fontWeight: FontWeight.w800, fontSize: 14.5)),
          ),
          Text('${rjN(context, chosen.length)}/${rjN(context, RajabStore.maxHabits)}', style: TextStyle(color: p.gold, fontWeight: FontWeight.w800)),
        ]),
        const SizedBox(height: 4),
        Text(rj(context, 'القليل الدائم خيرٌ من الكثير المنقطع.', 'Small and steady beats big and rare.'),
            style: TextStyle(color: p.mist.withValues(alpha: 0.65), fontSize: 12.5)),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (ctx, c) {
          final w = (c.maxWidth - 8) / 2;
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final h in kRajabHabits) SizedBox(width: w, child: _habitTile(h, chosen.contains(h.id)))],
          );
        }),
        if (chosen.isNotEmpty) ...[
          const SizedBox(height: 16),
          _goldButton(rj(context, 'تم، لنبدأ', 'Done, let’s begin'), () => setState(() => _pick = false)),
        ],
      ],
    );
  }

  Widget _habitTile(RajabHabit h, bool on) {
    return Semantics(
      button: true,
      selected: on,
      label: rj(context, h.ar, h.en),
      child: RajabPressable(
        onTap: () async {
          HapticFeedback.selectionClick();
          setState(() => _pick = true);
          final ok = await _store.toggleHabit(h.id);
          if (!ok && mounted) _toast(rj(context, 'الحد الأقصى ٣ عادات، فالقليل الدائم أفضل', 'Up to 3 habits, small and steady is best'));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: on ? p.gold.withValues(alpha: 0.16) : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: on ? p.gold.withValues(alpha: 0.7) : Colors.white.withValues(alpha: 0.10), width: on ? 1.4 : 1),
          ),
          child: Row(children: [
            Icon(h.icon, size: 20, color: on ? p.gold : p.mist.withValues(alpha: 0.8)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(rj(context, h.ar, h.en),
                  maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: p.mist, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.3)),
            ),
            AnimatedOpacity(duration: const Duration(milliseconds: 200), opacity: on ? 1 : 0, child: Icon(Icons.check_circle_rounded, size: 18, color: p.gold)),
          ]),
        ),
      ),
    );
  }

  Widget _todayHabits(List<String> chosen, DateTime today) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(rj(context, 'عادات اليوم', 'Today’s habits'), style: TextStyle(color: p.mist, fontWeight: FontWeight.w800, fontSize: 14.5)),
        const SizedBox(height: 10),
        for (final id in chosen) _habitRow(kRajabHabits.firstWhere((h) => h.id == id), today, dots: true),
      ],
    );
  }

  /// A tappable row with a round check. With [dots] it also shows the last 7 days of the habit.
  Widget _checkRow({required IconData icon, required String title, required bool done, required VoidCallback onTap, List<bool>? week}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        button: true,
        checked: done,
        label: title,
        child: RajabPressable(
          onTap: onTap,
          scale: 0.98,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            constraints: const BoxConstraints(minHeight: 60),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: done ? p.gold.withValues(alpha: 0.14) : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: done ? p.gold.withValues(alpha: 0.55) : Colors.white.withValues(alpha: 0.09)),
            ),
            child: Row(children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(shape: BoxShape.circle, color: done ? p.gold.withValues(alpha: 0.22) : Colors.white.withValues(alpha: 0.07)),
                child: Icon(icon, color: done ? p.gold : p.mist.withValues(alpha: 0.8), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title,
                      style: TextStyle(
                        color: done ? p.mist.withValues(alpha: 0.85) : p.mist,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        decoration: done ? TextDecoration.lineThrough : null,
                        decorationColor: p.gold,
                      )),
                  if (week != null) ...[
                    const SizedBox(height: 7),
                    Row(children: [
                      for (var i = 0; i < week.length; i++)
                        Container(
                          width: i == week.length - 1 ? 9 : 7,
                          height: i == week.length - 1 ? 9 : 7,
                          margin: const EdgeInsetsDirectional.only(end: 5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: week[i] ? p.gold : Colors.white.withValues(alpha: 0.16),
                            border: i == week.length - 1 ? Border.all(color: p.gold.withValues(alpha: 0.7)) : null,
                          ),
                        ),
                    ]),
                  ],
                ]),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? p.gold : Colors.transparent,
                  border: Border.all(color: done ? p.gold : Colors.white.withValues(alpha: 0.35), width: 1.6),
                ),
                child: done ? Icon(Icons.check_rounded, size: 19, color: p.ink) : null,
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _habitRow(RajabHabit h, DateTime date, {bool dots = false}) {
    List<bool>? week;
    if (dots) {
      week = [for (var i = 6; i >= 0; i--) _store.isDone(DateTime(date.year, date.month, date.day - i), h.id)];
    }
    return _checkRow(
      icon: h.icon,
      title: rj(context, h.ar, h.en),
      done: _store.isDone(date, h.id),
      week: week,
      onTap: () {
        HapticFeedback.mediumImpact();
        _store.toggleDone(date, h.id);
      },
    );
  }

  Widget _goldButton(String label, VoidCallback onTap) {
    return RajabPressable(
      onTap: onTap,
      child: Container(
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [Color(0xFFFFF3CF), Color(0xFFF2D48A)]),
          boxShadow: [BoxShadow(color: p.gold.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
        ),
        child: Text(label, style: TextStyle(color: p.ink, fontWeight: FontWeight.w800, fontSize: 15)),
      ),
    );
  }

  // ------------------------------------------------------------------ 2) calendar
  Widget _calendar(SeasonInfo info) {
    final len = HijriCalendar.monthLength(info.hijriYear, 7);
    final now = _rajabToday(info);
    final total = _store.habits.length;
    Widget legendDot(double a) => Container(
          width: 14,
          height: 14,
          margin: const EdgeInsetsDirectional.only(end: 4),
          decoration: BoxDecoration(shape: BoxShape.circle, color: a == 0 ? Colors.white.withValues(alpha: 0.10) : p.gold.withValues(alpha: a)),
        );
    final small = TextStyle(color: p.mist.withValues(alpha: 0.65), fontSize: 11.5);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RajabSectionHeader(
          title: rj(context, 'تقويم رجب', 'Rajab calendar'),
          subtitle: rj(context, 'اضغط على أي يوم مضى لتسجّل ما فاتك.', 'Tap any past day to log what you missed.'),
          icon: Icons.calendar_month_rounded,
        ),
        const SizedBox(height: 14),
        RajabGlass(
          radius: 24,
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              LayoutBuilder(builder: (ctx, c) {
                const cols = 6;
                const gap = 8.0;
                final cell = (c.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [for (var d = 1; d <= len; d++) _dayCell(info, d, cell, now, total)],
                );
              }),
              const SizedBox(height: 14),
              Wrap(
                spacing: 14,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(rj(context, 'أقل', 'Less'), style: small),
                    const SizedBox(width: 6),
                    legendDot(0),
                    legendDot(0.3),
                    legendDot(0.6),
                    legendDot(0.9),
                    Text(rj(context, 'أكثر', 'More'), style: small),
                  ]),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.brightness_2_rounded, size: 12, color: p.gold),
                    const SizedBox(width: 4),
                    Text(rj(context, 'الأيام البيض', 'White Days'), style: small),
                  ]),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dayCell(SeasonInfo info, int d, double size, int now, int total) {
    final date = _rajabDate(info, d);
    final future = d > now;
    final isToday = d == now;
    final f = total == 0 ? 0.0 : (_store.doneCountOn(date) / total).clamp(0.0, 1.0);
    final white = d >= 13 && d <= 15;
    final fasted = white && _store.isFasted(date);
    final lit = f > 0.55;
    final fill = future ? Colors.white.withValues(alpha: 0.04) : (f == 0 ? Colors.white.withValues(alpha: 0.08) : p.gold.withValues(alpha: 0.22 + 0.68 * f));
    final numColor = lit ? p.ink : (future ? p.mist.withValues(alpha: 0.35) : p.mist);
    final moonColor = fasted ? (lit ? p.ink : p.gold) : (lit ? p.ink.withValues(alpha: 0.45) : p.mist.withValues(alpha: 0.38));
    return Semantics(
      button: !future,
      label: rj(context, 'اليوم ${rjN(context, d)} من رجب', 'Day $d of Rajab'),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: future ? null : () => _showDayEditor(info, d),
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            children: [
              Positioned.fill(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: fill,
                    border: Border.all(color: isToday ? p.gold : Colors.white.withValues(alpha: 0.07), width: isToday ? 2 : 1),
                    boxShadow: isToday ? [BoxShadow(color: p.gold.withValues(alpha: 0.35), blurRadius: 12)] : null,
                  ),
                ),
              ),
              Center(child: Text(rjN(context, d), style: TextStyle(color: numColor, fontWeight: FontWeight.w800, fontSize: 14))),
              if (white) PositionedDirectional(top: 3, end: 5, child: Icon(Icons.brightness_2_rounded, size: 10, color: moonColor)),
            ],
          ),
        ),
      ),
    );
  }

  void _showDayEditor(SeasonInfo info, int d) {
    final date = _rajabDate(info, d);
    final white = d >= 13 && d <= 15;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AnimatedBuilder(
        animation: _store,
        builder: (ctx, _) {
          final chosen = _store.habits;
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [p.indigo, p.ink]),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border.all(color: p.gold.withValues(alpha: 0.3)),
            ),
            padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + MediaQuery.paddingOf(ctx).bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: Container(width: 44, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)))),
                const SizedBox(height: 16),
                Text(rj(ctx, 'اليوم ${rjN(ctx, d)} من رجب', 'Day $d of Rajab'),
                    textAlign: TextAlign.center, style: TextStyle(color: p.gold, fontSize: 19, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text('${rjN(ctx, date.day)}/${rjN(ctx, date.month)}/${rjN(ctx, date.year)}',
                    textAlign: TextAlign.center, style: TextStyle(color: p.mist.withValues(alpha: 0.65), fontSize: 12.5)),
                const SizedBox(height: 16),
                if (chosen.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(rj(ctx, 'اختر عاداتك من شجرة موسمك أولًا، ثم سجّل أيامك هنا.', 'Pick your habits in the season tree first, then log your days here.'),
                        textAlign: TextAlign.center, style: TextStyle(color: p.mist.withValues(alpha: 0.8), height: 1.5)),
                  )
                else
                  for (final id in chosen) _habitRow(kRajabHabits.firstWhere((h) => h.id == id), date),
                if (white)
                  _checkRow(
                    icon: Icons.brightness_2_rounded,
                    title: rj(ctx, 'صمتُ هذا اليوم', 'I fasted this day'),
                    done: _store.isFasted(date),
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      _store.toggleFasted(date);
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ------------------------------------------------------------------ 3) white days
  Widget _whiteSection(SeasonInfo info) {
    final dates = _store.whiteDates(info);
    final count = _store.whiteFasted(info);
    const days = [13, 14, 15];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RajabSectionHeader(
          title: rj(context, 'تحدّي الأيام البيض', 'White Days challenge'),
          subtitle: rj(context, '«إذا صمتَ من الشهر ثلاثة أيام فصم ثلاث عشرة وأربع عشرة وخمس عشرة» — رواه الترمذي والنسائي.',
              '“If you fast three days of the month, fast the 13th, 14th and 15th.” — at-Tirmidhi, an-Nasa’i.'),
          icon: Icons.brightness_2_outlined,
        ),
        const SizedBox(height: 14),
        RajabGlass(
          radius: 24,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [for (var i = 0; i < 3; i++) _whiteDot(days[i], dates[i], info)],
              ),
              const SizedBox(height: 16),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: count == 3
                    ? Container(
                        key: const ValueKey('badge'),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [p.gold.withValues(alpha: 0.35), p.teal.withValues(alpha: 0.3)]),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: p.gold.withValues(alpha: 0.6)),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.workspace_premium_rounded, color: p.gold, size: 26),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(rj(context, 'أتممت الأيام البيض! تقبّل الله منك.', 'You completed the White Days! May Allah accept it.'),
                                style: TextStyle(color: p.mist, fontWeight: FontWeight.w800, fontSize: 13.5)),
                          ),
                        ]),
                      )
                    : Text(
                        key: const ValueKey('count'),
                        rj(context, 'صمتَ ${rjN(context, count)} من ٣', 'Fasted $count of 3'),
                        style: TextStyle(color: p.mist.withValues(alpha: 0.85), fontWeight: FontWeight.w700),
                      ),
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: Colors.white.withValues(alpha: 0.08)),
              const SizedBox(height: 12),
              _switchRow(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _switchRow() {
    return Row(children: [
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(rj(context, 'ذكّرني مساء الليلة التي قبلها', 'Remind me the evening before'), style: TextStyle(color: p.mist, fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 2),
          Text(rj(context, 'لتنوي الصيام من الليل، كل شهر هجري.', 'So you can make the intention at night, every Hijri month.'),
              style: TextStyle(color: p.mist.withValues(alpha: 0.65), fontSize: 12, height: 1.4)),
        ]),
      ),
      const SizedBox(width: 8),
      Switch(
        value: _store.whiteNotify,
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? p.ink : p.mist.withValues(alpha: 0.85)),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? p.gold : Colors.white.withValues(alpha: 0.14)),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        onChanged: (v) async {
          HapticFeedback.selectionClick();
          await _store.setWhiteNotify(v);
          NotificationCoordinator.instance.rescheduleAll();
        },
      ),
    ]);
  }

  Widget _whiteDot(int day, DateTime date, SeasonInfo info) {
    final done = _store.isFasted(date);
    final reachable = day <= info.hijriDay;
    final isToday = day == info.hijriDay;
    return Semantics(
      button: true,
      checked: done,
      label: rj(context, 'اليوم ${rjN(context, day)} من الشهر', 'Day $day of the month'),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (!reachable) {
            _toast(rj(context, 'لم يحن هذا اليوم بعد', 'This day has not come yet'));
            return;
          }
          HapticFeedback.mediumImpact();
          _store.toggleFasted(date);
        },
        child: Column(children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: done
                  ? const RadialGradient(colors: [Color(0xFFFFF3CF), Color(0xFFF2D48A)])
                  : RadialGradient(colors: [Colors.white.withValues(alpha: 0.10), Colors.white.withValues(alpha: 0.03)]),
              border: Border.all(color: isToday ? p.gold : Colors.white.withValues(alpha: 0.2), width: isToday ? 2 : 1),
              boxShadow: done ? [BoxShadow(color: p.gold.withValues(alpha: 0.5), blurRadius: 18)] : null,
            ),
            child: Center(
              child: done
                  ? Icon(Icons.check_rounded, color: p.ink, size: 32)
                  : Text(rjN(context, day), style: TextStyle(color: reachable ? p.mist : p.mist.withValues(alpha: 0.4), fontSize: 22, fontWeight: FontWeight.w800)),
            ),
          ),
          const SizedBox(height: 6),
          Row(mainAxisSize: MainAxisSize.min, children: [
            if (!reachable) ...[Icon(Icons.lock_outline_rounded, size: 11, color: p.mist.withValues(alpha: 0.5)), const SizedBox(width: 3)],
            Text('${rjN(context, date.day)}/${rjN(context, date.month)}', style: TextStyle(color: p.mist.withValues(alpha: 0.65), fontSize: 11.5)),
          ]),
        ]),
      ),
    );
  }

  // ------------------------------------------------------------------ 4) road
  Widget _roadSection(SeasonInfo info) {
    Widget stage(IconData ic, String title, String sub, bool on) => Expanded(
          child: Column(children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? p.gold.withValues(alpha: 0.18) : Colors.white.withValues(alpha: 0.05),
                border: Border.all(color: on ? p.gold.withValues(alpha: 0.6) : Colors.white.withValues(alpha: 0.10)),
              ),
              child: Icon(ic, size: 22, color: on ? p.gold : p.mist.withValues(alpha: 0.6)),
            ),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(color: on ? p.gold : p.mist, fontWeight: FontWeight.w800, fontSize: 13.5)),
            const SizedBox(height: 2),
            Text(sub, textAlign: TextAlign.center, style: TextStyle(color: p.mist.withValues(alpha: 0.7), fontSize: 11.5, height: 1.3)),
          ]),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RajabSectionHeader(title: rj(context, 'الطريق إلى رمضان', 'The road to Ramadan'), icon: Icons.route_rounded),
        const SizedBox(height: 14),
        RajabGlass(
          radius: 24,
          child: Column(children: [
            RoadToRamadan(info: info),
            const SizedBox(height: 14),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              stage(Icons.eco_rounded, rj(context, 'رجب', 'Rajab'), rj(context, 'ازرع عادة', 'Plant a habit'), true),
              stage(Icons.water_drop_rounded, rj(context, 'شعبان', 'Sha‘ban'), rj(context, 'اسقِها', 'Water it'), false),
              stage(Icons.nightlight_round, rj(context, 'رمضان', 'Ramadan'), rj(context, 'احصد', 'Harvest'), false),
            ]),
          ]),
        ),
      ],
    );
  }

  // ------------------------------------------------------------------ 5) stories
  List<_Story> _stories() => [
        _Story(
          Icons.nights_stay_rounded,
          p.indigo,
          rj(context, 'الإسراء والمعراج', 'The Night Journey'),
          rj(context, 'رحلة من المسجد الحرام إلى الأقصى ثم إلى السماوات العُلى', 'From al-Masjid al-Haram to al-Aqsa and beyond'),
          rj(
            context,
            '«سُبْحَانَ الَّذِي أَسْرَى بِعَبْدِهِ لَيْلًا مِنَ الْمَسْجِدِ الْحَرَامِ إِلَى الْمَسْجِدِ الْأَقْصَى…» (الإسراء: 1)\n\nأُسري بالنبي ﷺ من مكة إلى بيت المقدس، ثم عُرج به إلى السماوات العُلى، ورأى من آيات ربه الكبرى، وفُرضت عليه وعلى أمته الصلوات الخمس: خمسٌ في العمل وخمسون في الأجر.\n\nتنبيه: تاريخ الإسراء غير مقطوع به. اشتهر عند كثيرين أنه ليلة 27 رجب، لكن لا يصح تحديده بليلة معيّنة، ولا تُشرع له عبادة أو احتفال مخصوص. نتذكّره للعبرة، ونُحيي أثره بالمحافظة على الصلاة.',
            '“Glory be to the One Who took His servant by night from al-Masjid al-Haram to al-Masjid al-Aqsa…” (al-Isra 17:1)\n\nThe Prophet ﷺ was taken from Makkah to Jerusalem and then raised through the heavens. The five daily prayers were prescribed: five in number, fifty in reward.\n\nNote: the exact date is not established. Many people say the night of 27 Rajab, but no specific night can be confirmed and no special act of worship is prescribed for it. We remember it for the lesson, and honour it by guarding our prayers.',
          ),
        ),
        _Story(
          Icons.landscape_rounded,
          p.teal,
          rj(context, 'غزوة تبوك', 'The expedition of Tabuk'),
          rj(context, 'غزوة العسرة، رجب سنة ٩هـ', 'The “Hardship” expedition, Rajab 9 AH'),
          rj(
            context,
            'خرج النبي ﷺ سنة 9هـ إلى تبوك في شدة الحر وقلة الزاد، بجيش كبير يُقدَّر بنحو ثلاثين ألفًا، وتُذكر في رجب. ولم يقع قتال، وأقام ﷺ في تبوك نحو عشرين يومًا ثم عاد.\n\nجهّز عثمان بن عفان رضي الله عنه جيش العسرة، وتخلّف ثلاثة من الصحابة ثم صدقوا وتابوا فتاب الله عليهم، وفي قصتهم نزلت آيات من سورة التوبة. وأبرز ما فيها درس الصدق والتوبة.',
            'In 9 AH the Prophet ﷺ marched to Tabuk in scorching heat and scarcity, with an army of about thirty thousand; it is reported in Rajab. No fighting took place and he stayed about twenty days before returning.\n\nUthman ibn Affan (may Allah be pleased with him) equipped the army of hardship. Three Companions stayed behind, then were truthful and repented, and Allah accepted their repentance; verses of at-Tawbah were revealed about them. Its great lesson is honesty and repentance.',
          ),
        ),
        _Story(
          Icons.mosque_rounded,
          const Color(0xFF7A5A1F),
          rj(context, 'فتح بيت المقدس', 'The liberation of Jerusalem'),
          rj(context, '٢٧ رجب ٥٨٣هـ', '27 Rajab 583 AH'),
          rj(
            context,
            'بعد انتصاره في معركة حطين، دخل صلاح الدين الأيوبي القدس في 27 رجب 583هـ (أكتوبر 1187م)، فأعاد المدينة إلى المسلمين، وأمّن أهلها وحفظ حرماتهم.',
            'After his victory at Hattin, Salah ad-Din al-Ayyubi entered Jerusalem on 27 Rajab 583 AH (October 1187 CE), returning the city to the Muslims while granting its people safety.',
          ),
        ),
      ];

  Widget _storiesSection() {
    final items = _stories();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _pad(RajabSectionHeader(
          title: rj(context, 'قصص من رجب', 'Stories of Rajab'),
          subtitle: rj(context, 'ثلاث وقفات قصيرة مع تاريخ الشهر.', 'Three short stops in the history of the month.'),
          icon: Icons.auto_stories_rounded,
        )),
        const SizedBox(height: 14),
        SizedBox(
          height: 186,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => _storyCard(items[i]),
          ),
        ),
      ],
    );
  }

  Widget _storyCard(_Story s) {
    return Semantics(
      button: true,
      label: s.title,
      child: RajabPressable(
        onTap: () => _showStory(s),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            width: 254,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [s.accent.withValues(alpha: 0.65), p.ink.withValues(alpha: 0.95)]),
              border: Border.all(color: p.gold.withValues(alpha: 0.22)),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Stack(
              children: [
                PositionedDirectional(end: -18, bottom: -18, child: Icon(s.icon, size: 120, color: Colors.white.withValues(alpha: 0.07))),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: p.gold.withValues(alpha: 0.18), border: Border.all(color: p.gold.withValues(alpha: 0.4))),
                      child: Icon(s.icon, color: p.gold, size: 21),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(s.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: p.mist, fontWeight: FontWeight.w800, fontSize: 16.5)),
                      const SizedBox(height: 4),
                      Text(s.sub, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: p.mist.withValues(alpha: 0.75), fontSize: 12.5, height: 1.4)),
                    ]),
                    Row(children: [
                      Text(rj(context, 'اقرأ القصة', 'Read the story'), style: TextStyle(color: p.gold, fontWeight: FontWeight.w800, fontSize: 12.5)),
                      const SizedBox(width: 4),
                      Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: p.gold, size: 18),
                    ]),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showStory(_Story s) {
    final paras = s.body.split('\n\n');
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.66,
        minChildSize: 0.4,
        maxChildSize: 0.94,
        expand: false,
        builder: (_, sc) => Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [p.indigo, p.ink]),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: p.gold.withValues(alpha: 0.3)),
          ),
          child: ListView(
            controller: sc,
            padding: EdgeInsets.fromLTRB(22, 14, 22, 32 + MediaQuery.paddingOf(ctx).bottom),
            children: [
              Center(child: Container(width: 44, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: p.gold.withValues(alpha: 0.14), border: Border.all(color: p.gold.withValues(alpha: 0.4))),
                  child: Icon(s.icon, color: p.gold, size: 30),
                ),
              ),
              const SizedBox(height: 12),
              Center(child: Text(s.title, textAlign: TextAlign.center, style: TextStyle(color: p.gold, fontSize: 21, fontWeight: FontWeight.w800))),
              const SizedBox(height: 4),
              Center(child: Text(s.sub, textAlign: TextAlign.center, style: TextStyle(color: p.mist.withValues(alpha: 0.7), fontSize: 12.5))),
              const SizedBox(height: 22),
              for (final t in paras) _storyPara(t),
            ],
          ),
        ),
      ),
    );
  }

  Widget _storyPara(String t) {
    final isQuote = t.startsWith('«') || t.startsWith('“');
    final isNote = t.startsWith('تنبيه') || t.startsWith('Note');
    if (isQuote) {
      return Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.gold.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: p.gold.withValues(alpha: 0.3)),
        ),
        child: Text(t, style: TextStyle(color: p.gold, fontSize: 17, height: 1.9, fontWeight: FontWeight.w600, fontFamilyFallback: kRajabTitleFallback)),
      );
    }
    if (isNote) {
      return Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.info_outline_rounded, size: 18, color: p.mist.withValues(alpha: 0.7)),
          const SizedBox(width: 10),
          Expanded(child: Text(t, style: TextStyle(color: p.mist.withValues(alpha: 0.8), fontSize: 13.5, height: 1.7))),
        ]),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(t, style: TextStyle(color: p.mist, fontSize: 15.5, height: 1.85)),
    );
  }

  // ------------------------------------------------------------------ 6) quiz
  Widget _quizBanner() {
    return Semantics(
      button: true,
      label: rj(context, 'تحدّي رجب اليومي', 'Daily Rajab challenge'),
      child: RajabPressable(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SahabaQuizScreen())),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [p.teal.withValues(alpha: 0.5), p.indigo.withValues(alpha: 0.7)]),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: p.gold.withValues(alpha: 0.35)),
          ),
          child: Row(children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: p.gold.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: Icon(Icons.quiz_rounded, color: p.gold),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(rj(context, 'تحدّي رجب اليومي', 'Daily Rajab challenge'), style: TextStyle(color: p.mist, fontWeight: FontWeight.w800, fontSize: 15.5)),
                const SizedBox(height: 3),
                Text(rj(context, 'سؤال كل يوم عن الإسراء وتبوك والأشهر الحرم وفتح بيت المقدس.', 'A question a day about the Night Journey, Tabuk, the sacred months and Jerusalem.'),
                    style: TextStyle(color: p.mist.withValues(alpha: 0.78), fontSize: 12.5, height: 1.4)),
              ]),
            ),
            Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: p.gold),
          ]),
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ 7) honest note
  Widget _note() {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.info_outline_rounded, size: 18, color: p.mist.withValues(alpha: 0.6)),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          rj(
            context,
            'رجب من الأشهر الحُرم التي عظّمها الله (التوبة: 36). لم يثبت في فضل صيامه أو قيام لياليه حديثٌ صحيح بعينه، فهذه الرحلة عادات خير نتهيأ بها لرمضان، لا عبادات مخصوصة بالشهر.',
            'Rajab is one of the sacred months Allah honoured (at-Tawbah 36). No authentic hadith singles out fasting it or praying its nights, so this journey is about good habits that prepare us for Ramadan, not acts specific to the month.',
          ),
          style: TextStyle(color: p.mist.withValues(alpha: 0.62), fontSize: 12.5, height: 1.6),
        ),
      ),
    ]);
  }
}

class _Story {
  final IconData icon;
  final Color accent;
  final String title, sub, body;
  const _Story(this.icon, this.accent, this.title, this.sub, this.body);
}
