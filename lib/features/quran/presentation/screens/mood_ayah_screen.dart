import 'package:flutter/material.dart';
import '../../../gratitude/presentation/screens/gratitude_screen.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/mood/mood_ayahs.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_text_source.dart';
import '../../data/quran_text_utils.dart';
import '../widgets/ayah_share_picker.dart';
import '../widgets/mark_editor_sheet.dart';
import 'quran_screen.dart';

/// "Ayah for your mood": pick how you feel, get ayahs chosen for it.
class MoodAyahScreen extends StatefulWidget {
  const MoodAyahScreen({super.key});

  @override
  State<MoodAyahScreen> createState() => _MoodAyahScreenState();
}

class _MoodAyahScreenState extends State<MoodAyahScreen> {
  MoodDef? _mood;
  int _shift = 0;

  /// The first ayah rotates every day, so coming back tomorrow shows something new.
  List<(int, int)> _ordered(MoodDef m) {
    final day = DateTime.now().difference(DateTime(2024, 1, 1)).inDays;
    final k = (day + _shift) % m.ayahs.length;
    return [...m.ayahs.sublist(k), ...m.ayahs.sublist(0, k)];
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final mood = _mood;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moodAyahTitle),
        centerTitle: true,
        leading: mood == null ? null : IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => setState(() => _mood = null)),
      ),
      body: mood == null
          ? ListView(padding: const EdgeInsets.all(20), children: [
              Text(l10n.moodHowDoYouFeel,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(l10n.moodChooseSub,
                  style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  for (final m in MoodAyahs.all)
                    InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => setState(() {
                        _mood = m;
                        _shift = 0;
                      }),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: m.color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(18)),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(m.icon, color: m.color, size: 30),
                          const SizedBox(height: 8),
                          Text(ar ? m.ar : m.en, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ]),
                      ),
                    ),
                ],
              ),
            ])
          : ListView(padding: const EdgeInsets.all(16), children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: mood.color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(18)),
                child: Row(children: [
                  Icon(mood.icon, color: mood.color, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(ar ? mood.introAr : mood.introEn, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, height: 1.4)),
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              if (mood.id == 'gratitude')
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.favorite_border_rounded),
                    label: Text(l10n.moodWriteGratitude),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GratitudeScreen())),
                  ),
                ),
              for (final r in _ordered(mood)) _AyahCard(surah: r.$1, ayah: r.$2, color: mood.color),
              const SizedBox(height: 8),
              Center(
                child: TextButton.icon(
                  icon: const Icon(Icons.shuffle_rounded),
                  label: Text(l10n.moodShuffle),
                  onPressed: () => setState(() => _shift++),
                ),
              ),
            ]),
    );
  }
}

class _AyahCard extends StatelessWidget {
  final int surah;
  final int ayah;
  final Color color;
  const _AyahCard({required this.surah, required this.ayah, required this.color});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final s = QuranTextSource.surah(surah);
    final a = s.ayahs[ayah - 1];
    final text = QuranText.stripBismillah(a.text, surahNumber: surah, ayahNumber: ayah);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('﴿ $text ﴾',
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 26, height: 2)),
          const SizedBox(height: 8),
          Text('${s.name} · ${AppLocaleUtils.formatDigits(ayah, lang)}', textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
          const Divider(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _Act(Icons.menu_book_rounded, l10n.khatmaContinueBtn, () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: surah, initialAyah: ayah)));
            }),
            _Act(Icons.play_circle_rounded, l10n.listen, () async {
              try {
                await ReaderPlayback.instance.playSingle(surah, ayah, arabic: ar);
              } catch (_) {
                if (context.mounted) AppFeedback.message(context, l10n.moodAudioError, isError: true);
              }
            }),
            _Act(Icons.bookmark_add_rounded, l10n.save, () => showMarkEditor(context, surah: surah, ayah: ayah)),
            _Act(Icons.share_rounded, l10n.shareOption, () => showAyahSharePicker(context, ayah: a, surah: s)),
          ]),
        ]),
      ),
    );
  }
}

class _Act extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _Act(this.icon, this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(children: [
          Icon(icon, color: cs.primary),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11)),
        ]),
      ),
    );
  }
}
