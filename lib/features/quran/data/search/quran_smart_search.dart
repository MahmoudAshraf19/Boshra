import 'quran_search_engine.dart';
import 'quran_search_intents.dart';
import 'quran_topics.dart';
import 'arabic_normalizer.dart';
import '../quran_meta.dart';

class SmartResult {
  final String query;
  final List<Shortcut> shortcuts;
  final List<TopicDef> topics;
  final bool isQuestion;

  /// Ayahs that answer the query directly (ayah reference, famous ayah): shown first.
  final List<int> pinned;
  final SearchOutcome outcome;
  const SmartResult({
    required this.query,
    required this.shortcuts,
    required this.topics,
    required this.isQuestion,
    required this.pinned,
    required this.outcome,
  });
  static const empty = SmartResult(
      query: '', shortcuts: [], topics: [], isQuestion: false, pinned: [], outcome: SearchOutcome.empty);
  bool get isEmpty => shortcuts.isEmpty && topics.isEmpty && pinned.isEmpty && outcome.hits.isEmpty;
}

/// One search box that understands intent: reference, surah, page/juz/hizb, famous ayah,
/// topic / question, or plain text.
class QuranSmartSearch {
  QuranSmartSearch(this.engine) : intents = QuranIntents(engine.source);
  final QuranSearchEngine engine;
  final QuranIntents intents;

  SmartResult run(
    String raw, {
    MatchMode mode = MatchMode.anywhere,
    SearchFilter filter = const SearchFilter(),
  }) {
    final q = raw.trim();
    if (q.isEmpty) return SmartResult.empty;
    final shortcuts = intents.parse(q);
    final topicQ = QuranTopics.match(q);

    final navOnly = shortcuts.any((s) =>
        s.kind == ShortcutKind.ayah ||
        s.kind == ShortcutKind.range ||
        s.kind == ShortcutKind.page ||
        s.kind == ShortcutKind.juz ||
        s.kind == ShortcutKind.hizb);

    final pinned = <int>[];
    for (final s in shortcuts) {
      if (s.pinsAyahs) {
        for (final r in s.refs) {
          final g = QuranMeta.globalAyah(r.$1, r.$2);
          if (!pinned.contains(g)) pinned.add(g);
        }
      }
    }

    var outcome = SearchOutcome.empty;
    if (!navOnly) {
      if (topicQ.isQuestion && topicQ.matches.isNotEmpty) {
        outcome = engine.search(topicQ.residual.join(' '), mode: mode, filter: filter, forceOr: true);
      } else {
        outcome = engine.search(q, mode: mode, filter: filter);
      }
    }
    return SmartResult(
      query: q,
      shortcuts: shortcuts,
      topics: [for (final m in topicQ.matches) m.topic],
      isQuestion: topicQ.isQuestion,
      pinned: pinned,
      outcome: outcome,
    );
  }

  /// Autocomplete rows (surah names, famous ayahs, topics) + frequent words for the last token.
  List<SearchSuggestion> suggest(String raw) {
    final base = intents.suggest(raw, limit: 5);
    final toks = raw.trim().split(RegExp(r'\s+'));
    final last = toks.isEmpty ? '' : toks.last;
    final words = engine.wordSuggestions(last, limit: 4);
    final head = toks.length > 1 ? '${toks.sublist(0, toks.length - 1).join(' ')} ' : '';
    return [
      ...base,
      for (final w in words)
        SearchSuggestion('word', w.$1, '${w.$2} آية', '$head${w.$1}'),
    ];
  }

  /// Topic → globals of its curated ayahs.
  static List<int> topicGlobals(TopicDef t) => [for (final r in t.refs) QuranMeta.globalAyah(r.$1, r.$2)];

  static String normalize(String s) => ArabicNormalizer.normalize(s);
}
