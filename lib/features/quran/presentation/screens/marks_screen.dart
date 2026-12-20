import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/marks/marks_store.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_text_source.dart';
import '../../data/quran_text_utils.dart';
import '../widgets/mark_editor_sheet.dart';
import 'quran_screen.dart';

/// All bookmarks / highlights / notes, filtered by collection.
class MarksScreen extends StatefulWidget {
  const MarksScreen({super.key});

  @override
  State<MarksScreen> createState() => _MarksScreenState();
}

class _MarksScreenState extends State<MarksScreen> {
  final _store = MarksStore.instance;
  String _filter = 'all';

  @override
  void initState() {
    super.initState();
    _store.load();
  }

  void _open(AyahMark m) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: m.surah, initialAyah: m.ayah)));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    return Scaffold(
      appBar: AppBar(title: Text(l10n.marksScreenTitle), centerTitle: true),
      body: AnimatedBuilder(
        animation: _store,
        builder: (context, _) {
          final list = _filter == 'all' ? _store.all : _store.inCollection(_filter);
          return Column(children: [
            SizedBox(
              height: 54,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text('${l10n.radioFilterAll} (${AppLocaleUtils.formatDigits(_store.all.length, lang)})'),
                      selected: _filter == 'all',
                      onSelected: (_) => setState(() => _filter = 'all'),
                    ),
                  ),
                  for (final c in _store.collections)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: GestureDetector(
                        onLongPress: c.builtin
                            ? null
                            : () async {
                                final ok = await showDialog<bool>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: Text(l10n.marksDeleteCollectionTitle),
                                    content: Text(l10n.marksDeleteCollectionBody),
                                    actions: [
                                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
                                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.deleteAction)),
                                    ],
                                  ),
                                );
                                if (ok == true) {
                                  await _store.removeCollection(c.id);
                                  if (_filter == c.id) setState(() => _filter = 'all');
                                }
                              },
                        child: ChoiceChip(
                          avatar: Icon(c.icon, size: 16),
                          label: Text('${ar ? c.ar : c.en} (${AppLocaleUtils.formatDigits(_store.countIn(c.id), lang)})'),
                          selected: _filter == c.id,
                          onSelected: (_) => setState(() => _filter = c.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.bookmarks_outlined, size: 56, color: cs.onSurfaceVariant),
                          const SizedBox(height: 12),
                          Text(
                              l10n.marksEmptyScreenHint,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: cs.onSurfaceVariant, height: 1.6)),
                        ]),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: list.length,
                      itemBuilder: (_, i) => _MarkCard(
                        mark: list[i],
                        onOpen: () => _open(list[i]),
                      ),
                    ),
            ),
          ]);
        },
      ),
    );
  }
}

class _MarkCard extends StatelessWidget {
  final AyahMark mark;
  final VoidCallback onOpen;
  const _MarkCard({required this.mark, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final surah = QuranTextSource.surah(mark.surah);
    final ayah = surah.ayahs[mark.ayah - 1];
    final text = QuranText.stripBismillah(ayah.text, surahNumber: mark.surah, ayahNumber: mark.ayah);
    final col = MarksStore.instance.collectionOf(mark.collection);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(width: 6, color: mark.color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 6, 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text('${surah.name} · ${l10n.ayahLabel} ${AppLocaleUtils.formatDigits(mark.ayah, lang)}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
                    ),
                    Icon(col.icon, size: 14, color: cs.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(ar ? col.ar : col.en, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
                    PopupMenuButton<String>(
                      onSelected: (v) async {
                        if (v == 'edit') {
                          await showMarkEditor(context, surah: mark.surah, ayah: mark.ayah);
                        } else if (v == 'play') {
                          await ReaderPlayback.instance.playFrom(mark.surah, mark.ayah, arabic: ar);
                          onOpen();
                        } else if (v == 'del') {
                          await MarksStore.instance.remove(mark.surah, mark.ayah);
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(value: 'edit', child: Text(l10n.editAction)),
                        PopupMenuItem(value: 'play', child: Text(l10n.marksListenAndFollow)),
                        PopupMenuItem(value: 'del', child: Text(l10n.deleteAction)),
                      ],
                    ),
                  ]),
                  Text(text,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 22, height: 1.8)),
                  if (mark.note.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: mark.color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(Icons.sticky_note_2_rounded, size: 16, color: mark.color),
                        const SizedBox(width: 6),
                        Expanded(child: Text(mark.note, style: const TextStyle(height: 1.4))),
                      ]),
                    ),
                  ],
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
