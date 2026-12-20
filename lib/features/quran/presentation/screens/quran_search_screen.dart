import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/marks/marks_store.dart';
import '../../data/mood/mood_ayahs.dart';
import '../../data/models/quran_models.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_hizb_service.dart';
import '../../data/quran_meta.dart';
import '../../data/quran_text_source.dart';
import '../../data/search/arabic_normalizer.dart';
import '../../data/search/quran_search_engine.dart';
import '../../data/search/quran_search_intents.dart';
import '../../data/search/quran_search_service.dart';
import '../../data/search/quran_smart_search.dart';
import '../../data/search/quran_topics.dart';
import '../../data/search/quran_voice_search.dart';
import '../../data/search/search_stores.dart';
import '../widgets/ayah_actions_sheet.dart';
import '../widgets/quran_search_widgets.dart';
import 'quran_screen.dart';

enum _Scope { all, marks, shared }

/// Smart Quran search: one box that understands references, surah names, pages / juz / hizb,
/// famous ayahs, topics and moods, plain words (stem / fuzzy / phonetic / phrases / AND / OR),
/// start- or end-of-ayah, voice, similar ayahs, comparison, statistics and my own marks.
class QuranSearchScreen extends StatefulWidget {
  final String? initialQuery;
  const QuranSearchScreen({super.key, this.initialQuery});

  @override
  State<QuranSearchScreen> createState() => _QuranSearchScreenState();
}

class _QuranSearchScreenState extends State<QuranSearchScreen> {
  final _search = QuranSearch.instance;
  final _c = TextEditingController();
  final _focus = FocusNode();
  Timer? _deb;

  bool _ready = false;
  SmartResult _res = SmartResult.empty;
  List<SearchHit> _visible = const [];
  List<AyahMark> _markExtras = const [];
  List<SearchSuggestion> _sug = const [];
  bool _showSug = false;

  MatchMode _mode = MatchMode.anywhere;
  _Scope _scope = _Scope.all;
  int? _fSurah;
  int? _fJuz;
  bool? _fMakki;
  List<int> _shared = const [];

  int _shown = 40;
  bool _voice = false;
  int? _compareA;
  final Set<int> _ctxOpen = {};
  final Set<String> _open = {};

  QuranSearchEngine get _e => _search.engine;

  static const _moodWords = {
    'anxiety': ['قلق', 'خايف', 'خوف', 'متوتر', 'توتر', 'خائف', 'قلقان', 'رعب'],
    'sadness': ['حزين', 'حزن', 'زعلان', 'مكتئب', 'هم', 'بكاء', 'ضايق', 'مهموم'],
    'gratitude': ['شاكر', 'شكر', 'الحمدلله', 'ممتن', 'فرحان'],
    'exam': ['امتحان', 'امتحانات', 'مذاكره', 'دراسه', 'نجاح'],
    'repent': ['ذنب', 'ذنوب', 'توبه', 'تبت', 'ندمان', 'اخطات', 'معصيه'],
    'provision': ['رزق', 'فلوس', 'ديون', 'مال', 'محتاج', 'ضيق'],
    'patience': ['صبر', 'ابتلاء', 'بلاء', 'مصيبه', 'صابر'],
    'closeness': ['وحيد', 'وحده', 'غربه', 'لوحدي', 'وحشه'],
    'steadfast': ['ثبات', 'هدايه', 'ثابت', 'ضلال', 'حيره'],
  };

  @override
  void initState() {
    super.initState();
    SearchHistoryStore.instance.load();
    MarksStore.instance.load().then((_) => mounted ? setState(() {}) : null);
    SharedAyahsLog.all().then((v) => _shared = v);
    if (widget.initialQuery != null) _c.text = widget.initialQuery!;
    _search.ensureReady().then((_) {
      if (!mounted) return;
      setState(() => _ready = true);
      if (_c.text.trim().isNotEmpty) _run();
    });
  }

  @override
  void dispose() {
    _deb?.cancel();
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  // ───────────────────────── search plumbing ─────────────────────────
  int get _activeFilters => (_fSurah != null ? 1 : 0) + (_fJuz != null ? 1 : 0) + (_fMakki != null ? 1 : 0);

  SearchFilter _filter() {
    Set<int>? only;
    if (_scope == _Scope.marks) only = MarksStore.instance.all.map((m) => m.global).toSet();
    if (_scope == _Scope.shared) only = _shared.toSet();
    return SearchFilter(surah: _fSurah, juz: _fJuz, makki: _fMakki, onlyGlobals: only);
  }

  void _onChanged(String t) {
    _voice = false;
    if (!_ready) return;
    setState(() {
      _sug = t.trim().isEmpty ? const [] : _search.smart.suggest(t);
      _showSug = true;
    });
    _deb?.cancel();
    _deb = Timer(const Duration(milliseconds: 220), () {
      if (mounted) _run();
    });
  }

  void _run({bool addHistory = false}) {
    if (!_ready) return;
    final q = _c.text.trim();
    final r = q.isEmpty ? SmartResult.empty : _search.smart.run(q, mode: _mode, filter: _filter());
    final pinned = r.pinned.toSet();
    final vis = [for (final h in r.outcome.hits) if (!pinned.contains(h.global)) h];
    // marks whose NOTE / collection matches but whose text did not
    final extras = <AyahMark>[];
    if (q.length >= 2) {
      final toks = ArabicNormalizer.tokens(ArabicNormalizer.normalize(q));
      final inHits = {for (final h in r.outcome.hits) h.global, ...pinned};
      for (final m in MarksStore.instance.all) {
        if (inHits.contains(m.global) || toks.isEmpty) continue;
        final hay = '${ArabicNormalizer.normalize(m.note)} ${ArabicNormalizer.normalize(MarksStore.instance.collectionOf(m.collection).ar)}';
        if (toks.every(hay.contains)) extras.add(m);
        if (extras.length >= 8) break;
      }
    }
    setState(() {
      _res = r;
      _visible = vis;
      _markExtras = extras;
      _shown = _voice ? 5 : 40;
      _showSug = false;
      if (r.isQuestion && r.topics.isNotEmpty) _open.add('topic:${r.topics.first.id}');
    });
    if (addHistory && q.isNotEmpty && !r.isEmpty) SearchHistoryStore.instance.add(q);
  }

  void _setQuery(String q, {bool history = true}) {
    _c.text = q;
    _c.selection = TextSelection.collapsed(offset: q.length);
    _voice = false;
    _run(addHistory: history);
  }

  // ───────────────────────── navigation / actions ─────────────────────────
  void _openAyah(int surah, int ayah) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: surah, initialAyah: ayah)));
  }

  Future<void> _openShortcut(Shortcut s) async {
    if (s.kind == ShortcutKind.hizb) {
      final list = await QuranHizbService.load();
      HizbMetaModel? pick;
      for (final h in list) {
        if (h.number <= s.hizb!) pick = h;
      }
      pick ??= list.isNotEmpty ? list.first : null;
      if (pick != null && mounted) _openAyah(pick.surah, pick.ayah);
      return;
    }
    final t = s.target(_e.source);
    if (t != null) _openAyah(t.$1, t.$2);
  }

  Future<void> _play(int g) async {
    final (s, a) = QuranMeta.fromGlobal(g);
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    try {
      await ReaderPlayback.instance.playFrom(s, a, arabic: ar);
    } catch (_) {
      if (mounted) AppFeedback.message(context, AppLocalizations.of(context)!.searchRecitationFailed, isError: true);
    }
  }

  void _more(int g) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final surah = QuranTextSource.surah(s);
    showAyahActionsSheet(context, ayah: surah.ayahs[a - 1], surah: surah);
  }

  void _compare(int g) {
    if (_compareA == null) {
      setState(() => _compareA = g);
      AppFeedback.message(context, AppLocalizations.of(context)!.searchPickSecondCompare);
    } else if (_compareA == g) {
      setState(() => _compareA = null);
    } else {
      final a = _compareA!;
      setState(() => _compareA = null);
      showAyahCompareSheet(context, _e, a, g);
    }
  }

  void _similar(int g) => showSimilarAyahsSheet(
        context,
        _e,
        g,
        onOpen: (x) {
          final (s, a) = QuranMeta.fromGlobal(x);
          _openAyah(s, a);
        },
        onCompare: (a, b) => showAyahCompareSheet(context, _e, a, b),
      );

  Future<void> _voiceSearch() async {
    FocusScope.of(context).unfocus();
    final ok = await _ensureVoiceMicConsent();
    if (!ok || !mounted) return;
    final text = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => const _VoiceSheet(),
    );
    if (text != null && text.trim().isNotEmpty && mounted) {
      _c.text = text.trim();
      _voice = true;
      _run(addHistory: true);
    }
  }

  Future<bool> _ensureVoiceMicConsent() async {
    final prefs = await SharedPreferences.getInstance();
    const consentKey = 'quran_voice_mic_consent_v1';
    final alreadyConsented = prefs.getBool(consentKey) ?? false;
    final status = await Permission.microphone.status;
    if (alreadyConsented && status.isGranted) return true;
    if (!mounted) return false;

    final granted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MicConsentSheet(initialStatus: status),
    );
    if (granted == true) {
      await prefs.setBool(consentKey, true);
      return true;
    }
    return false;
  }

  void _openFilters() {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    int? s = _fSurah, j = _fJuz;
    int m = _fMakki == null ? 0 : (_fMakki! ? 1 : 2);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, 18 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.searchFilterResults, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            DropdownButtonFormField<int?>(
              value: s,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.searchSurahLabel, border: const OutlineInputBorder()),
              items: [
                DropdownMenuItem<int?>(value: null, child: Text(l10n.searchAllSurahs)),
                for (var i = 1; i <= 114; i++) DropdownMenuItem<int?>(value: i, child: Text('${AppLocaleUtils.formatDigits(i, lang)} · ${_e.source.surahNameAr(i)}')),
              ],
              onChanged: (v) => setS(() => s = v),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int?>(
              value: j,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.searchJuzLabel, border: const OutlineInputBorder()),
              items: [
                DropdownMenuItem<int?>(value: null, child: Text(l10n.searchAllJuz)),
                for (var i = 1; i <= 30; i++) DropdownMenuItem<int?>(value: i, child: Text('${l10n.searchJuzLabel} ${AppLocaleUtils.formatDigits(i, lang)}')),
              ],
              onChanged: (v) => setS(() => j = v),
            ),
            const SizedBox(height: 12),
            SegmentedButton<int>(
              segments: [
                ButtonSegment(value: 0, label: Text(l10n.radioFilterAll)),
                ButtonSegment(value: 1, label: Text(l10n.searchMakki)),
                ButtonSegment(value: 2, label: Text(l10n.searchMadani)),
              ],
              selected: {m},
              onSelectionChanged: (v) => setS(() => m = v.first),
            ),
            const SizedBox(height: 16),
            Row(children: [
              TextButton(
                onPressed: () {
                  setS(() {
                    s = null;
                    j = null;
                    m = 0;
                  });
                },
                child: Text(l10n.clearAction),
              ),
              const Spacer(),
              FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _fSurah = s;
                    _fJuz = j;
                    _fMakki = m == 0 ? null : m == 1;
                  });
                  _run();
                },
                child: Text(l10n.applyAction),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  // ───────────────────────── UI ─────────────────────────
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _c,
          focusNode: _focus,
          autofocus: widget.initialQuery == null,
          textInputAction: TextInputAction.search,
          onChanged: _onChanged,
          onSubmitted: (_) => _run(addHistory: true),
          decoration: InputDecoration(
            hintText: l10n.searchBoxHint,
            border: InputBorder.none,
            suffixIcon: _c.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      _c.clear();
                      _voice = false;
                      _run();
                    },
                  ),
          ),
        ),
        actions: [
          IconButton(
            tooltip: l10n.searchVoiceTip,
            icon: const Icon(Icons.mic_rounded),
            onPressed: _ready ? _voiceSearch : null,
          ),
          IconButton(
            tooltip: l10n.searchFilterTip,
            icon: Badge(isLabelVisible: _activeFilters > 0, label: Text('$_activeFilters'), child: const Icon(Icons.tune_rounded)),
            onPressed: _ready ? _openFilters : null,
          ),
        ],
      ),
      body: !_ready
          ? Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 14),
                Text(l10n.searchPreparingIndex, style: TextStyle(color: cs.onSurfaceVariant)),
              ]),
            )
          : Column(children: [
              _controls(cs, l10n),
              if (_compareA != null) _compareBanner(cs, l10n),
              Expanded(child: _body(cs, l10n)),
            ]),
    );
  }

  Widget _controls(ColorScheme cs, AppLocalizations l10n) {
    Widget chip(String label, bool sel, VoidCallback f) => Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: ChoiceChip(label: Text(label), selected: sel, onSelected: (_) => f()),
        );
    return SizedBox(
      height: 46,
      child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), children: [
        chip(l10n.searchModeAnywhere, _mode == MatchMode.anywhere, () {
          setState(() => _mode = MatchMode.anywhere);
          _run();
        }),
        chip(l10n.searchModeStartsWith, _mode == MatchMode.startsWith, () {
          setState(() => _mode = MatchMode.startsWith);
          _run();
        }),
        chip(l10n.searchModeEndsWith, _mode == MatchMode.endsWith, () {
          setState(() => _mode = MatchMode.endsWith);
          _run();
        }),
        Container(width: 1, margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 6), color: cs.outlineVariant),
        chip(l10n.searchScopeWholeQuran, _scope == _Scope.all, () {
          setState(() => _scope = _Scope.all);
          _run();
        }),
        chip(l10n.marksScreenTitle, _scope == _Scope.marks, () {
          setState(() => _scope = _Scope.marks);
          _run();
        }),
        chip(l10n.searchScopeSharedByMe, _scope == _Scope.shared, () async {
          _shared = await SharedAyahsLog.all();
          if (!mounted) return;
          setState(() => _scope = _Scope.shared);
          _run();
        }),
        if (_fSurah != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: InputChip(
              label: Text(_e.source.surahNameAr(_fSurah!)),
              onDeleted: () {
                setState(() => _fSurah = null);
                _run();
              },
            ),
          ),
        if (_fJuz != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: InputChip(
              label: Text('${l10n.searchJuzLabel} $_fJuz'),
              onDeleted: () {
                setState(() => _fJuz = null);
                _run();
              },
            ),
          ),
        if (_fMakki != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: InputChip(
              label: Text(_fMakki! ? l10n.searchMakki : l10n.searchMadani),
              onDeleted: () {
                setState(() => _fMakki = null);
                _run();
              },
            ),
          ),
      ]),
    );
  }

  Widget _compareBanner(ColorScheme cs, AppLocalizations l10n) {
    final (s, a) = QuranMeta.fromGlobal(_compareA!);
    final lang = Localizations.localeOf(context).languageCode;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(Icons.compare_arrows_rounded, color: cs.primary, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            l10n.searchCompareBanner(_e.source.surahNameAr(s), AppLocaleUtils.formatDigits(a, lang)),
            style: const TextStyle(fontSize: 13),
          ),
        ),
        IconButton(visualDensity: VisualDensity.compact, icon: const Icon(Icons.close_rounded, size: 18), onPressed: () => setState(() => _compareA = null)),
      ]),
    );
  }

  Widget _card(int g, {Set<String> hl = const {}}) {
    final mk = MarksStore.instance.markByGlobal(g);
    return AyahResultCard(
      engine: _e,
      global: g,
      highlight: hl,
      markColor: mk?.color,
      note: mk?.note,
      compareArmed: _compareA == g,
      contextOpen: _ctxOpen.contains(g),
      onOpen: () {
        final (s, a) = QuranMeta.fromGlobal(g);
        _openAyah(s, a);
      },
      onPlay: () => _play(g),
      onMore: () => _more(g),
      onSimilar: () => _similar(g),
      onCompare: () => _compare(g),
      onToggleContext: () => setState(() => _ctxOpen.contains(g) ? _ctxOpen.remove(g) : _ctxOpen.add(g)),
    );
  }

  Widget _body(ColorScheme cs, AppLocalizations l10n) {
    final q = _c.text.trim();
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';

    // browse mode: no text but "my marks" / "shared" scope
    if (q.isEmpty && _scope != _Scope.all) {
      final globals = _scope == _Scope.marks ? MarksStore.instance.all.map((m) => m.global).toList() : _shared;
      final f = _filter();
      final list = [
        for (final g in globals)
          if (_passes(g, f)) g
      ];
      if (list.isEmpty) {
        return _empty(Icons.bookmarks_outlined, _scope == _Scope.marks ? l10n.searchNoMarksYet : l10n.searchNoSharedYet,
            l10n.searchScopeEmptySub);
      }
      return ListView.builder(itemCount: list.length, itemBuilder: (_, i) => _card(list[i]));
    }

    if (q.isEmpty) return _home(cs, l10n);

    final out = _res.outcome;
    final prefix = <Widget>[];

    if (_showSug && _sug.isNotEmpty) {
      prefix.add(Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(children: [
          for (final s in _sug)
            ListTile(
              dense: true,
              leading: Icon(_sugIcon(s.kind), size: 20, color: cs.primary),
              title: Text(s.label),
              subtitle: s.sub.isEmpty ? null : Text(s.sub, style: const TextStyle(fontSize: 12)),
              onTap: () => _setQuery(s.query),
            ),
        ]),
      ));
    }

    if (_compareA == null && _voice) {
      prefix.add(Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Text(l10n.searchVoiceClosest(_c.text),
            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
      ));
    }

    if (out.didYouMean != null) {
      prefix.add(Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        color: const Color(0xFFDDA15E).withValues(alpha: 0.15),
        elevation: 0,
        child: ListTile(
          dense: true,
          leading: const Icon(Icons.spellcheck_rounded, color: Color(0xFFDDA15E)),
          title: Text(l10n.searchDidYouMean(out.didYouMean!)),
          onTap: () => _setQuery(out.didYouMean!),
        ),
      ));
    }

    for (final s in _res.shortcuts) {
      prefix.add(_shortcutCard(s, cs, l10n));
    }

    for (final t in _res.topics) {
      prefix.add(_curated('topic:${t.id}', ar ? t.ar : t.en, Icons.auto_awesome_rounded, cs.primary, QuranSmartSearch.topicGlobals(t), l10n, lang));
    }
    for (final m in _moodsFor(q)) {
      prefix.add(_curated('mood:${m.id}', l10n.searchForMoodPrefix(ar ? m.ar : m.en), m.icon, m.color,
          [for (final r in m.ayahs) QuranMeta.globalAyah(r.$1, r.$2)], l10n, lang));
    }

    if (_res.pinned.isNotEmpty) {
      prefix.add(_header(l10n.searchDirectResult));
      for (final g in _res.pinned) {
        prefix.add(_card(g));
      }
    }

    if (out.stats != null) {
      final w = out.tokens.isNotEmpty ? out.tokens.first : q.replaceAll('"', '');
      prefix.add(WordStatsCard(
        engine: _e,
        word: w,
        stats: out.stats!,
        onSurahTap: (s) {
          setState(() => _fSurah = s);
          _run();
        },
      ));
    }

    if (_markExtras.isNotEmpty) {
      prefix.add(_header(l10n.searchFromMarksNotes));
      for (final m in _markExtras) {
        prefix.add(_card(m.global));
      }
    }

    if (out.hits.isNotEmpty) {
      final countStr = AppLocaleUtils.formatDigits(out.hits.length, lang);
      final label = out.partial
          ? l10n.searchPartialResults(countStr)
          : l10n.searchResultsCount(countStr);
      prefix.add(_header(label));
    }

    final nothing = _res.shortcuts.isEmpty && _res.topics.isEmpty && _res.pinned.isEmpty && out.hits.isEmpty && _markExtras.isEmpty && _moodsFor(q).isEmpty;
    if (nothing && !(_showSug && _sug.isNotEmpty)) {
      return _empty(Icons.search_off_rounded, l10n.radioNoResults,
          l10n.searchNoResultsSub);
    }

    final count = _visible.length < _shown ? _visible.length : _shown;
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: prefix)),
      SliverList.builder(
        itemCount: count,
        itemBuilder: (_, i) => _card(_visible[i].global, hl: out.highlight),
      ),
      SliverToBoxAdapter(
        child: _visible.length > count
            ? Padding(
                padding: const EdgeInsets.all(16),
                child: OutlinedButton(
                  onPressed: () => setState(() => _shown += 40),
                  child: Text(l10n.searchShowMore(AppLocaleUtils.formatDigits(_visible.length - count, lang))),
                ),
              )
            : const SizedBox(height: 24),
      ),
    ]);
  }

  bool _passes(int g, SearchFilter f) {
    final (s, _) = QuranMeta.fromGlobal(g);
    if (f.surah != null && s != f.surah) return false;
    if (f.makki != null && _e.source.isMakki(s) != f.makki) return false;
    if (f.juz != null && _e.juzOf(g) != f.juz) return false;
    return true;
  }

  Widget _header(String t) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 2),
        child: Text(t, style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurfaceVariant)),
      );

  IconData _sugIcon(String k) {
    switch (k) {
      case 'surah':
        return Icons.menu_book_rounded;
      case 'famous':
        return Icons.star_rounded;
      case 'topic':
        return Icons.auto_awesome_rounded;
      default:
        return Icons.search_rounded;
    }
  }

  Widget _shortcutCard(Shortcut s, ColorScheme cs, AppLocalizations l10n) {
    IconData icon;
    switch (s.kind) {
      case ShortcutKind.surah:
        icon = Icons.menu_book_rounded;
        break;
      case ShortcutKind.page:
        icon = Icons.description_outlined;
        break;
      case ShortcutKind.juz:
      case ShortcutKind.hizb:
        icon = Icons.view_agenda_outlined;
        break;
      case ShortcutKind.famous:
        icon = Icons.star_rounded;
        break;
      default:
        icon = Icons.my_location_rounded;
    }
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      color: cs.primary.withValues(alpha: 0.09),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: cs.primary),
        title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: s.subtitle.isEmpty ? null : Text(s.subtitle),
        trailing: s.kind == ShortcutKind.surah
            ? Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(
                  tooltip: l10n.searchSurahWordsTip,
                  icon: const Icon(Icons.format_list_numbered_rounded),
                  onPressed: () => showSurahWordsSheet(context, _e, s.surah!, onWord: (w) {
                    setState(() => _fSurah = s.surah);
                    _setQuery(w, history: false);
                  }),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              ])
            : const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: () => _openShortcut(s),
      ),
    );
  }

  Widget _curated(String key, String title, IconData icon, Color color, List<int> globals, AppLocalizations l10n, String lang) {
    final open = _open.contains(key);
    return Column(children: [
      Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        elevation: 0,
        color: color.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          leading: Icon(icon, color: color),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(l10n.searchCuratedAyahsCount(AppLocaleUtils.formatDigits(globals.length, lang))),
          trailing: Icon(open ? Icons.expand_less_rounded : Icons.expand_more_rounded),
          onTap: () => setState(() => open ? _open.remove(key) : _open.add(key)),
        ),
      ),
      if (open) for (final g in globals) _card(g),
    ]);
  }

  List<MoodDef> _moodsFor(String q) {
    final toks = ArabicNormalizer.tokens(ArabicNormalizer.normalize(q));
    if (toks.isEmpty || toks.length > 5) return const [];
    final out = <MoodDef>[];
    for (final m in MoodAyahs.all) {
      final kws = (_moodWords[m.id] ?? const <String>[]).map(ArabicNormalizer.normalize).toSet();
      if (toks.any((t) => kws.contains(t) || kws.contains(ArabicNormalizer.stem(t)))) out.add(m);
    }
    return out.take(2).toList();
  }

  Widget _empty(IconData i, String t, String sub) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(i, size: 56, color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(sub, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ]),
        ),
      );

  /// Empty query: history, moods, topics, and examples of what the box understands.
  Widget _home(ColorScheme cs, AppLocalizations l10n) {
    final hist = SearchHistoryStore.instance;
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    return ListenableBuilder(
      listenable: hist,
      builder: (_, __) => ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        if (hist.items.isNotEmpty) ...[
          Row(children: [
            Expanded(child: Text(l10n.searchRecentTitle, style: const TextStyle(fontWeight: FontWeight.bold))),
            TextButton(onPressed: hist.clear, child: Text(l10n.clearAction)),
          ]),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (final h in hist.items)
              InputChip(label: Text(h), onPressed: () => _setQuery(h), onDeleted: () => hist.remove(h)),
          ]),
          const SizedBox(height: 16),
        ],
        Text(l10n.searchTryTyping, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 6, children: [
          for (final ex in [
            ('2:255', 'ref'),
            ('آية الكرسي', 'famous'),
            ('الكهف', 'surah'),
            ('صفحة 50', 'page'),
            ('جزء 30', 'juz'),
            ('"الرحمن الرحيم"', 'phrase'),
            ('تبدأ بـ ولا تقربوا', 'start'),
            ('آيات عن بر الوالدين', 'topic'),
            ('الصبر', 'word'),
          ])
            ActionChip(label: Text(ex.$1), onPressed: () => _setQuery(ex.$1.replaceAll('بـ ', 'ب '))),
        ]),
        const SizedBox(height: 18),
        Text(l10n.searchByMoodTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 6, children: [
          for (final m in MoodAyahs.all)
            ActionChip(
              avatar: Icon(m.icon, size: 18, color: m.color),
              label: Text(ar ? m.ar : m.en),
              onPressed: () {
                _open.add('mood:${m.id}');
                _setQuery((_moodWords[m.id] ?? [m.ar]).first, history: false);
              },
            ),
        ]),
        const SizedBox(height: 18),
        Text(l10n.searchTopicsTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 6, children: [
          for (final t in QuranTopics.all) ActionChip(label: Text(ar ? t.ar : t.en), onPressed: () => _setQuery(t.ar)),
        ]),
        const SizedBox(height: 18),
        ListTile(
          leading: const Icon(Icons.mic_rounded),
          title: Text(l10n.searchVoiceTileTitle),
          subtitle: Text(l10n.searchVoiceTileSub),
          onTap: _voiceSearch,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ]),
    );
  }
}

/// Friendly first-time consent sheet before requesting the system microphone permission.
class _MicConsentSheet extends StatefulWidget {
  final PermissionStatus initialStatus;
  const _MicConsentSheet({required this.initialStatus});

  @override
  State<_MicConsentSheet> createState() => _MicConsentSheetState();
}

class _MicConsentSheetState extends State<_MicConsentSheet> {
  late PermissionStatus _status = widget.initialStatus;
  bool _requesting = false;
  bool _deniedOnce = false;

  Future<void> _allow() async {
    if (_requesting) return;
    setState(() => _requesting = true);
    final res = await Permission.microphone.request();
    if (!mounted) return;
    if (res.isGranted) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _status = res;
      _requesting = false;
      _deniedOnce = true;
    });
  }

  Future<void> _openSettings() async {
    await openAppSettings();
    if (!mounted) return;
    final res = await Permission.microphone.status;
    if (!mounted) return;
    if (res.isGranted) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = res);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? AppColors.darkSurface : AppColors.lightBackground;
    final cardBg = isDark ? AppColors.darkElevatedSurface : AppColors.lightSurface;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final gold = isDark ? AppColors.darkGoldenAccent : AppColors.lightGoldenAccent;
    final mainText = isDark ? AppColors.darkMainText : AppColors.lightMainText;
    final subText = isDark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText;
    final divider = isDark ? AppColors.darkDivider : AppColors.lightDivider;
    final errColor = isDark ? AppColors.darkError : AppColors.lightError;
    final permDenied = _status.isPermanentlyDenied || _status.isRestricted;

    Widget trustPill(IconData icon, String label) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: (isDark ? Colors.white : primary).withValues(alpha: isDark ? 0.07 : 0.09),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: primary.withValues(alpha: 0.22)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13.5, color: gold),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: mainText),
              ),
            ],
          ),
        );

    Widget infoRow({
      required IconData icon,
      required Color accent,
      required String title,
      required String subtitle,
    }) =>
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 20, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: mainText),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12.5, height: 1.45, color: subText),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

    return Container(
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: divider, width: 1.2)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 18 + MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: subText.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),

              // Hero card (Boshra olive + gold aesthetic)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            AppColors.darkPrimaryDark.withValues(alpha: 0.34),
                            AppColors.darkElevatedSurface,
                          ]
                        : [
                            AppColors.lightSurface,
                            AppColors.lightGoldenAccent.withValues(alpha: 0.16),
                          ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: gold.withValues(alpha: isDark ? 0.28 : 0.38)),
                ),
                child: Column(
                  children: [
                    // Layered glowing mic emblem
                    Container(
                      width: 74,
                      height: 74,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: gold.withValues(alpha: 0.14),
                        border: Border.all(color: gold.withValues(alpha: 0.35), width: 1.2),
                      ),
                      alignment: Alignment.center,
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? [AppColors.darkGoldenAccent, AppColors.darkTerracottaAccent]
                                : [AppColors.lightPrimary, AppColors.lightPrimaryDark],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? gold : primary).withValues(alpha: 0.35),
                              blurRadius: 14,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.mic_rounded, size: 28, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.micConsentTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18.5, fontWeight: FontWeight.w800, color: mainText),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      l10n.micConsentSub,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, height: 1.45, color: subText),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.center,
                      children: [
                        trustPill(Icons.lock_outline_rounded, l10n.micPillNoRecord),
                        trustPill(Icons.bolt_rounded, l10n.micPillInstant),
                        trustPill(Icons.verified_user_outlined, l10n.micPillOptional),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Privacy guarantees card
              Container(
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: divider),
                ),
                child: Column(
                  children: [
                    infoRow(
                      icon: Icons.record_voice_over_rounded,
                      accent: primary,
                      title: l10n.micRow1Title,
                      subtitle: l10n.micRow1Sub,
                    ),
                    Divider(height: 1, indent: 64, color: divider),
                    infoRow(
                      icon: Icons.shield_outlined,
                      accent: gold,
                      title: l10n.micRow2Title,
                      subtitle: l10n.micRow2Sub,
                    ),
                    Divider(height: 1, indent: 64, color: divider),
                    infoRow(
                      icon: Icons.tune_rounded,
                      accent: isDark ? AppColors.darkSuccess : AppColors.lightSuccess,
                      title: l10n.micRow3Title,
                      subtitle: l10n.micRow3Sub,
                    ),
                  ],
                ),
              ),

              if (permDenied) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: errColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: errColor.withValues(alpha: 0.30)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline_rounded, size: 18, color: errColor),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.micPermDeniedBanner,
                          style: TextStyle(fontSize: 12.5, height: 1.4, color: mainText),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else if (_deniedOnce) ...[
                const SizedBox(height: 10),
                Text(
                  l10n.micDeniedOnceNote,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: errColor, fontWeight: FontWeight.w600),
                ),
              ],

              const SizedBox(height: 16),

              // Primary modern gradient pill button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [AppColors.darkGoldenAccent, AppColors.darkTerracottaAccent]
                          : [AppColors.lightPrimary, AppColors.lightPrimaryDark],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (isDark ? gold : primary).withValues(alpha: 0.32),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(26),
                      onTap: _requesting
                          ? null
                          : () {
                              HapticFeedback.selectionClick();
                              if (permDenied) {
                                _openSettings();
                              } else {
                                _allow();
                              }
                            },
                      child: Center(
                        child: _requesting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    permDenied ? Icons.settings_rounded : Icons.mic_rounded,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    permDenied
                                        ? l10n.micOpenSettingsBtn
                                        : l10n.micAllowBtn,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                style: TextButton.styleFrom(foregroundColor: subText),
                child: Text(
                  l10n.notNowAction,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet that listens and returns the recognised words.
class _VoiceSheet extends StatefulWidget {
  const _VoiceSheet();
  @override
  State<_VoiceSheet> createState() => _VoiceSheetState();
}

class _VoiceSheetState extends State<_VoiceSheet> {
  final _v = QuranVoiceSearch();
  String _words = '';
  double _level = 0;
  String? _err;

  @override
  void initState() {
    super.initState();
    _go();
  }

  Future<void> _go() async {
    final ok = await _v.init();
    if (!mounted) return;
    if (!ok) {
      setState(() => _err = AppLocalizations.of(context)!.voiceUnavailableErr);
      return;
    }
    await _v.start(
      onResult: (w, fin) {
        if (!mounted) return;
        setState(() => _words = w);
        if (fin && w.trim().isNotEmpty) Navigator.pop(context, w);
      },
      onLevel: (l) {
        if (mounted) setState(() => _level = l);
      },
    );
  }

  @override
  void dispose() {
    _v.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final scale = ((_level + 2) / 12).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(l10n.voiceRecitePrompt, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        if (_err != null)
          Text(_err!, textAlign: TextAlign.center, style: TextStyle(color: cs.error))
        else ...[
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 80 + 40 * scale,
            height: 80 + 40 * scale,
            decoration: BoxDecoration(shape: BoxShape.circle, color: cs.primary.withValues(alpha: 0.15 + 0.25 * scale)),
            child: Icon(Icons.mic_rounded, size: 40, color: cs.primary),
          ),
          const SizedBox(height: 16),
          Text(_words.isEmpty ? l10n.voiceListening : _words,
              textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 22, height: 1.8)),
        ],
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          const SizedBox(width: 12),
          if (_err == null)
            FilledButton(
              onPressed: () async {
                await _v.stop();
                if (context.mounted) Navigator.pop(context, _words);
              },
              child: Text(l10n.doneAction),
            ),
        ]),
      ]),
    );
  }
}
