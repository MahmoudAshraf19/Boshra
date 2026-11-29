import '../../../../core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../quran/data/khatma/khatma_plan.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/repositories/quran_repository.dart';
import '../../../quran/presentation/screens/khatma_screen.dart';
import '../../../quran/presentation/screens/quran_screen.dart';

/// One Quran card for the home screen. It merges the old "Continue reading" card and the
/// khatma "Today's Quran wird" card, which both answered the same question: "where do I read next?".
///
/// Top row:    resume from the last place you stopped (surah + ayah).
/// Bottom row: today's khatma wird (progress ring, pages left, streak, Read button),
///             or an invitation to start a khatma when there is no plan yet.
class QuranHubCard extends StatefulWidget {
  const QuranHubCard({super.key});

  @override
  State<QuranHubCard> createState() => _QuranHubCardState();
}

class _QuranHubCardState extends State<QuranHubCard> {
  final _store = KhatmaStore.instance;

  int _lastSurah = 1;
  int _lastAyah = 1;
  String _surahName = 'الفاتحة';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _store.load();
    _loadBookmark();
  }

  Future<void> _loadBookmark() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _lastSurah = prefs.getInt('last_read_surah') ?? 1;
      _lastAyah = prefs.getInt('last_read_ayah') ?? 1;

      final meta = await QuranRepository().getQuranMetadata();
      if (meta != null && _lastSurah > 0 && _lastSurah <= meta.surahs.length) {
        _surahName = meta.surahs[_lastSurah - 1].name;
      }
    } catch (e) {
      appLog('Error loading bookmark: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _resume() => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: _lastSurah, initialAyah: _lastAyah)),
      );

  void _openKhatma() =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KhatmaScreen()));

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: dark ? 0.12 : 0.07),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: dark ? cs.outline.withValues(alpha: 0.1) : const Color(0xFFEBE5D9),
        ),
      ),
      child: Column(
        children: [
          _resumeRow(context, cs),
          Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: cs.outlineVariant.withValues(alpha: 0.4)),
          AnimatedBuilder(
            animation: _store,
            builder: (context, _) => _wirdRow(context, cs),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── resume reading ─────────────────────────
  Widget _resumeRow(BuildContext context, ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    return InkWell(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      onTap: _resume,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/cover_quran.png',
                width: 52,
                height: 68,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 52,
                  height: 68,
                  color: cs.primaryContainer,
                  child: Icon(Icons.book, color: cs.primary),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.continueReadingCardTitle,
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _loading ? '...' : l10n.surahName(_surahName),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: cs.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _loading ? '...' : l10n.ayahNumber(_lastAyah.toString()),
                    style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Icon(Icons.play_circle_fill_rounded, color: cs.primary, size: 38),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── khatma wird ─────────────────────────
  Widget _wirdRow(BuildContext context, ColorScheme cs) {
    final ar = context.isAr;
    final p = _store.plan;

    // No plan yet, or the khatma is finished.
    if (p == null || p.finished) {
      return InkWell(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
        onTap: _openKhatma,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Icon(Icons.auto_stories_rounded, color: cs.primary, size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  p?.finished == true
                      ? context.qt('تقبّل الله ختمتك 🎉', 'May Allah accept your khatma 🎉')
                      : context.qt('ابدأ ختمتك', 'Start your khatma'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 2),
                Text(
                  context.qt('ورد يومي يناسب وقتك، ونتابع تقدّمك.', 'A daily wird that fits your time — we track your progress.'),
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                ),
              ]),
            ),
            Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
          ]),
        ),
      );
    }

    final t = p.today(DateTime.now());
    final pages = t.toK - t.fromK;
    final sub = t.notStarted
        ? context.qt('تبدأ في ${p.startDate}', 'Starts ${p.startDate}')
        : t.achieved
            ? context.qt('أتممت ورد اليوم ✓', 'Today’s wird done ✓')
            : context.qt('متبقي ${qNum(t.remaining, true)} صفحة', '${t.remaining} pages left');

    return InkWell(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      onTap: _openKhatma,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          SizedBox(
            width: 50,
            height: 50,
            child: Stack(alignment: Alignment.center, children: [
              CircularProgressIndicator(
                value: p.progress,
                strokeWidth: 5,
                color: cs.primary,
                backgroundColor: cs.primary.withValues(alpha: 0.15),
              ),
              Text('${(p.progress * 100).floor()}%', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(context.qt('ورد القرآن اليوم', 'Today’s Quran wird'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 2),
              if (pages > 0)
                Text(p.pagesLabel(t.fromK, t.toK, ar),
                    style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600, fontSize: 13)),
              Text(sub, style: TextStyle(fontSize: 12, color: t.achieved ? Colors.green : cs.onSurfaceVariant)),
            ]),
          ),
          if (_store.streak > 0) ...[
            const Icon(Icons.local_fire_department_rounded, color: Colors.deepOrange),
            Text(qNum(_store.streak, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
          ],
          FilledButton(
            style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 14), minimumSize: const Size(0, 40)),
            onPressed: () => openKhatmaReader(context),
            child: Text(context.qt('تابع', 'Read')),
          ),
        ]),
      ),
    );
  }
}
