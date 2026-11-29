import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../data/badr_content.dart' show CaptionKind;
import '../../data/khandaq_content.dart';
import '../../engine/badr_painter.dart' show BadrColors;
import '../../engine/khandaq_painter.dart';
import '../../engine/khandaq_sim.dart';

/// Cinematic, animated telling of the Battle of Badr (experimental).
/// People are never depicted: soldiers are dots, the Prophet ﷺ is only a
/// glowing tent, the angels only light.
class KhandaqBattleScreen extends StatefulWidget {
  const KhandaqBattleScreen({super.key});

  @override
  State<KhandaqBattleScreen> createState() => _KhandaqBattleScreenState();
}

class _KhandaqBattleScreenState extends State<KhandaqBattleScreen> with SingleTickerProviderStateMixin {
  final ValueNotifier<double> _time = ValueNotifier<double>(0);
  late final Ticker _ticker;
  Duration _last = Duration.zero;
  bool _playing = true;
  double _speed = 1.0;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    KhandaqSim.instance.tags.length; // build the simulation up-front
    _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration d) {
    final dt = ((d - _last).inMicroseconds / 1e6).clamp(0.0, 0.1);
    _last = d;
    if (_playing && !_dragging) {
      final next = _time.value + dt * _speed * KhT.paceAt(_time.value);
      if (next >= KhT.total) {
        _time.value = KhT.total;
        _playing = false;
        setState(() {});
      } else {
        _time.value = next;
      }
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _time.dispose();
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _seek(double t) => _time.value = t.clamp(0.0, KhT.total);

  void _toggle() {
    if (_time.value >= KhT.total - 0.01) _seek(0);
    setState(() => _playing = !_playing);
  }

  void _cycleSpeed() {
    const speeds = [0.5, 1.0, 1.5, 2.0, 3.0];
    final i = speeds.indexOf(_speed);
    setState(() => _speed = speeds[(i + 1) % speeds.length]);
  }

  void _openChapters(bool ar) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF0E1530),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          children: [
            for (final c in KhandaqContent.chapters.skip(1))
              ListTile(
                leading: CircleAvatar(
                  radius: 15,
                  backgroundColor: BadrColors.gold.withAlpha(40),
                  child: Text('${c.index}', style: const TextStyle(color: BadrColors.gold, fontWeight: FontWeight.bold)),
                ),
                title: Text(ar ? c.ar : c.en, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                subtitle: Text(ar ? c.subAr : c.subEn, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                onTap: () {
                  Navigator.pop(ctx);
                  _seek(c.start);
                  setState(() => _playing = true);
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final mq = MediaQuery.of(context);
    final top = mq.padding.top + 112;
    final bottom = mq.padding.bottom + 236;

    return Scaffold(
      backgroundColor: BadrColors.bg0,
      body: Directionality(
        textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _toggle,
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: KhandaqPainter(time: _time, ar: ar, insetTop: top, insetBottom: bottom),
                  ),
                ),
              ),
            ),
            // chapter title card + end card
            Positioned.fill(
              child: IgnorePointer(
                child: ValueListenableBuilder<double>(
                  valueListenable: _time,
                  builder: (_, t, __) => _Cards(t: t, ar: ar, top: top),
                ),
              ),
            ),
            // top HUD
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _TopHud(time: _time, ar: ar, onBack: () => Navigator.pop(context)),
            ),
            // bottom panel
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _BottomPanel(
                time: _time,
                ar: ar,
                playing: _playing,
                speed: _speed,
                onToggle: _toggle,
                onSpeed: _cycleSpeed,
                onChapters: () => _openChapters(ar),
                onReplay: () {
                  _seek(0);
                  setState(() => _playing = true);
                },
                onSeekStart: () => _dragging = true,
                onSeek: _seek,
                onSeekEnd: () => _dragging = false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────── top HUD ─────────────────────────
class _TopHud extends StatelessWidget {
  final ValueListenable<double> time;
  final bool ar;
  final VoidCallback onBack;
  const _TopHud({required this.time, required this.ar, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final sim = KhandaqSim.instance;
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.of(context).padding.top + 4, 12, 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xEE060A16), Color(0x00060A16)],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: Icon(ar ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded, color: Colors.white),
              ),
              Expanded(
                child: Text(
                  ar ? 'غزوة الأحزاب (الخندق)' : 'The Battle of the Trench',
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: BadrColors.gold.withAlpha(36),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: BadrColors.gold.withAlpha(150)),
                ),
                child: Text(
                  ar ? 'تجريبي' : 'Experimental',
                  style: const TextStyle(color: BadrColors.gold, fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          ValueListenableBuilder<double>(
            valueListenable: time,
            builder: (_, t, __) {
              final mDead = sim.martyrs(t);
              final qDead = sim.slain(t);
              final showM = t >= 30;
              final showQ = t >= 24;
              final mNow = showM ? sim.muslimsNow(t) : 0;
              final qNow = showQ ? sim.ahzabNow(t) : 0;
              return Padding(
                padding: const EdgeInsets.fromLTRB(8, 2, 8, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: _Side(
                        color: BadrColors.muslim,
                        title: ar ? 'المسلمون' : 'Muslims',
                        now: mNow,
                        total: 3000,
                        chips: [
                          if (mDead > 0) _chip(ar ? 'شهداء' : 'Martyrs', mDead, BadrColors.muslim),
                        ],
                        visible: showM,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _Side(
                        color: BadrColors.quraysh,
                        title: ar ? 'الأحزاب' : 'Confederates',
                        now: qNow,
                        total: 10000,
                        chips: [
                          if (qDead > 0) _chip(ar ? 'قتلى' : 'Slain', qDead, BadrColors.quraysh),
                        ],
                        visible: showQ,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  static int _countLE(List<double> sorted, double t) {
    var n = 0;
    for (final v in sorted) {
      if (v <= t) {
        n++;
      } else {
        break;
      }
    }
    return n;
  }

  static Widget _chip(String label, int n, Color c) => Container(
        margin: const EdgeInsetsDirectional.only(end: 5),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(color: c.withAlpha(34), borderRadius: BorderRadius.circular(10)),
        child: Text('$label $n', style: TextStyle(color: c, fontSize: 10.5, fontWeight: FontWeight.w700)),
      );
}

class _Side extends StatelessWidget {
  final Color color;
  final String title;
  final int now, total;
  final List<Widget> chips;
  final bool visible;
  const _Side({
    required this.color,
    required this.title,
    required this.now,
    required this.total,
    required this.chips,
    required this.visible,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: visible ? 1 : 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),
        decoration: BoxDecoration(
          color: const Color(0x99101830),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withAlpha(70)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 9, height: 9, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const Spacer(),
                Text('$now', style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : now / total,
                minHeight: 4,
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
            if (chips.isNotEmpty) ...[
              const SizedBox(height: 5),
              Wrap(runSpacing: 3, children: chips),
            ],
          ],
        ),
      ),
    );
  }
}

// ───────────────────────── chapter / end cards ─────────────────────────
class _Cards extends StatelessWidget {
  final double t;
  final bool ar;
  final double top;
  const _Cards({required this.t, required this.ar, required this.top});

  @override
  Widget build(BuildContext context) {
    final ch = KhandaqContent.chapterAt(t);
    final into = t - ch.start;
    // title card for the first ~3.2 s of each chapter (and the intro title)
    double a = 0;
    if (into >= 0 && into < 3.4) {
      a = math.min(1.0, into / 0.6) * math.min(1.0, (3.4 - into) / 0.8);
    }
    if (ch.index == 0) a = t < 7.2 ? math.min(1.0, t / 1.0) * math.min(1.0, (7.2 - t) / 1.2) : 0;
    final end = ((t - KhT.endCard) / 1.2).clamp(0.0, 1.0);

    return Stack(
      children: [
        if (a > 0)
          Positioned(
            top: top + 6,
            left: 20,
            right: 20,
            child: Opacity(
              opacity: a,
              child: Column(
                children: [
                  if (ch.index > 0)
                    Text(
                      ar ? 'المشهد ${ch.index}' : 'SCENE ${ch.index}',
                      style: const TextStyle(color: BadrColors.gold, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    ar ? ch.ar : ch.en,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: ch.index == 0 ? 30 : 22,
                      fontWeight: FontWeight.w800,
                      shadows: const [Shadow(color: Colors.black87, blurRadius: 14)],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ar ? ch.subAr : ch.subEn,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  if (ch.index == 0) ...[
                    const SizedBox(height: 14),
                    Text(
                      ar
                          ? 'محاكاة تخيّلية — لا تُصوَّر فيها الذات الشريفة ولا الصحابة ولا الملائكة؛ الجنود نقاط (كل نقطة = مقاتلان)، والنور رمز.'
                          : 'An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted: soldiers are dots (each dot = two fighters), light is a symbol.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white54, fontSize: 11.5, height: 1.5),
                    ),
                  ],
                ],
              ),
            ),
          ),
        if (end > 0)
          Positioned.fill(
            child: Opacity(
              opacity: end,
              child: Container(
                color: const Color(0xCC050813),
                alignment: Alignment.center,
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 120),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome_rounded, color: BadrColors.gold, size: 30),
                    const SizedBox(height: 8),
                    Text(
                      ar ? 'نصرٌ بالصبر والدهاء' : 'Victory through patience & cunning',
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(child: _stat('3000', ar ? 'مسلم' : 'Muslims', BadrColors.muslim)),
                        Expanded(child: _stat('10000', ar ? 'من الأحزاب' : 'Confederates', BadrColors.quraysh)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _stat('6', ar ? 'شهداء' : 'martyrs', BadrColors.muslim)),
                        Expanded(child: _stat('3–4', ar ? 'قتلى من الأحزاب' : 'Confederates slain', BadrColors.quraysh)),
                        Expanded(child: _stat('20–27', ar ? 'ليلة حصار' : 'nights of siege', BadrColors.captive)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      ar
                          ? 'خندقٌ حفره المسلمون، وصبرٌ ثبّتهم، وحيلةٌ فرّقت الأحزاب، وريحٌ أنهت الحصار.'
                          : 'A trench they dug, patience that held them, a ruse that split the coalition, and a wind that ended the siege.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white54, fontSize: 12, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _stat(String n, String label, Color c) => Column(
        children: [
          Text(n, style: TextStyle(color: c, fontSize: 30, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
        ],
      );
}

// ───────────────────────── bottom panel ─────────────────────────
class _BottomPanel extends StatelessWidget {
  final ValueListenable<double> time;
  final bool ar, playing;
  final double speed;
  final VoidCallback onToggle, onSpeed, onChapters, onReplay, onSeekStart, onSeekEnd;
  final ValueChanged<double> onSeek;

  const _BottomPanel({
    required this.time,
    required this.ar,
    required this.playing,
    required this.speed,
    required this.onToggle,
    required this.onSpeed,
    required this.onChapters,
    required this.onReplay,
    required this.onSeekStart,
    required this.onSeek,
    required this.onSeekEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(14, 26, 14, MediaQuery.of(context).padding.bottom + 8),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00060A16), Color(0xF2060A16), Color(0xFF060A16)],
          stops: [0, 0.28, 1],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder<double>(
            valueListenable: time,
            builder: (_, t, __) => _CaptionBox(t: t, ar: ar),
          ),
          const SizedBox(height: 10),
          ValueListenableBuilder<double>(
            valueListenable: time,
            builder: (_, t, __) => _Timeline(t: t, onSeekStart: onSeekStart, onSeek: onSeek, onSeekEnd: onSeekEnd),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _RoundBtn(icon: Icons.list_rounded, onTap: onChapters),
              Row(
                children: [
                  _RoundBtn(icon: Icons.replay_rounded, onTap: onReplay),
                  const SizedBox(width: 14),
                  GestureDetector(
                    onTap: onToggle,
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: [Color(0xFFF2DC95), Color(0xFFC9A24B)]),
                        boxShadow: [BoxShadow(color: Color(0x55E6C877), blurRadius: 18)],
                      ),
                      child: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded, color: const Color(0xFF1A1405), size: 34),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: onSpeed,
                child: Container(
                  width: 44,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Text('${speed == speed.roundToDouble() ? speed.toInt() : speed}×',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white10,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24),
          ),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      );
}

class _CaptionBox extends StatelessWidget {
  final double t;
  final bool ar;
  const _CaptionBox({required this.t, required this.ar});

  @override
  Widget build(BuildContext context) {
    final ch = KhandaqContent.chapterAt(t);
    final cap = KhandaqContent.captionAt(t);
    final text = cap == null ? '' : (ar ? cap.ar : cap.en);
    final words = text.split(' ');
    var shown = words.length;
    if (cap != null) {
      final dur = KhandaqContent.captionEnd(cap) - cap.start;
      final k = ((t - cap.start) / math.min(dur * 0.55, 5.0)).clamp(0.0, 1.0);
      shown = math.max(1, (words.length * k).ceil());
    }
    final visible = words.take(shown).join(' ');
    final isQuote = cap?.kind == CaptionKind.quote;
    final isOrder = cap?.kind == CaptionKind.instruction;
    final accent = isQuote ? BadrColors.gold : (isOrder ? BadrColors.water : Colors.white);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 128),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: BoxDecoration(
        color: const Color(0xB3101830),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (ch.index > 0)
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: BadrColors.gold.withAlpha(40), shape: BoxShape.circle),
                  child: Text('${ch.index}', style: const TextStyle(color: BadrColors.gold, fontSize: 11.5, fontWeight: FontWeight.w800)),
                ),
              if (ch.index > 0) const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ar ? ch.ar : ch.en,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: BadrColors.gold, fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            visible,
            style: TextStyle(
              color: accent,
              fontSize: isQuote ? 15.5 : 15,
              height: 1.65,
              fontWeight: isQuote ? FontWeight.w600 : FontWeight.w500,
              fontStyle: (isQuote && !ar) ? FontStyle.italic : FontStyle.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  final double t;
  final VoidCallback onSeekStart, onSeekEnd;
  final ValueChanged<double> onSeek;
  const _Timeline({required this.t, required this.onSeekStart, required this.onSeek, required this.onSeekEnd});

  String _fmt(double s) {
    final m = s ~/ 60, r = (s % 60).floor();
    return '$m:${r.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 30,
          child: LayoutBuilder(
            builder: (ctx, c) {
              final w = c.maxWidth;
              return Stack(
                alignment: Alignment.center,
                children: [
                  // chapter ticks
                  for (final ch in KhandaqContent.chapters.skip(1))
                    Positioned(
                      left: (ch.start / KhT.total) * w - 1,
                      top: 9,
                      child: Container(width: 2, height: 12, color: Colors.white24),
                    ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                      activeTrackColor: BadrColors.gold,
                      inactiveTrackColor: Colors.white24,
                      thumbColor: BadrColors.gold,
                    ),
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Slider(
                        value: t.clamp(0.0, KhT.total),
                        min: 0,
                        max: KhT.total,
                        onChangeStart: (_) => onSeekStart(),
                        onChanged: onSeek,
                        onChangeEnd: (_) => onSeekEnd(),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_fmt(t), style: const TextStyle(color: Colors.white54, fontSize: 11)),
              Text(_fmt(KhT.total), style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }
}
