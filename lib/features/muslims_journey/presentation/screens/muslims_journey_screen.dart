import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../data/journey_events.dart';
import '../../data/journey_i18n.dart';
import '../../data/journey_model.dart';
import '../widgets/journey_chart.dart';
import '../widgets/journey_scenes.dart';

/// "The Muslims' Journey Through Time": from the first revelation to today, station by station.
/// Each station = an illustrated scene (never depicting the Prophet ﷺ or the Companions), the number of
/// Muslims at that time (as glowing lights + a counter), a short story in the 8 app languages, and a
/// growth chart. Works for children and adults: swipe, scrub the slider, tap the chart, or press play.
class MuslimsJourneyScreen extends StatefulWidget {
  const MuslimsJourneyScreen({super.key});

  @override
  State<MuslimsJourneyScreen> createState() => _MuslimsJourneyScreenState();
}

class _MuslimsJourneyScreenState extends State<MuslimsJourneyScreen> with TickerProviderStateMixin {
  static const _prefInfoSeen = 'muslims_journey_info_seen';

  final List<JourneyEvent> _events = JourneyData.all;
  final PageController _pc = PageController();
  late final AnimationController _ambient = AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat();
  late final AnimationController _appear = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..value = 1;

  int _i = 0;
  double _fromCount = 0;
  double _toCount = 0;
  bool _playing = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _toCount = _events.first.count;
    _appear.forward(from: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeShowInfo());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ambient.dispose();
    _appear.dispose();
    _pc.dispose();
    super.dispose();
  }

  Future<void> _maybeShowInfo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_prefInfoSeen) ?? false) return;
      await prefs.setBool(_prefInfoSeen, true);
    } catch (_) {
      // storage unavailable → just show it
    }
    if (mounted) _showInfo();
  }

  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(JourneyI18n.t(ctx, 'info_title')),
        content: SingleChildScrollView(child: Text(JourneyI18n.t(ctx, 'info_body'), style: const TextStyle(height: 1.6))),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(JourneyI18n.t(ctx, 'close')))],
      ),
    );
  }

  /// The number currently shown on the counter (animated in log-space so 1 → 2 billion still feels smooth).
  double get _shownCount {
    final e = Curves.easeOutCubic.transform(_appear.value);
    final a = math.log(_fromCount + 1);
    final b = math.log(_toCount + 1);
    return math.exp(a + (b - a) * e) - 1;
  }

  void _onPage(int i) {
    if (i == _i) return;
    final from = _shownCount;
    setState(() {
      _fromCount = from;
      _toCount = _events[i].count;
      _i = i;
    });
    _appear.forward(from: 0);
  }

  void _go(int i, {bool animate = true}) {
    final t = i.clamp(0, _events.length - 1).toInt();
    if (!_pc.hasClients) return;
    if (animate && (t - _i).abs() <= 3) {
      _pc.animateToPage(t, duration: const Duration(milliseconds: 450), curve: Curves.easeInOut);
    } else {
      _pc.jumpToPage(t);
    }
  }

  void _togglePlay() {
    if (_playing) {
      _stop();
      return;
    }
    if (_i >= _events.length - 1) _go(0, animate: false);
    setState(() => _playing = true);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 7), (_) {
      if (!mounted) return;
      if (_i >= _events.length - 1) {
        _stop();
      } else {
        _go(_i + 1);
      }
    });
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    if (mounted) setState(() => _playing = false);
  }

  Future<void> _share(JourneyEvent e) async {
    final title = JourneyI18n.title(context, e);
    final body = JourneyI18n.body(context, e);
    final head = '${JourneyI18n.gregorian(context, e)} · ${JourneyI18n.hijri(context, e)}';
    final code = await SadaqaJariyaScreen.inviteCode();
    await Share.share('${e.emoji} $title\n$head\n\n$body\n\n${SadaqaJariyaScreen.link(code)}');
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ev = _events[_i];
    final eraColor = journeyEraColor(ev.era);
    final n = _events.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(JourneyI18n.t(context, 'menu_title'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [IconButton(onPressed: _showInfo, icon: const Icon(Icons.info_outline_rounded))],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          // ── hero: the illustrated scene ──
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SizedBox(
              height: 310,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    controller: _pc,
                    itemCount: n,
                    onPageChanged: _onPage,
                    itemBuilder: (_, idx) {
                      final e = _events[idx];
                      return RepaintBoundary(
                        child: AnimatedBuilder(
                          animation: Listenable.merge([_ambient, _appear]),
                          builder: (_, __) => CustomPaint(
                            size: Size.infinite,
                            painter: JourneyScenePainter(
                              scene: e.scene,
                              t: _ambient.value,
                              appear: idx == _i ? _appear.value : 1.0,
                              count: e.count,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  PositionedDirectional(
                    top: 12,
                    start: 12,
                    end: 12,
                    child: IgnorePointer(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _pill('${ev.emoji}  ${JourneyI18n.eraName(context, ev.era)}', eraColor),
                          _pill(JourneyI18n.gregorian(context, ev), Colors.black87),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              JourneyI18n.t(context, 'swipe'),
              style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 10),

          // ── the counter ──
          _counterCard(ev, eraColor),
          const SizedBox(height: 10),

          // ── controls ──
          Row(
            children: [
              IconButton.filledTonal(
                tooltip: JourneyI18n.t(context, 'prev'),
                onPressed: _i == 0 ? null : () => _go(_i - 1),
                icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Slider(
                  value: _i.toDouble(),
                  min: 0,
                  max: (n - 1).toDouble(),
                  divisions: n - 1,
                  activeColor: eraColor,
                  onChanged: (v) {
                    final t = v.round();
                    if (t != _i) _go(t, animate: false);
                  },
                ),
              ),
              IconButton.filledTonal(
                tooltip: JourneyI18n.t(context, 'next'),
                onPressed: _i >= n - 1 ? null : () => _go(_i + 1),
                icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _togglePlay,
                  style: FilledButton.styleFrom(backgroundColor: eraColor),
                  icon: Icon(_playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                  label: Text(JourneyI18n.t(context, _playing ? 'pause' : 'play')),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                tooltip: JourneyI18n.t(context, 'start'),
                onPressed: _i == 0 ? null : () => _go(0, animate: false),
                icon: const Icon(Icons.first_page_rounded),
              ),
              const SizedBox(width: 4),
              IconButton.outlined(
                tooltip: JourneyI18n.t(context, 'today'),
                onPressed: _i >= n - 1 ? null : () => _go(n - 1, animate: false),
                icon: const Icon(Icons.last_page_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // ── era chips ──
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final era in JourneyEra.values)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      selected: era == ev.era,
                      selectedColor: journeyEraColor(era).withValues(alpha: 0.28),
                      side: BorderSide(color: journeyEraColor(era).withValues(alpha: era == ev.era ? 0.9 : 0.35)),
                      label: Text(JourneyI18n.eraName(context, era), style: const TextStyle(fontSize: 12.5)),
                      onSelected: (_) => _go(JourneyData.firstOf(era), animate: false),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── the story ──
          _storyCard(ev, eraColor),
          const SizedBox(height: 14),

          // ── growth chart ──
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            decoration: BoxDecoration(
              color: cs.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(JourneyI18n.t(context, 'chart_title'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                const SizedBox(height: 10),
                JourneyChart(events: _events, index: _i, onSelect: (i) { if (i != _i) _go(i, animate: false); }),
                const SizedBox(height: 6),
                Text(JourneyI18n.t(context, 'chart_hint'), style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            JourneyI18n.t(context, 'lights_note'),
            style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _pill(String text, Color bg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: bg.withValues(alpha: 0.82), borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600)),
      );

  Widget _counterCard(JourneyEvent ev, Color eraColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(eraColor, Colors.black, 0.55)!, Color.lerp(eraColor, Colors.black, 0.25)!],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  JourneyI18n.t(context, 'step_of', {'a': _i + 1, 'b': _events.length}),
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 4),
                AnimatedBuilder(
                  animation: _appear,
                  builder: (ctx, _) {
                    final shown = ev.count <= 0 ? 0.0 : _shownCount;
                    final isEstimate = ev.kind != CountKind.reported && ev.count >= 1000;
                    final txt = JourneyI18n.count(ctx, shown);
                    return FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        '${isEstimate ? '≈ ' : ''}$txt ${JourneyI18n.t(ctx, 'muslims')}',
                        style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, height: 1.1),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 4),
                Text(JourneyI18n.kindLabel(context, ev.kind), style: const TextStyle(color: Color(0xFFFFE08A), fontSize: 12.5)),
              ],
            ),
          ),
          Text(ev.emoji, style: const TextStyle(fontSize: 40)),
        ],
      ),
    );
  }

  Widget _storyCard(JourneyEvent ev, Color eraColor) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Column(
          key: ValueKey(ev.id),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 5,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(color: eraColor, borderRadius: BorderRadius.circular(3)),
            ),
            Text(JourneyI18n.title(context, ev), style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, height: 1.35)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _chip(Icons.calendar_today_rounded, JourneyI18n.gregorian(context, ev), eraColor),
                _chip(Icons.brightness_3_rounded, JourneyI18n.hijri(context, ev), eraColor),
              ],
            ),
            const SizedBox(height: 14),
            Text(JourneyI18n.body(context, ev), style: const TextStyle(fontSize: 16.5, height: 1.85)),
            const SizedBox(height: 12),
            Text(
              '${JourneyI18n.t(context, 'sources')}: ${JourneyI18n.sourceNames(context, ev.src)}',
              style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant, height: 1.4),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: () => _share(ev),
                icon: const Icon(Icons.share_rounded, size: 18),
                label: Text(JourneyI18n.t(context, 'share')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(14)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
            Text(text, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: color)),
          ],
        ),
      );
}
