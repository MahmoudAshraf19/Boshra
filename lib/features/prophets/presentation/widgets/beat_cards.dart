import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/prophets_i18n.dart';
import '../../data/prophets_models.dart';
import 'prophets_ui.dart';

/// Shows the current timed message of a scene as: narration caption, Qur'an
/// verse card, chat bubble, unrolling letter, or a "did you know" card.
class BeatStage extends StatelessWidget {
  final StoryScene scene;
  final double t;
  final String lang;
  const BeatStage({super.key, required this.scene, required this.t, required this.lang});

  static final Map<Speaker, Tr> _names = {
    Speaker.noah: {
      'ar': 'نوح عليه السلام',
      'en': 'Noah (AS)',
      'es': 'Noé (la paz sea con él)',
      'fa': 'نوح (ع)',
      'fr': 'Noé (paix sur lui)',
      'hi': 'नूह (अलैहिस्सलाम)',
      'it': 'Noè (la pace sia su di lui)',
      'ur': 'نوح علیہ السلام',
    },
    Speaker.chiefs: {
      'ar': 'كبار القوم',
      'en': 'The chiefs',
      'es': 'Los jefes',
      'fa': 'بزرگان قوم',
      'fr': 'Les notables',
      'hi': 'क़ौम के सरदार',
      'it': 'I capi',
      'ur': 'قوم کے سردار',
    },
    Speaker.people: {
      'ar': 'القوم',
      'en': 'The people',
      'es': 'El pueblo',
      'fa': 'قوم',
      'fr': 'Le peuple',
      'hi': 'क़ौम के लोग',
      'it': 'Il popolo',
      'ur': 'قوم',
    },
    Speaker.son: {
      'ar': 'الابن',
      'en': 'The son',
      'es': 'El hijo',
      'fa': 'پسر',
      'fr': 'Le fils',
      'hi': 'बेटा',
      'it': 'Il figlio',
      'ur': 'بیٹا',
    },
    Speaker.whisper: {
      'ar': 'وسوسة الشيطان',
      'en': 'Satan’s whisper',
      'es': 'Susurro de Satanás',
      'fa': 'وسوسهٔ شیطان',
      'fr': 'Murmure de Satan',
      'hi': 'शैतान का वसवसा',
      'it': 'Sussurro di Satana',
      'ur': 'شیطان کا وسوسہ',
    },
    Speaker.revelation: {
      'ar': 'وحي',
      'en': 'Revelation',
      'es': 'Revelación',
      'fa': 'وحی',
      'fr': 'Révélation',
      'hi': 'वही',
      'it': 'Rivelazione',
      'ur': 'وحی',
    },
  };

  @override
  Widget build(BuildContext context) {
    final i = scene.beatIndexAt(t);
    if (i < 0) return const SizedBox.shrink();
    final b = scene.beats[i];
    final dur = scene.beatEnd(i) - b.at;
    final k = ((t - b.at) / math.min(dur * 0.5, 5.0)).clamp(0.0, 1.0).toDouble();
    Widget child;
    switch (b.kind) {
      case BeatKind.narration:
        child = _narration(b, k);
        break;
      case BeatKind.verse:
        child = _verse(context, b);
        break;
      case BeatKind.bubble:
        child = _bubble(context, b);
        break;
      case BeatKind.letter:
        child = _letter(context, b);
        break;
      case BeatKind.fact:
        child = _fact(context, b);
        break;
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 380),
      transitionBuilder: (w, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(position: Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(a), child: w),
      ),
      child: KeyedSubtree(key: ValueKey('${scene.id}-$i'), child: child),
    );
  }

  bool get _rtl => PL.rtlCode(lang);
  bool get _isAr => lang == 'ar';

  Widget _narration(Beat b, double k) {
    final text = PL.pick(b.text, lang);
    final words = text.split(' ');
    final shown = math.max(1, (words.length * k).ceil());
    return _glass(
      Text(
        words.take(shown).join(' '),
        textAlign: TextAlign.start,
        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.7, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _verse(BuildContext context, Beat b) {
    final ar = b.text['ar'] ?? '';
    final meaning = b.meaning == null ? '' : PL.pick(b.meaning!, lang);
    return _pop(
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF241D0B), Color(0xFF14110A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: PC.gold.withAlpha(170), width: 1.4),
          boxShadow: [BoxShadow(color: PC.gold.withAlpha(40), blurRadius: 18)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('﴿ ${PL.ui(context, 'verse')} ﴾', style: const TextStyle(color: PC.gold, fontSize: 12, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text('﴿ $ar ﴾',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: PC.noor, fontSize: 19, height: 1.95, fontWeight: FontWeight.w600)),
            ),
            if (!_isAr && meaning.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(meaning,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.55, fontStyle: FontStyle.italic)),
            ],
            if (b.ref != null) ...[
              const SizedBox(height: 8),
              Text(b.ref!, style: const TextStyle(color: PC.gold, fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _bubble(BuildContext context, Beat b) {
    final who = b.speaker;
    final mine = who == Speaker.noah;
    final name = PL.pick(_names[who] ?? {'en': ''}, lang);
    final style = _speakerStyle(who);
    final ar = b.text['ar'] ?? '';
    final body = _isAr ? ar : PL.pick(b.text, lang);
    final orb = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [style.a, style.b]),
        boxShadow: [BoxShadow(color: style.a.withAlpha(120), blurRadius: 14)],
      ),
      child: Icon(style.icon, color: Colors.white, size: 22),
    );
    final bubble = Flexible(
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: mine ? const Color(0xFF3A3115) : const Color(0xFF1B2547),
          border: Border.all(color: style.a.withAlpha(150)),
          borderRadius: BorderRadiusDirectional.only(
            topStart: const Radius.circular(18),
            topEnd: const Radius.circular(18),
            bottomStart: Radius.circular(mine ? 4 : 18),
            bottomEnd: Radius.circular(mine ? 18 : 4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(name, style: TextStyle(color: style.a, fontSize: 12, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(body, style: const TextStyle(color: Colors.white, fontSize: 15.5, height: 1.7, fontWeight: FontWeight.w600)),
            if (!_isAr) ...[
              const SizedBox(height: 4),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Text(ar, style: TextStyle(color: PC.gold.withAlpha(200), fontSize: 14, height: 1.7)),
              ),
            ],
            if (b.ref != null) ...[
              const SizedBox(height: 2),
              Text(b.ref!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            ],
          ],
        ),
      ),
    );
    return _pop(Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: mine ? MainAxisAlignment.start : MainAxisAlignment.end,
      children: mine ? [orb, const SizedBox(width: 8), bubble] : [bubble, const SizedBox(width: 8), orb],
    ));
  }

  // nobody is ever shown with a face: only orbs of light or shadow.
  _SpStyle _speakerStyle(Speaker s) {
    switch (s) {
      case Speaker.noah:
        return _SpStyle(const Color(0xFFFFD36B), const Color(0xFFB5791A), Icons.wb_twilight_rounded);
      case Speaker.chiefs:
        return _SpStyle(const Color(0xFFB98BFF), const Color(0xFF4B2C7A), Icons.groups_rounded);
      case Speaker.people:
        return _SpStyle(const Color(0xFF9AA7C0), const Color(0xFF3B465E), Icons.groups_2_rounded);
      case Speaker.son:
        return _SpStyle(const Color(0xFF7FA8FF), const Color(0xFF243A72), Icons.terrain_rounded);
      case Speaker.whisper:
        return _SpStyle(const Color(0xFF8C8C9C), const Color(0xFF111118), Icons.cloud_rounded);
      default:
        return _SpStyle(PC.gold, const Color(0xFF7A5A18), Icons.auto_awesome_rounded);
    }
  }

  Widget _letter(BuildContext context, Beat b) {
    final ar = b.text['ar'] ?? '';
    final title = b.title == null ? '' : PL.pick(b.title!, lang);
    final meaning = PL.pick(b.text, lang);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => ClipRect(child: Align(alignment: Alignment.topCenter, heightFactor: v, child: child)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFF3E4B5), Color(0xFFE2C98A)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF9A7A34), width: 1.6),
          boxShadow: [BoxShadow(color: PC.gold.withAlpha(70), blurRadius: 22)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFB8860B)),
                  child: const Icon(Icons.mail_rounded, color: Colors.white, size: 15),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(title, style: const TextStyle(color: Color(0xFF4A3510), fontSize: 14, fontWeight: FontWeight.w900))),
              ],
            ),
            const Divider(color: Color(0x884A3510), height: 14),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(ar,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF2E2208), fontSize: 16.5, height: 1.85, fontWeight: FontWeight.w700)),
            ),
            if (!_isAr) ...[
              const SizedBox(height: 6),
              Text(meaning, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF4A3510), fontSize: 13, height: 1.5, fontStyle: FontStyle.italic)),
            ],
            if (b.ref != null) ...[
              const SizedBox(height: 6),
              Text(b.ref!, style: const TextStyle(color: Color(0xFF6B4E14), fontSize: 11.5, fontWeight: FontWeight.w800)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _fact(BuildContext context, Beat b) {
    return _pop(
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2A3D),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: PC.sea.withAlpha(150)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.lightbulb_rounded, color: PC.sea, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(PL.ui(context, 'did_you_know'), style: const TextStyle(color: PC.sea, fontSize: 12.5, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(PL.pick(b.text, lang), style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.65)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glass(Widget child) => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: BoxDecoration(
          color: const Color(0xB3101830),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white12),
        ),
        child: child,
      );

  Widget _pop(Widget child) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.92, end: 1),
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutBack,
        builder: (context, v, c) => Transform.scale(scale: v, child: c),
        child: child,
      );
}

class _SpStyle {
  final Color a, b;
  final IconData icon;
  const _SpStyle(this.a, this.b, this.icon);
}
