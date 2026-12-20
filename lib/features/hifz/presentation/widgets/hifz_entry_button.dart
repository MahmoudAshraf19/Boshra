import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/hifz_store.dart';
import '../screens/hifz_home_screen.dart';

/// The "Memorisation system" button shown right under "Browse surahs" on the Quran screen.
/// A small badge shows how many reviews are waiting today.
class HifzEntryButton extends StatefulWidget {
  const HifzEntryButton({super.key});

  @override
  State<HifzEntryButton> createState() => _HifzEntryButtonState();
}

class _HifzEntryButtonState extends State<HifzEntryButton> {
  final _store = HifzStore.instance;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gold = isDark ? const Color(0xFFE9C46A) : const Color(0xFF8A5A00);
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final due = _store.loaded ? _store.dueCount() : 0;
          return ElevatedButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HifzHomeScreen())),
            style: ElevatedButton.styleFrom(
              backgroundColor: gold.withValues(alpha: 0.12),
              foregroundColor: gold,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30), side: BorderSide(color: gold.withValues(alpha: 0.7), width: 1.5)),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.psychology_rounded, size: 22),
              const SizedBox(width: 8),
              Text(AppLocalizations.of(context)!.hifzSystemBtn, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              if (due > 0) ...[
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: cs.error, borderRadius: BorderRadius.circular(12)),
                  child: Text(AppLocaleUtils.formatDigits(due, Localizations.localeOf(context).languageCode), style: TextStyle(color: cs.onError, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ]),
          );
        },
      ),
    );
  }
}
