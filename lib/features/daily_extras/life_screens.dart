import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:boshra/core/utils/day_utils.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../tracker/data/hijri_calendar.dart';
import '../tracker/presentation/widgets/bushra_bird.dart';

// =============================================================================
//  Shared look & helpers (same night-green / gold language as the Market screen)
// =============================================================================

const _night = Color(0xFF07211D);
const _panel = Color(0xFF0F332D);
const _panelHi = Color(0xFF16453C);
const _gold = Color(0xFFE5C172);
const _mint = Color(0xFF7FD6B5);
const _rose = Color(0xFFF29BBE);
const _sky = Color(0xFF8EC5FF);

ThemeData _lifeTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: _gold, brightness: Brightness.dark).copyWith(surface: _panel),
      scaffoldBackgroundColor: _night,
    );

Widget _themed(Widget child) => Theme(data: _lifeTheme(), child: child);

String _grp(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}

String _id() => DateTime.now().microsecondsSinceEpoch.toString();

void _snack(BuildContext c, String m, {SnackBarAction? action}) {
  final sm = ScaffoldMessenger.of(c);
  sm.hideCurrentSnackBar();
  sm.showSnackBar(SnackBar(content: Text(m), behavior: SnackBarBehavior.floating, duration: const Duration(seconds: 3), action: action));
}

/// Animated count-up number (digits follow the app language).
Widget _count(BuildContext c, num v, {double size = 48, Color color = _gold}) => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: v.toDouble()),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (_, x, __) => Text(qNum(x.round(), c.isAr), style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: color, height: 1.05)),
    );

/// Scaffold with a softly twinkling night sky behind the content.
class _LifeScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final Widget? fab;
  final List<Widget>? actions;
  const _LifeScaffold({required this.title, required this.body, this.fab, this.actions});

  @override
  Widget build(BuildContext context) {
    return _themed(Scaffold(
      backgroundColor: _night,
      floatingActionButton: fab,
      appBar: AppBar(
        backgroundColor: _night,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(title, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold)),
        actions: actions,
      ),
      body: Stack(children: [
        const Positioned.fill(child: _Sky()),
        SafeArea(top: false, child: body),
      ]),
    ));
  }
}

class _Sky extends StatefulWidget {
  const _Sky();
  @override
  State<_Sky> createState() => _SkyState();
}

class _SkyState extends State<_Sky> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 9))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: CustomPaint(painter: _SkyPainter(_c)));
}

class _SkyPainter extends CustomPainter {
  final Animation<double> a;
  _SkyPainter(this.a) : super(repaint: a);

  static final List<List<double>> _stars = () {
    final r = Random(11);
    return List.generate(42, (_) => [r.nextDouble(), r.nextDouble(), 0.6 + r.nextDouble() * 1.3, r.nextDouble() * 6.28]);
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0C322B), _night]).createShader(rect),
    );
    for (final s in _stars) {
      final o = 0.2 + 0.6 * (0.5 + 0.5 * sin(a.value * 6.2832 * 2 + s[3]));
      canvas.drawCircle(Offset(s[0] * size.width, s[1] * size.height * 0.75), s[2], Paint()..color = Colors.white.withValues(alpha: o * 0.7));
    }
    final c = Offset(size.width * 0.86, 46);
    canvas.drawCircle(c, 40, Paint()..color = _gold.withValues(alpha: 0.10)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22));
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: 20)),
      Path()..addOval(Rect.fromCircle(center: c.translate(8, -5), radius: 17)),
    );
    canvas.drawPath(moon, Paint()..color = _gold.withValues(alpha: 0.8));
  }

  @override
  bool shouldRepaint(covariant _SkyPainter old) => false;
}

class _Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? color;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final bool glow;
  const _Panel({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 14),
    this.color,
    this.gradient,
    this.onTap,
    this.glow = false,
  });

  @override
  Widget build(BuildContext context) {
    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? _panel.withValues(alpha: 0.92)) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _gold.withValues(alpha: glow ? 0.7 : 0.28)),
        boxShadow: glow ? [BoxShadow(color: _gold.withValues(alpha: 0.18), blurRadius: 22)] : null,
      ),
      child: child,
    );
    return onTap == null ? box : GestureDetector(onTap: onTap, child: box);
  }
}

class _Title extends StatelessWidget {
  final String text;
  final String? sub;
  const _Title(this.text, {this.sub});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 6, 4, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(text, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold, fontSize: 17)),
          if (sub != null) Padding(padding: const EdgeInsets.only(top: 2), child: Text(sub!, style: const TextStyle(color: Colors.white54, fontSize: 12.5, height: 1.5))),
        ]),
      );
}

class _Ring extends StatelessWidget {
  final double value;
  final double size;
  final Widget child;
  const _Ring({required this.value, required this.child, this.size = 120});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (_, v, __) => SizedBox(width: size, height: size, child: CustomPaint(painter: _RingPainter(v), child: Center(child: child))),
      );
}

class _RingPainter extends CustomPainter {
  final double v;
  _RingPainter(this.v);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = (min(size.width, size.height) - 12) / 2;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(c, r, Paint()..style = PaintingStyle.stroke..strokeWidth = 10..color = Colors.white.withValues(alpha: 0.08));
    if (v <= 0) return;
    canvas.drawArc(
      rect,
      -pi / 2,
      2 * pi * v,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(startAngle: -pi / 2, endAngle: 3 * pi / 2, colors: [_mint, _gold]).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.v != v;
}

Widget _pill(String text, {bool on = false, Color? tint, VoidCallback? onTap}) {
  final c = tint ?? _gold;
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: on ? c.withValues(alpha: 0.22) : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: on ? c : Colors.white24),
      ),
      child: Text(text, style: TextStyle(color: on ? c : Colors.white70, fontSize: 13, fontWeight: on ? FontWeight.bold : FontWeight.normal)),
    ),
  );
}

// =============================================================================
//  1) رسالة لرمضان  →  نيّات رمضان (قائمة نقاط قابلة للإضافة والتعديل والتتبّع)
// =============================================================================

const _cats = [
  ('salah', '🕌', 'صلاة', 'Prayer'),
  ('quran', '📖', 'قرآن', 'Quran'),
  ('dua', '🤲', 'دعاء وذكر', 'Dua & dhikr'),
  ('sadaqa', '💝', 'صدقة وخير', 'Giving'),
  ('akhlaq', '🌿', 'أخلاق', 'Character'),
  ('habit', '⭐', 'عادة', 'Habit'),
];

(String, String, String, String) _cat(String k) => _cats.firstWhere((e) => e.$1 == k, orElse: () => _cats.last);

// cat | ar | en | daily
const List<(String, String, String, bool)> _suggest = [
  ('quran', 'أقرأ جزءًا من القرآن كل يوم', 'Read one juz of Quran daily', true),
  ('quran', 'أختم القرآن مرة على الأقل', 'Complete the Quran at least once', false),
  ('salah', 'أصلي الفجر في وقته', 'Pray Fajr on time', true),
  ('salah', 'أقوم من الليل ولو ركعتين', 'Pray at night, even two rak‘ahs', true),
  ('salah', 'أجتهد في العشر الأواخر', 'Strive in the last ten nights', false),
  ('dua', 'أدعو لوالديّ بعد كل صلاة', 'Make dua for my parents after each prayer', true),
  ('dua', 'أحافظ على أذكار الصباح والمساء', 'Keep my morning & evening adhkar', true),
  ('sadaqa', 'أتصدق كل يوم ولو بالقليل', 'Give something every day, however small', true),
  ('sadaqa', 'أُفطّر صائمًا مرة على الأقل', 'Feed a fasting person at least once', false),
  ('akhlaq', 'أحفظ لساني من الغيبة', 'Guard my tongue from backbiting', true),
  ('akhlaq', 'أصل رحمي وأسامح من أخطأ في حقي', 'Mend family ties and forgive', false),
  ('habit', 'أقلل وقت الجوال وأخصصه للعبادة', 'Cut screen time for worship', true),
];

// ar | en  (one small deed per Ramadan day)
const List<(String, String)> _tips = [
  ('اجلس بعد الفجر في ذكر ودعاء ولو لدقائق.', 'Sit after Fajr in dhikr and dua, even for a few minutes.'),
  ('اتصل بقريب لم تسأل عنه من مدة.', 'Call a relative you haven’t checked on in a while.'),
  ('تصدّق بمبلغ صغير الآن قبل أن تنشغل.', 'Give a small sadaqah right now, before you get busy.'),
  ('ادعُ عند فطرك؛ فللصائم عند فطره دعوة مستجابة.', 'Make dua at iftar; the fasting person has an accepted dua then.'),
  ('اكتب ثلاثة أشخاص وادعُ لهم بظهر الغيب.', 'Write down three people and pray for them in secret.'),
  ('اقرأ تفسير آية واحدة وتأمل معناها.', 'Read the tafsir of one ayah and reflect on it.'),
  ('اطلب السماح ممن أخطأت في حقه.', 'Ask forgiveness from someone you wronged.'),
  ('أغلق الإشعارات ساعة وتفرّغ للقرآن.', 'Silence notifications for an hour and give it to the Quran.'),
  ('صلِّ ركعتين في جوف الليل ولو قصيرتين.', 'Pray two short rak‘ahs in the depth of the night.'),
  ('ابتسم لمن تقابله اليوم؛ فالابتسامة صدقة.', 'Smile at everyone you meet today; a smile is charity.'),
  ('أكثر من: اللهم إنك عفوّ تحب العفو فاعفُ عني.', 'Repeat: “O Allah, You are Forgiving and love to forgive, so forgive me.”'),
  ('سامح أحدًا لوجه الله ولا تنتظر اعتذاره.', 'Forgive someone for Allah’s sake without waiting for an apology.'),
];

class _Intent {
  String id, text, cat;
  bool daily, sealed, done;
  Set<int> days;
  _Intent({required this.id, required this.text, this.cat = 'habit', this.daily = true, this.sealed = false, this.done = false, Set<int>? days}) : days = days ?? <int>{};

  Map<String, dynamic> toJson() => {'id': id, 't': text, 'c': cat, 'd': daily, 's': sealed, 'ok': done, 'days': days.toList()};

  factory _Intent.fromJson(Map<String, dynamic> m) => _Intent(
        id: m['id'] as String,
        text: m['t'] as String,
        cat: (m['c'] as String?) ?? 'habit',
        daily: (m['d'] as bool?) ?? true,
        sealed: (m['s'] as bool?) ?? false,
        done: (m['ok'] as bool?) ?? false,
        days: ((m['days'] as List?) ?? const []).map((e) => e as int).toSet(),
      );

  double get pct => daily ? (days.length / 30).clamp(0.0, 1.0) : (done ? 1.0 : 0.0);
}

enum _Ph { before, during, after }

class RamadanLetterScreen extends StatefulWidget {
  const RamadanLetterScreen({super.key});
  @override
  State<RamadanLetterScreen> createState() => _LetterState();
}

class _LetterState extends State<RamadanLetterScreen> {
  SharedPreferences? p;
  List<_Intent> items = [];
  List<Map<String, dynamic>> hist = [];
  int year = 0;
  int _celebratedDay = -1;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    var list = <_Intent>[];
    try {
      final raw = sp.getString('rl_items');
      if (raw != null) list = (jsonDecode(raw) as List).map((e) => _Intent.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } catch (_) {}
    // Migrate the old single sealed letter into one sealed intention.
    final legacy = sp.getString('rl_text');
    if (list.isEmpty && legacy != null && legacy.trim().isNotEmpty) {
      list = [_Intent(id: _id(), text: legacy.trim(), cat: 'habit', daily: false, sealed: true)];
    }
    var hs = <Map<String, dynamic>>[];
    try {
      final raw = sp.getString('rl_hist');
      if (raw != null) hs = (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (_) {}
    var y = sp.getInt('rl_year') ?? 0;
    if (y == 0) {
      final h = HijriCalendar.fromGregorian(DateTime.now());
      y = h.month <= 9 ? h.year : h.year + 1;
    }
    if (!mounted) return;
    setState(() {
      p = sp;
      items = list;
      hist = hs;
      year = y;
    });
    if (legacy != null) {
      await sp.remove('rl_text');
      await _save();
    }
  }

  Future<void> _save() async {
    final sp = p;
    if (sp == null) return;
    await sp.setString('rl_items', jsonEncode(items.map((e) => e.toJson()).toList()));
    await sp.setString('rl_hist', jsonEncode(hist));
    await sp.setInt('rl_year', year);
  }

  // ----------------------------------------------------------------- actions
  void _tick(_Intent it, int rd) {
    HapticFeedback.lightImpact();
    setState(() {
      if (it.daily) {
        it.days.contains(rd) ? it.days.remove(rd) : it.days.add(rd);
      } else {
        it.done = !it.done;
      }
    });
    _save();
    final all = items.isNotEmpty && items.every((e) => e.daily ? e.days.contains(rd) : e.done);
    if (all && _celebratedDay != rd) {
      _celebratedDay = rd;
      HapticFeedback.heavyImpact();
      _snack(context, AppLocalizations.of(context)!.lifeRamadanCompletedToday);
    }
  }

  void _remove(_Intent it) {
    final l10n = AppLocalizations.of(context)!;
    final i = items.indexOf(it);
    setState(() => items.remove(it));
    _save();
    _snack(
      context,
      l10n.lifeIntentionRemoved,
      action: SnackBarAction(
        label: l10n.lifeUndoAction,
        onPressed: () {
          setState(() => items.insert(min(i, items.length), it));
          _save();
        },
      ),
    );
  }

  void _quickAdd((String, String, String, bool) s) {
    HapticFeedback.selectionClick();
    setState(() => items.add(_Intent(id: _id(), text: context.qt(s.$2, s.$3), cat: s.$1, daily: s.$4)));
    _save();
  }

  Future<void> _seal() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => _themed(AlertDialog(
        title: Text(l10n.lifeSealTitle),
        content: Text(l10n.lifeSealBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.lifeNotYetBtn)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.lifeSealBtn)),
        ],
      )),
    );
    if (ok != true) return;
    HapticFeedback.mediumImpact();
    setState(() {
      for (final e in items) {
        e.sealed = true;
      }
    });
    _save();
  }

  double get _score => items.isEmpty ? 0 : items.map((e) => e.pct).reduce((a, b) => a + b) / items.length;

  Future<void> _rollOver() async {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final unfinished = items.where((e) => e.pct < 1).toList();
    final choice = await showDialog<int>(
      context: context,
      builder: (ctx) => _themed(AlertDialog(
        title: Text(l10n.lifeNextRamadanTitle),
        content: Text(l10n.lifeRollOverBody(qNum((_score * 100).round(), ar), qNum(unfinished.length, ar))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, 0), child: Text(l10n.lifeStartFreshBtn)),
          FilledButton(onPressed: () => Navigator.pop(ctx, 1), child: Text(l10n.lifeCarryOverBtn)),
        ],
      )),
    );
    if (choice == null) return;
    setState(() {
      hist.add({'y': year, 'p': (_score * 100).round(), 'n': items.length});
      items = choice == 1 ? unfinished.map((e) => _Intent(id: _id(), text: e.text, cat: e.cat, daily: e.daily)).toList() : [];
      year += 1;
    });
    _save();
  }

  Future<void> _openEditor({_Intent? it}) async {
    final ctl = TextEditingController(text: it?.text ?? '');
    var cat = it?.cat ?? 'quran';
    var daily = it?.daily ?? true;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _panel,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => _themed(StatefulBuilder(builder: (ctx, set) {
        void save() {
          final t = ctl.text.trim();
          if (t.isEmpty) return;
          Navigator.pop(ctx);
          setState(() {
            if (it != null) {
              it.text = t;
              it.cat = cat;
              it.daily = daily;
            } else {
              items.add(_Intent(id: _id(), text: t, cat: cat, daily: daily));
            }
          });
          _save();
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(ctx).viewInsets.bottom + 18),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(it == null ? AppLocalizations.of(context)!.lifeNewIntention : AppLocalizations.of(context)!.lifeEditIntention, style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                controller: ctl,
                autofocus: true,
                maxLength: 140,
                maxLines: 2,
                decoration: InputDecoration(border: const OutlineInputBorder(), hintText: AppLocalizations.of(context)!.lifeIntentionHint),
              ),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final c in _cats) _pill('${c.$2} ${context.qt(c.$3, c.$4)}', on: cat == c.$1, onTap: () => set(() => cat = c.$1)),
              ]),
              const SizedBox(height: 6),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: daily,
                onChanged: (v) => set(() => daily = v),
                title: Text(AppLocalizations.of(context)!.lifeTrackDailyTitle),
                subtitle: Text(daily ? AppLocalizations.of(context)!.lifeTrackDailySub : AppLocalizations.of(context)!.lifeOneTimeGoalSub),
              ),
              if (it == null) ...[
                const SizedBox(height: 4),
                Text(AppLocalizations.of(context)!.lifeQuickIdeas, style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                const SizedBox(height: 6),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final s in _suggest.take(6))
                    _pill(context.qt(s.$2, s.$3), onTap: () {
                      ctl.text = context.qt(s.$2, s.$3);
                      set(() {
                        cat = s.$1;
                        daily = s.$4;
                      });
                    }),
                ]),
              ],
              const SizedBox(height: 14),
              Row(children: [
                if (it != null)
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _remove(it);
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    label: Text(AppLocalizations.of(context)!.deleteAction, style: const TextStyle(color: Colors.redAccent)),
                  ),
                const Spacer(),
                FilledButton(onPressed: save, child: Text(AppLocalizations.of(context)!.save)),
              ]),
            ]),
          ),
        );
      })),
    );
  }

  // ------------------------------------------------------------------- build
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final title = l10n.lifeRamadanTitle;
    if (p == null) {
      return _LifeScaffold(title: title, body: const Center(child: CircularProgressIndicator()));
    }
    final h = HijriCalendar.fromGregorian(DateTime.now());
    final now = h.year * 100 + h.month;
    final ph = now >= year * 100 + 10 ? _Ph.after : (now >= year * 100 + 9 ? _Ph.during : _Ph.before);
    final rd = (h.year == year && h.month == 9) ? h.day.clamp(1, 30) : 0;
    final start = HijriCalendar.toGregorian(year, 9, 1);
    final left = max(0, DateUtils.dateOnly(start).difference(DateUtils.dateOnly(DateTime.now())).inDays);
    final have = items.map((e) => e.text).toSet();
    final ideas = _suggest.where((s) => !have.contains(ar ? s.$2 : s.$3)).take(6).toList();

    return _LifeScaffold(
      title: title,
      fab: ph == _Ph.after
          ? null
          : FloatingActionButton.extended(
              backgroundColor: _gold,
              foregroundColor: _night,
              onPressed: () => _openEditor(),
              icon: const Icon(Icons.add),
              label: Text(l10n.lifeNewIntention),
            ),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
        if (ph == _Ph.before) _heroBefore(context, left),
        if (ph == _Ph.during) ..._heroDuring(context, rd),
        if (ph == _Ph.after) _heroAfter(context),
        if (items.isEmpty && ph != _Ph.after)
          _Panel(
            child: Column(children: [
              const Text('🌙', style: TextStyle(fontSize: 44)),
              const SizedBox(height: 8),
              Text(l10n.lifeWriteFirstIntention, textAlign: TextAlign.center, style: const TextStyle(height: 1.7)),
            ]),
          ),
        for (final it in items) _tile(context, it, ph, rd),
        if (ph != _Ph.after && ideas.isNotEmpty) ...[
          _Title(l10n.lifeAddOneTap),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final s in ideas) _pill('＋ ${context.qt(s.$2, s.$3)}', onTap: () => _quickAdd(s)),
          ]),
        ],
        if (ph == _Ph.after) ..._afterList(context),
        if (hist.isNotEmpty) ..._history(context),
      ]),
    );
  }

  // ------------------------------------------------------------------- heroes
  Widget _heroBefore(BuildContext context, int left) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final unsealed = items.where((e) => !e.sealed).length;
    final sealed = items.length - unsealed;
    return _Panel(
      glow: true,
      gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4A3F), _panel]),
      child: Column(children: [
        Row(children: [
          const BushraBird(mood: BirdMood.waiting, size: 76),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.lifeUntilRamadan(qNum(year, ar)), style: const TextStyle(color: Colors.white70)),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                _count(context, left, size: 54),
                const SizedBox(width: 8),
                Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(l10n.lifeDaysWord, style: const TextStyle(fontSize: 18))),
              ]),
            ]),
          ),
        ]),
        const SizedBox(height: 8),
        Text(
          l10n.lifePrepareRamadanSub,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, height: 1.6),
        ),
        if (sealed > 0) ...[
          const SizedBox(height: 10),
          Text(l10n.lifeSealedWaiting(qNum(sealed, ar)), style: const TextStyle(color: _gold)),
        ],
        if (unsealed > 0) ...[
          const SizedBox(height: 10),
          FilledButton.tonalIcon(onPressed: _seal, icon: const Icon(Icons.lock_outline), label: Text(l10n.lifeSealWrittenBtn)),
        ],
      ]),
    );
  }

  List<Widget> _heroDuring(BuildContext context, int rd) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final total = items.length;
    final today = items.where((e) => e.daily ? e.days.contains(rd) : e.done).length;
    final tip = _tips[(rd - 1) % _tips.length];
    return [
      _Panel(
        glow: today == total && total > 0,
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4A3F), _panel]),
        child: Row(children: [
          _Ring(
            value: total == 0 ? 0 : today / total,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('${qNum(today, ar)}/${qNum(total, ar)}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _gold)),
              Text(l10n.todayLabel, style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ]),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.lifeRamadanKareem, style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(l10n.lifeDayOf30(qNum(rd, ar)), style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: rd / 30, minHeight: 6, backgroundColor: Colors.white12, color: _mint)),
            ]),
          ),
        ]),
      ),
      if (rd >= 21)
        _Panel(
          color: const Color(0xFF3B3216),
          child: Text(l10n.lifeLastTenBanner, style: const TextStyle(height: 1.6)),
        ),
      _Panel(
        color: _panelHi,
        child: Row(children: [
          const Text('💡', style: TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.lifeSmallDeedToday, style: const TextStyle(color: _gold, fontSize: 12.5)),
              const SizedBox(height: 2),
              Text(context.qt(tip.$1, tip.$2), style: const TextStyle(height: 1.6)),
            ]),
          ),
        ]),
      ),
    ];
  }

  Widget _heroAfter(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pct = (_score * 100).round();
    final msg = pct >= 80
        ? l10n.lifeAfterMsgGreat
        : pct >= 50
            ? l10n.lifeAfterMsgGood
            : l10n.lifeAfterMsgGentle;
    return _Panel(
      glow: true,
      child: Column(children: [
        Text(l10n.lifeEidMubarakHeading, style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        _Ring(value: _score, size: 140, child: Text('${qNum(pct, context.isAr)}${context.isAr ? '٪' : '%'}', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: _gold))),
        const SizedBox(height: 12),
        Text(msg, textAlign: TextAlign.center, style: const TextStyle(height: 1.7)),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: _rollOver, icon: const Icon(Icons.nights_stay_outlined), label: Text(l10n.lifeWriteNextRamadan)),
      ]),
    );
  }

  List<Widget> _afterList(BuildContext context) => [
        if (items.isEmpty)
          _Panel(child: Text(AppLocalizations.of(context)!.lifeNoIntentionsThisYear, textAlign: TextAlign.center)),
      ];

  List<Widget> _history(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    return [
      _Title(l10n.lifePastRamadans),
      for (final e in hist.reversed.take(5))
        _Panel(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(children: [
            Text('🌙 ${qNum(e['y'], ar)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            Text(l10n.lifeIntentionsCount(qNum(e['n'], ar)), style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
            const SizedBox(width: 12),
            Text('${qNum(e['p'], ar)}${ar ? '٪' : '%'}', style: const TextStyle(color: _gold, fontWeight: FontWeight.bold)),
          ]),
        ),
    ];
  }

  // -------------------------------------------------------------------- tile
  Widget _tile(BuildContext context, _Intent it, _Ph ph, int rd) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final c = _cat(it.cat);
    final locked = it.sealed && ph == _Ph.before;
    final doneToday = it.daily ? it.days.contains(rd) : it.done;
    final during = ph == _Ph.during;

    final card = _Panel(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      color: during && doneToday ? const Color(0xFF14503F) : null,
      onTap: locked || ph == _Ph.after ? null : () => _openEditor(it: it),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.07), shape: BoxShape.circle),
          child: Text(locked ? '🔒' : c.$2, style: const TextStyle(fontSize: 22)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              locked ? l10n.lifeSealedIntention : it.text,
              style: TextStyle(fontSize: 16, height: 1.5, color: locked ? Colors.white54 : null, decoration: during && doneToday ? TextDecoration.lineThrough : null),
            ),
            const SizedBox(height: 4),
            Text('${ar ? c.$3 : c.$4} · ${it.daily ? l10n.lifeDailyFreq : l10n.lifeOnceFreq}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
            if (during && it.daily) Padding(padding: const EdgeInsets.only(top: 8), child: _Dots(days: it.days, today: rd)),
            if (ph == _Ph.after)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: it.pct, minHeight: 6, backgroundColor: Colors.white12, color: it.pct >= 1 ? _gold : _mint)),
              ),
          ]),
        ),
        if (during)
          GestureDetector(
            onTap: () => _tick(it, rd),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              width: 42,
              height: 42,
              margin: const EdgeInsetsDirectional.only(start: 8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: doneToday ? _gold : Colors.transparent,
                border: Border.all(color: doneToday ? _gold : Colors.white38, width: 2),
              ),
              child: Icon(Icons.check, color: doneToday ? _night : Colors.white24),
            ),
          ),
        if (ph == _Ph.after)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, top: 2),
            child: Text(it.daily ? '${qNum(it.days.length, ar)}/${qNum(30, ar)}' : (it.done ? '✅' : '—'), style: const TextStyle(color: _gold, fontWeight: FontWeight.bold)),
          ),
      ]),
    );

    if (locked || ph == _Ph.after) return card;
    return Dismissible(
      key: ValueKey(it.id),
      direction: DismissDirection.horizontal,
      background: _dismissBg(Alignment.centerLeft),
      secondaryBackground: _dismissBg(Alignment.centerRight),
      onDismissed: (_) => _remove(it),
      child: card,
    );
  }

  Widget _dismissBg(Alignment a) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 22),
        alignment: a,
        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(22)),
        child: const Icon(Icons.delete_outline),
      );
}

/// 30 small dots: ticked days are filled, today is outlined in gold.
class _Dots extends StatelessWidget {
  final Set<int> days;
  final int today;
  const _Dots({required this.days, required this.today});

  @override
  Widget build(BuildContext context) => Wrap(spacing: 4, runSpacing: 4, children: [
        for (var d = 1; d <= 30; d++)
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: days.contains(d) ? _mint : Colors.white.withValues(alpha: d > today ? 0.06 : 0.14),
              border: d == today ? Border.all(color: _gold, width: 1.5) : null,
            ),
          ),
      ]);
}

// =============================================================================
//  2) في سنّك — لكل عمر محطة من سِيَر الصحابة والصحابيات والعلماء والقادة
// =============================================================================

// p = النبي ﷺ | s = صحابي | w = صحابية | k = علماء وقادة
const _acat = <String, (String, String, String, Color)>{
  'p': ('🌙', 'النبي ﷺ', 'The Prophet ﷺ', _gold),
  's': ('🛡️', 'صحابي', 'Companion', _mint),
  'w': ('🌸', 'صحابية', 'Female companion', _rose),
  'k': ('📚', 'علماء وقادة', 'Scholars & leaders', _sky),
};

// age | cat | ar | en   (الأعمار تقريبية، وفي بعضها خلاف بين أهل السير)
const List<(int, String, String, String)> _stories = [
  (5, 's', 'محمود بن الربيع عقل مجّة مجّها النبي ﷺ في وجهه وهو ابن خمس سنين، وحفظها وحدّث بها طول عمره.', 'Mahmud ibn al-Rabi‘ remembered, at five, a mouthful of water the Prophet ﷺ sprinkled on his face, and narrated it for life.'),
  (7, 'k', 'الإمام الشافعي حفظ القرآن الكريم وهو ابن سبع سنين.', 'Imam al-Shafi‘i memorized the entire Quran at seven.'),
  (7, 's', 'عبد الله بن الزبير بايع النبي ﷺ وهو صبي في نحو السابعة.', 'Abdullah ibn al-Zubayr pledged allegiance to the Prophet ﷺ as a boy of about seven.'),
  (8, 's', 'الحسن بن علي وعى عن النبي ﷺ: «دع ما يريبك إلى ما لا يريبك» وهو ابن نحو ثماني سنين.', 'Al-Hasan ibn Ali, at about eight, memorized from the Prophet ﷺ: “Leave what makes you doubt for what does not.”'),
  (10, 's', 'علي بن أبي طالب أسلم وهو صبي في نحو العاشرة.', 'Ali ibn Abi Talib accepted Islam as a boy of about ten.'),
  (10, 's', 'أنس بن مالك بدأ يخدم النبي ﷺ وهو في نحو العاشرة، وخدمه عشر سنين.', 'Anas ibn Malik began serving the Prophet ﷺ at about ten, and served him for ten years.'),
  (10, 'k', 'الشافعي حفظ «الموطأ» عن ظهر قلب وهو ابن عشر.', 'Al-Shafi‘i memorized al-Muwatta’ by heart at ten.'),
  (10, 'k', 'ابن سينا حفظ القرآن وهو ابن عشر سنين.', 'Ibn Sina memorized the Quran at ten.'),
  (10, 'k', 'الإمام البخاري أُلهم حفظ الحديث وهو دون العاشرة، ثم صار أمير المؤمنين في الحديث.', 'Imam al-Bukhari began memorizing hadith before ten and became the “Commander of the Believers in Hadith.”'),
  (11, 's', 'زيد بن ثابت قدِم به أهله إلى النبي ﷺ وهو ابن إحدى عشرة وقد حفظ سورًا من القرآن.', 'Zayd ibn Thabit was brought to the Prophet ﷺ at eleven, having already memorized many surahs.'),
  (12, 's', 'ابن عباس بات عند خالته ميمونة وهو غلام ليتعلم صلاة النبي ﷺ بالليل.', 'As a boy, Ibn Abbas stayed at his aunt Maymunah’s home to learn the Prophet’s ﷺ night prayer.'),
  (13, 's', 'ابن عباس دعا له النبي ﷺ: «اللهم فقّهه في الدين» فصار حبر الأمة وترجمان القرآن.', 'The Prophet ﷺ prayed for Ibn Abbas, “O Allah, give him understanding of the religion,” and he became the scholar of the Ummah.'),
  (13, 'k', 'الشافعي رحل إلى المدينة ليتتلمذ على الإمام مالك في نحو الثالثة عشرة.', 'Al-Shafi‘i traveled to Madinah around thirteen to study under Imam Malik.'),
  (14, 's', 'ابن عمر رُدّ يوم أحد لصغر سنه وهو ابن أربع عشرة، ولم يضعف عزمه.', 'Ibn Umar was turned back at Uhud for being fourteen, yet his resolve did not weaken.'),
  (15, 's', 'ابن عمر أُجيز للقتال يوم الخندق وهو ابن خمس عشرة.', 'Ibn Umar was permitted to join at the Trench at fifteen.'),
  (15, 's', 'رافع بن خديج وسمرة بن جندب أُجيزا يوم أحد على صغرهما لمهارتهما.', 'Rafi‘ ibn Khadij and Samurah ibn Jundub were allowed at Uhud despite their age, thanks to their skills.'),
  (15, 'k', 'الشافعي أُذن له شيخه بالفتوى وهو ابن خمس عشرة.', 'Al-Shafi‘i was authorized by his teacher to issue fatwas at fifteen.'),
  (16, 's', 'عمير بن أبي وقاص بكى ليُؤذن له في بدر فأُذن له واستُشهد وهو ابن ست عشرة.', 'Umayr ibn Abi Waqqas wept to be allowed at Badr, joined, and fell a martyr at sixteen.'),
  (16, 's', 'الزبير بن العوام أسلم وهو في نحو السادسة عشرة، وكان أول من سلّ سيفًا في سبيل الله.', 'Al-Zubayr ibn al-‘Awwam accepted Islam at about sixteen and was the first to draw a sword for Allah.'),
  (16, 'k', 'البخاري حفظ كتب ابن المبارك ووكيع وهو ابن ست عشرة ثم رحل للحج.', 'Al-Bukhari memorized the books of Ibn al-Mubarak and Waki‘ at sixteen, then left for Hajj and study.'),
  (16, 'k', 'الإمام أحمد بدأ طلب الحديث في نحو السادسة عشرة.', 'Imam Ahmad began seeking hadith at about sixteen.'),
  (16, 'k', 'ابن سينا أصبح يعالج المرضى طبيبًا وهو في نحو السادسة عشرة.', 'Ibn Sina was treating patients as a physician at about sixteen.'),
  (17, 's', 'سعد بن أبي وقاص أسلم وهو في السابعة عشرة، من السابقين الأولين.', 'Sa‘d ibn Abi Waqqas accepted Islam at seventeen, among the earliest believers.'),
  (17, 'k', 'محمد بن القاسم فتح السند وهو في نحو السابعة عشرة.', 'Muhammad ibn al-Qasim led the conquest of Sindh at about seventeen.'),
  (18, 's', 'أسامة بن زيد أمّره النبي ﷺ على جيش فيه كبار الصحابة.', 'Usamah ibn Zayd was appointed by the Prophet ﷺ to lead an army that included senior Companions.'),
  (18, 'w', 'عائشة رضي الله عنها كانت في نحو الثامنة عشرة عند وفاة النبي ﷺ ثم صارت من أعلم الأمة.', 'Aisha was about eighteen when the Prophet ﷺ passed away, and became one of the most learned in the Ummah.'),
  (18, 'k', 'البخاري بدأ تصنيف «قضايا الصحابة والتابعين» وهو في الثامنة عشرة.', 'Al-Bukhari began writing “Qadaya al-Sahabah wa-l-Tabi‘in” at eighteen.'),
  (19, 'k', 'ابن تيمية بدأ يُفتي ويُدرّس وهو في نحو التاسعة عشرة.', 'Ibn Taymiyyah began issuing fatwas and teaching at about nineteen.'),
  (19, 'k', 'الإمام النووي قدِم دمشق لطلب العلم في نحو التاسعة عشرة.', 'Imam al-Nawawi arrived in Damascus to seek knowledge at about nineteen.'),
  (20, 's', 'عتّاب بن أسيد ولّاه النبي ﷺ مكة بعد الفتح وهو في نحو العشرين.', 'Attab ibn Asid was appointed by the Prophet ﷺ over Makkah after the conquest, at about twenty.'),
  (21, 'k', 'محمد الفاتح فتح القسطنطينية وهو في الحادية والعشرين.', 'Muhammad al-Fatih conquered Constantinople at twenty-one.'),
  (21, 'k', 'ابن تيمية تولّى كرسي التدريس بعد أبيه وهو في الحادية والعشرين.', 'Ibn Taymiyyah took over his father’s teaching chair at twenty-one.'),
  (22, 's', 'زيد بن ثابت كلّفه أبو بكر بجمع القرآن: «إنك رجل شاب عاقل لا نتّهمك».', 'Zayd ibn Thabit was entrusted by Abu Bakr to compile the Quran: “You are a young, wise man; we do not doubt you.”'),
  (23, 's', 'علي بن أبي طالب نام في فراش النبي ﷺ ليلة الهجرة وهو في نحو الثالثة والعشرين.', 'Ali ibn Abi Talib slept in the Prophet’s ﷺ bed on the night of the Hijrah, at about twenty-three.'),
  (25, 'p', 'النبي ﷺ تزوّج خديجة وهو ابن خمس وعشرين، وقد عُرف بين قومه بالصادق الأمين.', 'The Prophet ﷺ married Khadijah at twenty-five, already known among his people as the Truthful, the Trustworthy.'),
  (27, 's', 'عمر بن الخطاب أسلم في نحو هذه السن فأعزّ الله به الإسلام.', 'Umar ibn al-Khattab accepted Islam at around this age, and Allah strengthened Islam through him.'),
  (27, 'w', 'أسماء بنت أبي بكر حملت الزاد للنبي ﷺ وأبيها في غار ثور، فسُمّيت ذات النطاقين.', 'Asma bint Abi Bakr carried provisions to the Prophet ﷺ and her father in the cave of Thawr, earning the title “She of the Two Belts.”'),
  (30, 's', 'جعفر بن أبي طالب خاطب النجاشي باسم المهاجرين بحكمة وثبات في نحو الثلاثين.', 'Ja‘far ibn Abi Talib addressed the Negus on behalf of the emigrants with wisdom and poise, around thirty.'),
  (30, 's', 'أبو هريرة أسلم في نحو الثلاثين وصار أكثر الصحابة رواية للحديث.', 'Abu Hurayrah accepted Islam around thirty and became the most prolific narrator among the Companions.'),
  (34, 's', 'عثمان بن عفان أسلم في نحو هذه السن وأنفق ماله في سبيل الله.', 'Uthman ibn Affan accepted Islam at around this age and spent his wealth for Allah’s cause.'),
  (35, 'p', 'النبي ﷺ حكّم قريشًا بحكمته في وضع الحجر الأسود وهو ابن خمس وثلاثين.', 'At thirty-five, the Prophet ﷺ settled the Quraysh dispute over placing the Black Stone with his wisdom.'),
  (38, 's', 'أبو بكر الصديق أسلم في نحو هذه السن وكان أول من آمن من الرجال الأحرار.', 'Abu Bakr al-Siddiq accepted Islam at around this age, the first free man to believe.'),
  (38, 's', 'خالد بن الوليد أسلم في أواخر الثلاثينات فصار سيف الله المسلول.', 'Khalid ibn al-Walid accepted Islam in his late thirties and became the “Drawn Sword of Allah.”'),
  (40, 'p', 'النبي ﷺ نزل عليه الوحي وهو ابن أربعين سنة.', 'Revelation came to the Prophet ﷺ when he was forty.'),
  (40, 'w', 'خديجة رضي الله عنها آمنت بالنبي ﷺ أول الناس وثبّتته، وكانت في نحو الأربعين على أشهر الأقوال.', 'Khadijah believed first and steadied the Prophet ﷺ, around forty by the most common account.'),
  (50, 's', 'عمر بن الخطاب تولّى الخلافة في نحو الخمسين وفُتحت في عهده الشام والعراق ومصر.', 'Umar ibn al-Khattab became caliph at about fifty; Syria, Iraq and Egypt were opened in his reign.'),
  (50, 'k', 'صلاح الدين الأيوبي حرّر بيت المقدس وهو في نحو الخمسين.', 'Salah al-Din al-Ayyubi liberated Jerusalem at about fifty.'),
  (53, 'p', 'النبي ﷺ هاجر إلى المدينة وهو في نحو الثالثة والخمسين وأسّس فيها دولة العدل.', 'The Prophet ﷺ migrated to Madinah at about fifty-three and founded a state of justice.'),
  (57, 's', 'علي بن أبي طالب تولّى الخلافة في نحو السابعة والخمسين.', 'Ali ibn Abi Talib became caliph at about fifty-seven.'),
  (60, 's', 'عمرو بن العاص فتح مصر في نحو الستين.', 'Amr ibn al-As conquered Egypt at about sixty.'),
  (61, 's', 'أبو بكر الصديق تولّى الخلافة في نحو الحادية والستين وحفظ الدولة في حروب الردة.', 'Abu Bakr became caliph at about sixty-one and preserved the state through the Ridda wars.'),
  (63, 'p', 'النبي ﷺ وأبو بكر وعمر رضي الله عنهما توفّوا في نحو هذه السن، وملؤوا أعمارهم بالأثر.', 'The Prophet ﷺ, Abu Bakr and Umar all passed away at about this age, having filled their lives with impact.'),
  (68, 's', 'عثمان بن عفان تولّى الخلافة في نحو الثامنة والستين وجمع الناس على مصحف واحد.', 'Uthman ibn Affan became caliph at about sixty-eight and united the Muslims on one mushaf.'),
  (80, 's', 'أبو أيوب الأنصاري خرج غازيًا إلى القسطنطينية وهو شيخ كبير، فمات ودُفن عند أسوارها.', 'Abu Ayyub al-Ansari set out to fight at Constantinople as a very old man, and was buried by its walls.'),
  (99, 's', 'أنس بن مالك عاش نحو مئة سنة ببركة دعوة النبي ﷺ له، وبقي يروي العلم إلى آخر عمره.', 'Anas ibn Malik lived nearly a hundred years through the Prophet’s ﷺ dua, narrating knowledge to the end.'),
];

class YourAgeScreen extends StatefulWidget {
  const YourAgeScreen({super.key});
  @override
  State<YourAgeScreen> createState() => _AgeState();
}

class _AgeState extends State<YourAgeScreen> {
  SharedPreferences? p;
  DateTime? birth;
  int sel = 10;
  String filter = 'all';
  Set<String> favs = {};
  String goal = '';
  int goalAge = 0;
  int _chirp = 0;

  String _sk((int, String, String, String) e) => '${e.$1}|${e.$3.substring(0, min(14, e.$3.length))}';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((sp) {
      if (!mounted) return;
      final b = DateTime.tryParse(sp.getString('age_birth') ?? '');
      setState(() {
        p = sp;
        birth = b;
        favs = (sp.getStringList('age_favs') ?? const <String>[]).toSet();
        goal = sp.getString('age_goal') ?? '';
        goalAge = sp.getInt('age_goal_for') ?? 0;
        final a = _age(b);
        if (a != null) sel = a.clamp(1, 100);
      });
    });
  }

  int? _age(DateTime? b) {
    if (b == null) return null;
    final n = DateTime.now();
    return n.year - b.year - ((n.month < b.month || (n.month == b.month && n.day < b.day)) ? 1 : 0);
  }

  Future<void> _pick() async {
    final d = await showDatePicker(
      context: context,
      initialDate: birth ?? DateTime(2000),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
      builder: (ctx, child) => _themed(child!),
    );
    if (d == null) return;
    await (await SharedPreferences.getInstance()).setString('age_birth', d.toIso8601String());
    if (!mounted) return;
    setState(() {
      birth = d;
      sel = (_age(d) ?? 10).clamp(1, 100);
    });
  }

  void _fav(String k) {
    HapticFeedback.selectionClick();
    setState(() => favs.contains(k) ? favs.remove(k) : favs.add(k));
    p?.setStringList('age_favs', favs.toList());
  }

  Future<void> _editGoal(int age) async {
    final l10n = AppLocalizations.of(context)!;
    final ctl = TextEditingController(text: goalAge == age ? goal : '');
    await showDialog<void>(
      context: context,
      builder: (ctx) => _themed(AlertDialog(
        title: Text(l10n.lifeGoalAtAge(qNum(age, context.isAr))),
        content: TextField(controller: ctl, maxLength: 120, maxLines: 3, autofocus: true, decoration: InputDecoration(border: const OutlineInputBorder(), hintText: l10n.lifeGoalYearHint)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () {
              final t = ctl.text.trim();
              Navigator.pop(ctx);
              setState(() {
                goal = t;
                goalAge = age;
              });
              p?.setString('age_goal', t);
              p?.setInt('age_goal_for', age);
            },
            child: Text(l10n.save),
          ),
        ],
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = l10n.lifeYourAgeTitle;
    final age = _age(birth);
    final all = _stories;
    final pool = age == null ? all : all.where((e) => e.$1 <= age).toList();
    final hero = pool.isEmpty ? null : pool[DayUtils.dayNumber() % pool.length];

    return _LifeScaffold(
      title: title,
      actions: [IconButton(tooltip: l10n.lifeChangeBirthDate, icon: const Icon(Icons.cake_outlined, color: _gold), onPressed: _pick)],
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 40), children: [
              _hero(context, age),
              if (hero != null) _roleModel(context, hero),
              _Title(l10n.lifeGridTitle, sub: l10n.lifeGridSub),
              _grid(context, age),
              _filters(context),
              _stage(context, age),
              if (age != null) ..._ahead(context, age),
              if (age != null) _goalCard(context, age),
              if (age != null && age >= 40)
                _Panel(
                  glow: true,
                  child: Column(children: [
                    Text(l10n.lifeDuaFortyTitle, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('﴿رَبِّ أَوْزِعْنِي أَنْ أَشْكُرَ نِعْمَتَكَ الَّتِي أَنْعَمْتَ عَلَيَّ وَعَلَىٰ وَالِدَيَّ وَأَنْ أَعْمَلَ صَالِحًا تَرْضَاهُ﴾', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, height: 1.9)),
                  ]),
                ),
              _Panel(
                color: _panelHi,
                child: Column(children: [
                  Text(l10n.lifeHadithLifespan, textAlign: TextAlign.center, style: const TextStyle(height: 1.7)),
                  const SizedBox(height: 8),
                  Text(l10n.lifeAgesApproxNote, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                ]),
              ),
            ]),
    );
  }

  // ------------------------------------------------------------------ hero
  Widget _hero(BuildContext context, int? age) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    if (birth == null || age == null) {
      return _Panel(
        glow: true,
        child: Column(children: [
          const BushraBird(mood: BirdMood.listening, size: 84),
          const SizedBox(height: 8),
          Text(l10n.lifeAgeIntro, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.6)),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: _pick, icon: const Icon(Icons.cake_outlined), label: Text(l10n.lifePickBirthDate)),
        ]),
      );
    }
    final today = DateUtils.dateOnly(DateTime.now());
    final days = today.difference(DateUtils.dateOnly(birth!)).inDays;
    var nb = DateTime(today.year, birth!.month, birth!.day);
    if (nb.isBefore(today)) nb = DateTime(today.year + 1, birth!.month, birth!.day);
    final toBirthday = nb.difference(today).inDays;
    final chirps = [l10n.lifeChirp1, l10n.lifeChirp2, l10n.lifeChirp3];
    return _Panel(
      glow: toBirthday == 0,
      gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4A3F), _panel]),
      child: Column(children: [
        if (toBirthday == 0)
          Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(l10n.lifeHappyBirthday, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold))),
        Row(children: [
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _chirp++);
            },
            child: BushraBird(mood: toBirthday == 0 ? BirdMood.happy : BirdMood.singing, size: 80),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.lifeYouAreLabel, style: const TextStyle(color: Colors.white70)),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                _count(context, age, size: 64),
                const SizedBox(width: 8),
                Padding(padding: const EdgeInsets.only(bottom: 10), child: Text(l10n.lifeYearsUnit, style: const TextStyle(fontSize: 17))),
              ]),
            ]),
          ),
        ]),
        const SizedBox(height: 8),
        AnimatedSwitcher(duration: const Duration(milliseconds: 300), child: Text(chirps[_chirp % chirps.length], key: ValueKey(_chirp), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, height: 1.6))),
        const SizedBox(height: 12),
        Row(children: [
          _stat('🗓️', qNum(_grp(days), ar), l10n.lifeDaysLived),
          _stat('🕌', qNum(_grp(days * 5), ar), l10n.lifePrayersPassed),
          _stat('🌙', qNum(max(0, days ~/ 354), ar), l10n.lifeRamadansPassed),
        ]),
        if (toBirthday > 0) ...[
          const SizedBox(height: 10),
          Text(l10n.lifeDaysToBirthday(qNum(toBirthday, ar)), style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
        ],
      ]),
    );
  }

  Widget _stat(String emoji, String value, String label) => Expanded(
        child: Column(children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 11.5)),
        ]),
      );

  // ------------------------------------------------------------ role model
  Widget _roleModel(BuildContext context, (int, String, String, String) e) {
    final l10n = AppLocalizations.of(context)!;
    final m = _acat[e.$2]!;
    return _Panel(
      color: _panelHi,
      onTap: () => setState(() {
        sel = e.$1;
        filter = 'all';
      }),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(m.$1, style: const TextStyle(fontSize: 30)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.lifeRoleModelOfDay(qNum(e.$1, context.isAr)), style: TextStyle(color: m.$4, fontSize: 12.5, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(context.qt(e.$3, e.$4), style: const TextStyle(height: 1.7)),
          ]),
        ),
      ]),
    );
  }

  // ------------------------------------------------------------------ grid
  Widget _grid(BuildContext context, int? age) {
    final total = (age != null && age > 70) ? 100 : 70;
    final has = {for (final e in _stories) e.$1};
    return _Panel(
      padding: const EdgeInsets.all(12),
      child: GridView.count(
        crossAxisCount: 10,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 5,
        crossAxisSpacing: 5,
        children: [
          for (var a = 1; a <= total; a++)
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  sel = a;
                  if (filter == 'fav') filter = 'all';
                });
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: a == age ? _gold : (age != null && a < age ? _mint.withValues(alpha: 0.28) : Colors.transparent),
                  border: Border.all(color: a == sel ? Colors.white : (has.contains(a) ? _gold.withValues(alpha: 0.85) : Colors.white24), width: a == sel ? 2 : 1),
                  boxShadow: a == age ? [BoxShadow(color: _gold.withValues(alpha: 0.5), blurRadius: 8)] : null,
                ),
                child: FittedBox(child: Padding(padding: const EdgeInsets.all(3), child: Text('$a', style: TextStyle(fontSize: 11, color: a == age ? _night : Colors.white70, fontWeight: has.contains(a) ? FontWeight.bold : FontWeight.normal)))),
              ),
            ),
        ],
      ),
    );
  }

  Widget _filters(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          _pill(l10n.radioFilterAll, on: filter == 'all', onTap: () => setState(() => filter = 'all')),
          for (final k in _acat.keys) ...[
            const SizedBox(width: 8),
            _pill('${_acat[k]!.$1} ${ar ? _acat[k]!.$2 : _acat[k]!.$3}', on: filter == k, tint: _acat[k]!.$4, onTap: () => setState(() => filter = k)),
          ],
          const SizedBox(width: 8),
          _pill('⭐ ${l10n.lifeSavedFilter}', on: filter == 'fav', onTap: () => setState(() => filter = 'fav')),
        ]),
      ),
    );
  }

  // ----------------------------------------------------------------- stage
  Widget _stage(BuildContext context, int? age) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final fav = filter == 'fav';
    var list = fav ? _stories.where((e) => favs.contains(_sk(e))).toList() : _stories.where((e) => e.$1 == sel && (filter == 'all' || e.$2 == filter)).toList();
    if (fav) list.sort((a, b) => a.$1.compareTo(b.$1));
    final prev = _stories.where((e) => e.$1 < sel).toList();
    final next = _stories.where((e) => e.$1 > sel).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        IconButton(onPressed: sel > 1 ? () => setState(() => sel--) : null, icon: const Icon(Icons.remove_circle_outline, color: _gold)),
        Expanded(
          child: Text(
            fav ? l10n.lifeSavedStoriesTitle : '${l10n.lifeAtAgeHeading(qNum(sel, ar))}${age == sel ? l10n.lifeYourAgeTag : ''}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(onPressed: sel < 100 ? () => setState(() => sel++) : null, icon: const Icon(Icons.add_circle_outline, color: _gold)),
      ]),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: Column(
          key: ValueKey('$sel$filter${favs.length}'),
          children: [
            for (final e in list) _storyCard(context, e, showAge: fav),
            if (list.isEmpty)
              _Panel(
                child: Column(children: [
                  Text(fav ? l10n.lifeNothingSavedYet : l10n.lifeNoStoryAtAge, textAlign: TextAlign.center, style: const TextStyle(height: 1.6)),
                  if (!fav && prev.isNotEmpty) _jump(context, prev.last, true),
                  if (!fav && next.isNotEmpty) _jump(context, next.first, false),
                ]),
              ),
          ],
        ),
      ),
    ]);
  }

  Widget _jump(BuildContext context, (int, String, String, String) e, bool before) => GestureDetector(
        onTap: () => setState(() => sel = e.$1),
        child: Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            CircleAvatar(radius: 16, backgroundColor: _gold, child: Text('${e.$1}', style: const TextStyle(color: _night, fontSize: 12, fontWeight: FontWeight.bold))),
            const SizedBox(width: 10),
            Expanded(child: Text(context.qt(e.$3, e.$4), maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, height: 1.5))),
          ]),
        ),
      );

  Widget _storyCard(BuildContext context, (int, String, String, String) e, {bool showAge = false}) {
    final l10n = AppLocalizations.of(context)!;
    final m = _acat[e.$2]!;
    final k = _sk(e);
    final text = context.qt(e.$3, e.$4);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: _panel.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(20), border: Border.all(color: m.$4.withValues(alpha: 0.4))),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(width: 5, color: m.$4),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 8, 6),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(m.$1, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 6),
                    Text(context.qt(m.$2, m.$3), style: TextStyle(color: m.$4, fontSize: 12.5, fontWeight: FontWeight.bold)),
                    if (showAge) Text('  ·  ${l10n.lifeAgeTagShort(qNum(e.$1, context.isAr))}', style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                    const Spacer(),
                    IconButton(visualDensity: VisualDensity.compact, onPressed: () => _fav(k), icon: Icon(favs.contains(k) ? Icons.star : Icons.star_border, color: favs.contains(k) ? _gold : Colors.white38)),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: text));
                        _snack(context, l10n.copiedToClipboard);
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18, color: Colors.white38),
                    ),
                  ]),
                  Text(text, style: const TextStyle(fontSize: 15.5, height: 1.8)),
                  const SizedBox(height: 6),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ----------------------------------------------------------- what's ahead
  List<Widget> _ahead(BuildContext context, int age) {
    final l10n = AppLocalizations.of(context)!;
    final next = _stories.where((e) => e.$1 > age).take(3).toList();
    if (next.isEmpty) return [];
    return [
      _Title(l10n.lifeWhatLiesAhead),
      for (final e in next)
        _Panel(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          onTap: () => setState(() {
            sel = e.$1;
            filter = 'all';
          }),
          child: Row(children: [
            Column(children: [
              Text(qNum(e.$1 - age, context.isAr), style: const TextStyle(color: _gold, fontSize: 22, fontWeight: FontWeight.w800)),
              Text(l10n.lifeYearsUnit, style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ]),
            const SizedBox(width: 14),
            Expanded(child: Text(context.qt(e.$3, e.$4), maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(height: 1.6, fontSize: 14))),
          ]),
        ),
    ];
  }

  Widget _goalCard(BuildContext context, int age) {
    final l10n = AppLocalizations.of(context)!;
    final has = goal.isNotEmpty && goalAge > 0;
    final stale = has && goalAge != age;
    return _Panel(
      glow: has && !stale,
      onTap: () => _editGoal(age),
      child: Row(children: [
        const Text('🎯', style: TextStyle(fontSize: 28)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(has ? l10n.lifeGoalAtAge(qNum(goalAge, context.isAr)) : l10n.lifeGoalThisYear, style: const TextStyle(color: _gold, fontSize: 12.5, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(has ? goal : l10n.lifeWriteOneGoalHint, style: TextStyle(height: 1.6, color: has ? null : Colors.white54)),
            if (stale) Text(l10n.lifeGoalYearPassed, style: const TextStyle(color: Colors.white54, fontSize: 12)),
          ]),
        ),
        const Icon(Icons.edit_outlined, color: Colors.white38, size: 18),
      ]),
    );
  }
}

// =============================================================================
//  3) جرّة الدعاء — اكتب ناسًا تحبهم وادعُ لهم كل يوم، والجرّة تمتلئ بنور دعائك
// =============================================================================

const _duas = [
  ('اللهم اهدِه وأصلح حاله وبارك له في رزقه وعمره.', 'O Allah, guide them, mend their state and bless their provision and life.'),
  ('اللهم اجمعنا به في خير وعافية ورضوان منك.', 'O Allah, gather us with them in goodness, wellbeing and Your pleasure.'),
  ('اللهم اشفِه شفاءً لا يغادر سقمًا.', 'O Allah, heal them with a healing that leaves no illness.'),
  ('اللهم اغفر لنا وله وارحمنا وإياه، وتقبّل منا ومنه.', 'O Allah, forgive us and them, have mercy on us and them, and accept from us and them.'),
  ('اللهم ارزقه الثبات على الحق وحسن الخاتمة.', 'O Allah, grant them steadfastness on the truth and a good end.'),
];

const _jarQuick = [
  ('والديّ', 'My parents'),
  ('أهلي وأولادي', 'My family'),
  ('أصدقائي', 'My friends'),
  ('المرضى', 'The sick'),
  ('المستضعفين في كل مكان', 'The oppressed everywhere'),
  ('نفسي', 'Myself'),
];

class DuaJarScreen extends StatefulWidget {
  const DuaJarScreen({super.key});
  @override
  State<DuaJarScreen> createState() => _DuaJarState();
}

class _DuaJarState extends State<DuaJarScreen> {
  SharedPreferences? p;
  List<Map<String, dynamic>> items = [];
  int streak = 0, best = 0;
  String last = '';
  int _dua = 0;
  final String today = DayUtils.dayKey();
  String get _yesterday => DayUtils.dayKey(DateTime.now().subtract(const Duration(days: 1)));

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((sp) {
      if (!mounted) return;
      var list = <Map<String, dynamic>>[];
      try {
        final raw = sp.getString('dj_items');
        if (raw != null) list = (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
      } catch (_) {}
      setState(() {
        p = sp;
        items = list;
        streak = sp.getInt('dj_streak') ?? 0;
        best = sp.getInt('dj_best') ?? 0;
        last = sp.getString('dj_last') ?? '';
        // A missed day breaks the streak.
        if (last.isNotEmpty && last != today && last != _yesterday) streak = 0;
      });
    });
  }

  Future<void> _save() async {
    final sp = p;
    if (sp == null) return;
    await sp.setString('dj_items', jsonEncode(items));
    await sp.setInt('dj_streak', streak);
    await sp.setInt('dj_best', best);
    await sp.setString('dj_last', last);
  }

  bool _prayed(Map<String, dynamic> m) => m['d'] == today;
  bool get _all => items.isNotEmpty && items.every(_prayed);

  void _toggle(Map<String, dynamic> m) {
    HapticFeedback.lightImpact();
    setState(() {
      if (_prayed(m)) {
        m['d'] = '';
        m['c'] = max(0, ((m['c'] as int?) ?? 0) - 1);
      } else {
        m['d'] = today;
        m['c'] = ((m['c'] as int?) ?? 0) + 1;
      }
      _syncStreak();
    });
    _save();
  }

  void _prayAll() {
    HapticFeedback.mediumImpact();
    setState(() {
      for (final m in items) {
        if (!_prayed(m)) {
          m['d'] = today;
          m['c'] = ((m['c'] as int?) ?? 0) + 1;
        }
      }
      _syncStreak();
    });
    _save();
  }

  void _syncStreak() {
    if (_all && last != today) {
      streak = (last == _yesterday) ? streak + 1 : 1;
      best = max(best, streak);
      last = today;
      HapticFeedback.heavyImpact();
      _snack(context, AppLocalizations.of(context)!.lifeJarFullSnack);
    } else if (!_all && last == today) {
      streak = max(0, streak - 1);
      last = streak > 0 ? _yesterday : '';
    }
  }

  Future<void> _add() async {
    final l10n = AppLocalizations.of(context)!;
    final ctl = TextEditingController();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _panel,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => _themed(Padding(
        padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(ctx).viewInsets.bottom + 18),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l10n.lifeWhoPrayFor, style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          TextField(controller: ctl, autofocus: true, maxLength: 40, decoration: InputDecoration(border: const OutlineInputBorder(), hintText: l10n.lifeNameOrDescHint)),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final q in _jarQuick) _pill(context.qt(q.$1, q.$2), onTap: () => ctl.text = context.qt(q.$1, q.$2)),
          ]),
          const SizedBox(height: 14),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton(
              onPressed: () {
                final t = ctl.text.trim();
                if (t.isEmpty) return;
                Navigator.pop(ctx);
                setState(() {
                  items.add({'id': _id(), 'n': t, 'c': 0, 'd': ''});
                  if (last == today) {
                    streak = max(0, streak - 1);
                    last = streak > 0 ? _yesterday : '';
                  }
                });
                _save();
              },
              child: Text(l10n.lifeAddToJarBtn),
            ),
          ),
        ]),
      )),
    );
  }

  void _remove(Map<String, dynamic> m) {
    final l10n = AppLocalizations.of(context)!;
    final i = items.indexOf(m);
    setState(() => items.remove(m));
    _save();
    _snack(
      context,
      l10n.lifeRemovedFromJar,
      action: SnackBarAction(
        label: l10n.lifeUndoAction,
        onPressed: () {
          setState(() => items.insert(min(i, items.length), m));
          _save();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final done = items.where(_prayed).length;
    final level = items.isEmpty ? 0.0 : done / items.length;
    final dua = _duas[_dua % _duas.length];
    return _LifeScaffold(
      title: l10n.lifeDuaJarTitle,
      fab: FloatingActionButton.extended(backgroundColor: _gold, foregroundColor: _night, onPressed: _add, icon: const Icon(Icons.add), label: Text(l10n.lifeAddSomeoneBtn)),
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
              _Panel(
                glow: _all,
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4A3F), _panel]),
                child: Row(children: [
                  _Jar(level: level),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(items.isEmpty ? l10n.lifeJarEmptyTitle : l10n.lifePrayedForCount(qNum(done, ar), qNum(items.length, ar)), style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text('🔥 ${qNum(streak, ar)} ${l10n.tasbihDayStreak}', style: const TextStyle(fontSize: 15)),
                      if (best > 0) Text(l10n.lifeBestStreakColon(qNum(best, ar)), style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                      const SizedBox(height: 10),
                      if (items.isNotEmpty && !_all) FilledButton.tonal(onPressed: _prayAll, child: Text(l10n.lifePrayedForAllBtn)),
                      if (_all) Text(l10n.lifeTodayJarComplete, style: const TextStyle(color: _mint)),
                    ]),
                  ),
                ]),
              ),
              _Panel(
                color: _panelHi,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _dua++);
                },
                child: Column(children: [
                  Text(l10n.lifeSuggestedDuaTap, style: const TextStyle(color: _gold, fontSize: 12.5)),
                  const SizedBox(height: 6),
                  AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: Text(context.qt(dua.$1, dua.$2), key: ValueKey(_dua), textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.8))),
                ]),
              ),
              if (items.isEmpty)
                _Panel(child: Text(l10n.lifeJarEmptyBody, textAlign: TextAlign.center, style: const TextStyle(height: 1.8))),
              for (final m in items) _row(context, m),
            ]),
    );
  }

  Widget _row(BuildContext context, Map<String, dynamic> m) {
    final l10n = AppLocalizations.of(context)!;
    final ok = _prayed(m);
    final name = m['n'] as String;
    return Dismissible(
      key: ValueKey(m['id']),
      direction: DismissDirection.horizontal,
      onDismissed: (_) => _remove(m),
      background: Container(margin: const EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(22))),
      child: _Panel(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        color: ok ? const Color(0xFF14503F) : null,
        onTap: () => _toggle(m),
        child: Row(children: [
          CircleAvatar(backgroundColor: Colors.white.withValues(alpha: 0.08), child: Text(String.fromCharCode(name.runes.first), style: const TextStyle(color: _gold, fontWeight: FontWeight.bold))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: const TextStyle(fontSize: 16)),
              Text(l10n.lifePrayedTimes(qNum(m['c'] ?? 0, context.isAr)), style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ]),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutBack,
            width: 40,
            height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: ok ? _gold : Colors.transparent, border: Border.all(color: ok ? _gold : Colors.white38, width: 2)),
            child: Center(child: Text('🤲', style: TextStyle(fontSize: 18, color: ok ? _night : Colors.white38))),
          ),
        ]),
      ),
    );
  }
}

/// A glass jar that fills with golden light as you pray.
class _Jar extends StatelessWidget {
  final double level;
  const _Jar({required this.level});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30), topLeft: Radius.circular(12), topRight: Radius.circular(12));
    return SizedBox(
      width: 104,
      height: 150,
      child: Column(children: [
        Container(width: 60, height: 12, decoration: BoxDecoration(color: _gold, borderRadius: BorderRadius.circular(6))),
        const SizedBox(height: 4),
        Expanded(
          child: Container(
            decoration: BoxDecoration(borderRadius: radius, border: Border.all(color: _gold.withValues(alpha: 0.7), width: 2), color: Colors.white.withValues(alpha: 0.04)),
            child: ClipRRect(
              borderRadius: radius,
              child: Stack(alignment: Alignment.bottomCenter, children: [
                LayoutBuilder(builder: (_, c) => AnimatedContainer(
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOutCubic,
                      width: double.infinity,
                      height: c.maxHeight * level,
                      decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [_gold.withValues(alpha: 0.85), const Color(0xFFB98B2E)])),
                    )),
                const Align(alignment: Alignment.center, child: Text('✨', style: TextStyle(fontSize: 34))),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

// =============================================================================
//  4) نِعَم اليوم — ثلاث نِعَم كل يوم، وشجرة شكرك تكبر معك
// =============================================================================

const _thanksQuick = [
  ('الصحة والعافية', 'Health and wellbeing'),
  ('الأمان في بيتي', 'Safety at home'),
  ('أهلي وناسي', 'My family and loved ones'),
  ('نعمة الإسلام', 'The blessing of Islam'),
  ('الماء والطعام', 'Water and food'),
  ('صديق طيّب', 'A good friend'),
];

class GratitudeScreen extends StatefulWidget {
  const GratitudeScreen({super.key});
  @override
  State<GratitudeScreen> createState() => _GratitudeState();
}

class _GratitudeState extends State<GratitudeScreen> {
  static const int _maxPerDay = 3;
  SharedPreferences? p;
  Map<String, List<String>> log = {};
  final ctl = TextEditingController();
  String? memory;
  final String today = DayUtils.dayKey();

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((sp) {
      if (!mounted) return;
      var m = <String, List<String>>{};
      try {
        final raw = sp.getString('gr_log');
        if (raw != null) m = (jsonDecode(raw) as Map).map((k, v) => MapEntry(k as String, (v as List).map((e) => e as String).toList()));
      } catch (_) {}
      setState(() {
        p = sp;
        log = m;
      });
    });
  }

  @override
  void dispose() {
    ctl.dispose();
    super.dispose();
  }

  Future<void> _save() async => p?.setString('gr_log', jsonEncode(log));

  List<String> get _today => log[today] ?? const [];
  int get _total => log.values.fold(0, (a, b) => a + b.length);

  int get _streak {
    var s = 0;
    var d = DateTime.now();
    if (!log.containsKey(today) || log[today]!.isEmpty) d = d.subtract(const Duration(days: 1));
    while ((log[DayUtils.dayKey(d)] ?? const []).isNotEmpty) {
      s++;
      d = d.subtract(const Duration(days: 1));
    }
    return s;
  }

  void _add([String? text]) {
    if (_today.length >= _maxPerDay) return;
    final t = (text ?? ctl.text).trim();
    if (t.isEmpty) return;
    final before = _today.length;
    setState(() {
      log[today] = [..._today, t];
      ctl.clear();
    });
    _save();
    HapticFeedback.lightImpact();
    if (before < _maxPerDay && _today.length >= _maxPerDay) {
      HapticFeedback.heavyImpact();
      _snack(context, AppLocalizations.of(context)!.lifeBlessingsCompleteSnack);
    }
  }

  void _del(int i) {
    setState(() {
      final l = [..._today]..removeAt(i);
      if (l.isEmpty) {
        log.remove(today);
      } else {
        log[today] = l;
      }
    });
    _save();
  }

  void _remember() {
    HapticFeedback.selectionClick();
    final pool = <(String, String)>[
      for (final e in log.entries)
        if (e.key != today)
          for (final t in e.value) (e.key, t),
    ];
    setState(() {
      if (pool.isEmpty) {
        memory = AppLocalizations.of(context)!.lifeNoOldBlessings;
      } else {
        final r = pool[Random().nextInt(pool.length)];
        memory = '${r.$2}\n— ${r.$1}';
      }
    });
  }

  (String, String, int, int) _stage(AppLocalizations l10n) {
    final t = _total;
    if (t < 5) return ('🌱', l10n.lifeStageSeed, 5, t);
    if (t < 20) return ('🌿', l10n.lifeStageSprout, 20, t);
    if (t < 50) return ('🌳', l10n.lifeStageTree, 50, t);
    return ('🌴', l10n.lifeStagePalm, t, t);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final st = _stage(l10n);
    final n = _today.length;
    final past = log.keys.where((k) => k != today).toList()..sort((a, b) => b.compareTo(a));
    return _LifeScaffold(
      title: l10n.lifeBlessingsTitle,
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 40), children: [
              _Panel(
                glow: n >= 3,
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4A3F), _panel]),
                child: Row(children: [
                  _Ring(
                    size: 110,
                    value: min(n, 3) / 3,
                    child: Text(st.$1, style: const TextStyle(fontSize: 40)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(st.$2, style: const TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('🔥 ${qNum(_streak, ar)} ${l10n.tasbihDayStreak}'),
                      Text(l10n.lifeBlessingsCounted(qNum(_total, ar)), style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                      if (st.$3 > st.$4) ...[
                        const SizedBox(height: 8),
                        ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: st.$4 / st.$3, minHeight: 6, backgroundColor: Colors.white12, color: _mint)),
                      ],
                    ]),
                  ),
                ]),
              ),
              _Title(
                l10n.lifeTodayBlessingsHeading(qNum(n, ar), qNum(_maxPerDay, ar)),
                sub: l10n.lifeBlessingsVerseNote,
              ),
              for (var i = 0; i < _today.length; i++)
                _Panel(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
                  child: Row(children: [
                    const Text('🤍', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_today[i], style: const TextStyle(fontSize: 16, height: 1.5))),
                    IconButton(onPressed: () => _del(i), icon: const Icon(Icons.close, size: 18, color: Colors.white38)),
                  ]),
                ),
              if (n < _maxPerDay) ...[
                Row(children: [
                  Expanded(
                    child: TextField(
                      controller: ctl,
                      maxLength: 100,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _add(),
                      decoration: InputDecoration(counterText: '', border: const OutlineInputBorder(), hintText: l10n.lifeAlhamdulillahForHint),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(onPressed: _add, icon: const Icon(Icons.add), style: IconButton.styleFrom(backgroundColor: _gold, foregroundColor: _night)),
                ]),
                const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final q in _thanksQuick) _pill(context.qt(q.$1, q.$2), onTap: () => _add(context.qt(q.$1, q.$2))),
                ]),
              ] else
                _Panel(
                  color: _panelHi,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(children: [
                    const Text('✨', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.lifeBlessingsDoneBanner,
                        style: const TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.6),
                      ),
                    ),
                  ]),
                ),
              const SizedBox(height: 18),
              _Panel(
                color: _panelHi,
                onTap: _remember,
                child: Column(children: [
                  Text(l10n.lifeRemindOldBlessing, style: const TextStyle(color: _gold, fontWeight: FontWeight.bold)),
                  if (memory != null) ...[
                    const SizedBox(height: 8),
                    Text(memory!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.7)),
                  ],
                ]),
              ),
              if (past.isNotEmpty) ...[
                _Title(l10n.lifePreviousDays),
                for (final k in past.take(5))
                  _Panel(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(ar ? qNum(k, true) : k, style: const TextStyle(color: _gold, fontSize: 12.5)),
                      const SizedBox(height: 4),
                      Text(log[k]!.join(' · '), style: const TextStyle(height: 1.6)),
                    ]),
                  ),
              ],
            ]),
    );
  }
}
