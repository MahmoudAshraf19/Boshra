import 'package:boshra/features/daily_extras/life_screens.dart';
import 'package:flutter/material.dart';

import 'package:boshra/core/utils/app_locale_utils.dart';
import 'package:boshra/features/names_of_allah/data/names_data.dart';
import 'package:boshra/features/names_of_allah/presentation/screens/names_of_allah_screen.dart';
import 'package:boshra/features/sahaba_quiz/data/sahaba_quiz_store.dart';
import 'package:boshra/features/sahaba_quiz/presentation/screens/sahaba_quiz_screen.dart';
import 'package:boshra/features/treasure/data/treasure_store.dart';
import 'package:boshra/features/treasure/presentation/screens/treasure_screen.dart';
import 'package:boshra/l10n/app_localizations.dart';

/// Home card with today's three small challenges: the quiz, the Name of the day and the Friday chest.
class DailyFunCard extends StatefulWidget {
  const DailyFunCard({super.key});

  @override
  State<DailyFunCard> createState() => _DailyFunCardState();
}

class _DailyFunCardState extends State<DailyFunCard> {
  QuizProgress? _quiz;
  TreasureState? _treasure;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final q = await SahabaQuizStore.load();
    final t = await TreasureStore.load();
    if (mounted) {
      setState(() {
        _quiz = q;
        _treasure = t;
      });
    }
  }

  Future<void> _go(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final quiz = _quiz;
    final tr = _treasure;
    final name = NamesData.today();
    final quizOpen = quiz != null && !quiz.dailyDone;
    final chestReady = tr != null && tr.canOpen;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: isDark ? 0.1 : 0.05),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 2, 6, 10),
            child: Text('✨ ${l10n.todaysFunTitle}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          Wrap(
            spacing: 8,
            children: [
              ActionChip(label: Text(l10n.homeRamadanLetterChip), onPressed: () => _go(const RamadanLetterScreen())),
              ActionChip(label: Text(l10n.homeAtYourAgeChip), onPressed: () => _go(const YourAgeScreen())),
              ActionChip(label: Text(l10n.homeDuaJarChip), onPressed: () => _go(const DuaJarScreen())),
              ActionChip(label: Text(l10n.homeDailyBlessingsChip), onPressed: () => _go(const GratitudeScreen())),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _tile(
                context,
                emoji: '🎯',
                title: l10n.guessCompanionTitle,
                sub: quiz == null
                    ? ' '
                    : quizOpen
                        ? l10n.todaysQuestionReady
                        : (quiz.missed > 0
                            ? l10n.missedQuestionsCount(AppLocaleUtils.formatDigits(quiz.missed, lang))
                            : l10n.doneCheck),
                highlight: quizOpen || (quiz != null && quiz.missed > 0),
                onTap: () => _go(const SahabaQuizScreen()),
              ),
              const SizedBox(width: 10),
              _tile(
                context,
                emoji: name.emoji,
                title: l10n.nameOfTheDayTitle,
                sub: name.ar,
                highlight: false,
                onTap: () => _go(const NamesOfAllahScreen()),
              ),
              const SizedBox(width: 10),
              _tile(
                context,
                emoji: chestReady ? '🎁' : '📦',
                title: l10n.fridayChestTitle,
                sub: tr == null
                    ? ' '
                    : chestReady
                        ? l10n.readyToOpen
                        : l10n.closedStatus,
                highlight: chestReady,
                onTap: () => _go(const TreasureScreen()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context,
      {required String emoji, required String title, required String sub, required bool highlight, required VoidCallback onTap}) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: highlight ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5), width: highlight ? 1.6 : 1),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 6),
              Text(title, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(sub,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: highlight ? cs.primary : cs.onSurfaceVariant, fontWeight: highlight ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
      ),
    );
  }
}
