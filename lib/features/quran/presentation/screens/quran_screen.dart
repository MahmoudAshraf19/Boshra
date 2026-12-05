import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/quran_models.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_text_source.dart';
import '../../data/repositories/quran_repository.dart';
import '../../data/reader_settings.dart';
import '../widgets/reader_appearance_sheet.dart';
import '../widgets/reader_player_bar.dart';
import '../../../hifz/presentation/widgets/hifz_entry_button.dart';
import 'khatma_screen.dart';
import 'marks_screen.dart';
import 'mood_ayah_screen.dart';
import 'reading_stats_screen.dart';
import 'quran_downloads_screen.dart';
import 'quran_search_screen.dart';
import '../widgets/quran_drawer.dart';
import 'quran_reading_screen.dart';
import '../widgets/surah_tafsir_bottom_sheet.dart';
import '../widgets/surah_recitation_bottom_sheet.dart';
import '../widgets/surah_info_bottom_sheet.dart';

class QuranScreen extends StatefulWidget {
  /// Open straight at an ayah (khatma wird, marks, "ayah for my mood", continue reading…).
  final int? initialSurah;
  final int? initialAyah;
  const QuranScreen({super.key, this.initialSurah, this.initialAyah});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  int? _lastReadSurah;
  int? _lastReadAyah;
  double? _lastReadAlignment;
  int? _readingSurah;
  double? _readingAlignment;
  int? _targetAyah;
  int _navRequest = 0;
  (int, int)? _bookmark;
  SurahMetaModel? _currentSurahMeta;
  
  int _lastSajdaGlobal = -1;

  @override
  void initState() {
    super.initState();
    ReaderSettings.load();
    if (widget.initialSurah != null) {
      _readingSurah = widget.initialSurah;
      _targetAyah = widget.initialAyah;
      _navRequest++;
    }
    ReaderSettings.focus.addListener(_onFocus);
    ReaderPlayback.instance.current.addListener(_onPlaying);
    _loadLastReadSurah();
  }

  @override
  void dispose() {
    ReaderSettings.focus.removeListener(_onFocus);
    ReaderPlayback.instance.current.removeListener(_onPlaying);
    if (ReaderSettings.focus.value) {
      ReaderSettings.focus.value = false;
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.dispose();
  }

  void _onFocus() {
    SystemChrome.setEnabledSystemUIMode(
        ReaderSettings.focus.value ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
  }

  /// A gentle reminder when the recitation reaches a place of prostration (sajdat al-tilawah).
  void _onPlaying() {
    final cur = ReaderPlayback.instance.current.value;
    if (cur == null || !ReaderPlayback.instance.playing.value || !mounted) return;
    if (cur.global == _lastSajdaGlobal) return;
    final sajda = QuranTextSource.ayahByGlobal(cur.global).sajda;
    if (sajda == true || sajda is Map) {
      _lastSajdaGlobal = cur.global;
      AppFeedback.message(
          context,
          context.qt('۩ موضع سجدة تلاوة — يُستحب السجود عند سماعها.',
              '۩ A place of prostration — it is recommended to prostrate when hearing it.'));
    }
  }
  
  Future<void> _loadLastReadSurah() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final bm = await QuranRepository().getBookmark();
    if (!mounted) return;
    setState(() {
      _bookmark = bm;
      _lastReadSurah = prefs.getInt('last_read_surah');
      _lastReadAyah = prefs.getInt('last_read_ayah');
      _lastReadAlignment = prefs.getDouble('last_read_alignment') ?? 0.0;
    });
  }

  void _closeSurah() {
    if (widget.initialSurah != null && Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      setState(() {
        _readingSurah = null;
        _targetAyah = null;
        _readingAlignment = null;
        _currentSurahMeta = null;
      });
      _loadLastReadSurah();
    }
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: Listenable.merge([ReaderSettings.look, ReaderSettings.focus]),
        builder: (context, _) => _scaffold(context),
      );

  Widget _scaffold(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final reading = _readingSurah != null;
    final pal = ReaderSettings.paletteOf(context);
    final focus = reading && ReaderSettings.focus.value;
    final fg = reading ? pal.fg : colorScheme.onSurface;
    final fgMuted = reading ? pal.muted : colorScheme.onSurfaceVariant;
    final isDark = theme.brightness == Brightness.dark;
    
    final locale = Localizations.localeOf(context).languageCode;
    String appBarTitle = l10n.quranScreenTitle;
    String appBarSubtitle = '';
    
    if (_readingSurah != null && _currentSurahMeta != null) {
      appBarTitle = _currentSurahMeta!.name;
      final revelation = _currentSurahMeta!.revelationType == 'Meccan' ? l10n.meccan : l10n.medinan;
      final ayahsText = l10n.ayahsCount(_currentSurahMeta!.numberOfAyahs);
      appBarSubtitle = '$revelation - $ayahsText';
    }

    return PopScope(
      canPop: !reading && !focus,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (focus) {
          ReaderSettings.focus.value = false;
        } else if (reading) {
          _closeSurah();
        }
      },
      child: Scaffold(
      backgroundColor: reading ? pal.bg : theme.scaffoldBackgroundColor,
      drawer: QuranDrawer(
        selectedSurah: _currentSurahMeta?.number ?? _readingSurah ?? 1,
        onSurahSelected: (int surahNumber, {int? ayahNumber}) {
          setState(() {
            _readingSurah = surahNumber;
            _readingAlignment = 0.0;
            _targetAyah = ayahNumber;
            _navRequest++;
          });
        },
        onOpenDownloads: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const QuranDownloadsScreen())),
      ),
      appBar: focus ? null : AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: reading
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: fg),
                tooltip: context.qt('إغلاق السورة', 'Close Surah'),
                onPressed: _closeSurah,
              )
            : Builder(
                builder: (context) => IconButton(
                  icon: Icon(Icons.menu, color: fg),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              ),
        title: Column(
          children: [
            Text(
              appBarTitle,
              style: TextStyle(
                color: fg,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            if (appBarSubtitle.isNotEmpty)
              Text(
                appBarSubtitle,
                style: TextStyle(
                  color: fgMuted,
                  fontSize: 12,
                ),
              ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search_rounded, color: fg),
            tooltip: context.qt('بحث في القرآن', 'Search the Quran'),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuranSearchScreen())),
          ),
          if (reading) ...[
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu_book_rounded, color: fg),
                tooltip: context.qt('قائمة السور', 'Surahs list'),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            IconButton(
              icon: Icon(Icons.more_vert, color: fg),
              onPressed: () {
                _showMoreOptionsBottomSheet(context, l10n, colorScheme);
              },
            ),
          ],
          if (widget.initialSurah != null && !reading) BackButton(color: fg),
        ],
      ),
      body: _readingSurah != null
          ? Stack(children: [
              Positioned.fill(child: QuranReadingWidget(
              initialSurah: _readingSurah!,
              initialAyah: _targetAyah,
              initialAlignment: _readingAlignment ?? 0.0,
              requestId: _navRequest,
              onVisibleSurahChanged: (meta) {
                if (meta != null && (_currentSurahMeta == null || _currentSurahMeta!.number != meta.number)) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) {
                      setState(() {
                        _currentSurahMeta = meta;
                      });
                    }
                  });
                }
              },
            )),
              const Positioned(left: 0, right: 0, bottom: 0, child: ReaderPlayerBar()),
              if (focus)
                PositionedDirectional(
                  top: MediaQuery.of(context).padding.top + 8,
                  end: 12,
                  child: Material(
                    color: pal.headerBg.withValues(alpha: 0.85),
                    shape: const CircleBorder(),
                    child: IconButton(
                      tooltip: context.qt('إظهار الشريط', 'Show bars'),
                      icon: Icon(Icons.visibility_rounded, color: pal.headerFg),
                      onPressed: () => ReaderSettings.focus.value = false,
                    ),
                  ),
                ),
            ])
          : SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Main Image
              Image.asset(
                'assets/images/background_quranScreen.png',
                width: MediaQuery.of(context).size.width * 0.8,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // Return an elegant placeholder or empty space if image is missing
                  return Icon(
                    Icons.menu_book,
                    size: MediaQuery.of(context).size.width * 0.4,
                    color: colorScheme.primary.withValues(alpha: 0.2),
                  );
                },
              ),
              const SizedBox(height: 32),
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  l10n.startQuranJourney,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              // Subtitle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  l10n.openSurahAndRead,
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 48),
              // Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48.0),
                child: Column(
                  children: [
                    if (_lastReadSurah != null) ...[
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _readingSurah = _lastReadSurah;
                              _targetAyah = _lastReadAyah;
                              _readingAlignment = _lastReadAlignment;
                              _navRequest++;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFDDA15E),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.continueReadingBtn,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.menu_book, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (_bookmark != null) ...[
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.bookmark),
                          label: Text(locale == 'ar' ? 'العلامة المرجعية' : 'Bookmark'),
                          style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                          onPressed: () => setState(() {
                            _readingSurah = _bookmark!.$1;
                            _targetAyah = _bookmark!.$2;
                            _readingAlignment = 0.0;
                            _navRequest++;
                          }),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: Builder(
                        builder: (context) => ElevatedButton(
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _lastReadSurah != null 
                                ? Colors.transparent 
                                : (isDark ? colorScheme.primaryContainer : const Color(0xFF354823)),
                            foregroundColor: _lastReadSurah != null ? colorScheme.primary : Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: _lastReadSurah != null 
                                  ? BorderSide(color: colorScheme.primary, width: 2)
                                  : BorderSide.none,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.browseSurahs,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.adaptive.arrow_forward,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const HifzEntryButton(),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              _featureGrid(context),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    ));
  }

  /// Entry points to the new Quran features.
  Widget _featureGrid(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget card(IconData icon, String title, String sub, Widget Function() page) => Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page()));
              if (mounted) _loadLastReadSurah();
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(icon, color: cs.primary),
                const SizedBox(height: 10),
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
              ]),
            ),
          ),
        );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(children: [
        InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuranSearchScreen())),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(18)),
            child: Row(children: [
              Icon(Icons.search_rounded, color: cs.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(context.qt('ابحث بكلمة، أو آية، أو موضوع، أو بصوتك…', 'Search by word, ayah, topic, or voice…'),
                    style: TextStyle(color: cs.onSurfaceVariant)),
              ),
              Icon(Icons.mic_rounded, color: cs.primary),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Row(children: [
          card(Icons.auto_stories_rounded, context.qt('خطة الختمة', 'Khatma plan'),
              context.qt('ورد يومي يناسبك', 'A daily wird that fits you'), () => const KhatmaScreen()),
          const SizedBox(width: 12),
          card(Icons.bookmarks_rounded, context.qt('علاماتي', 'My marks'),
              context.qt('علامات وتظليل وملاحظات', 'Bookmarks, highlights, notes'), () => const MarksScreen()),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          card(Icons.favorite_rounded, context.qt('آية لحالتك', 'Ayah for your mood'),
              context.qt('آيات تناسب ما تشعر به', 'Ayahs that meet how you feel'), () => const MoodAyahScreen()),
          const SizedBox(width: 12),
          card(Icons.insights_rounded, context.qt('إحصائياتي', 'My statistics'),
              context.qt('سنتك مع القرآن', 'Your year with the Quran'), () => const ReadingStatsScreen()),
        ]),
      ]),
    );
  }

  Widget _buildBottomSheetOption(IconData icon, String title, ColorScheme colorScheme, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(
        title,
        style: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Future<void> _showMoreOptionsBottomSheet(
      BuildContext hostContext, AppLocalizations l10n, ColorScheme colorScheme) async {
    final meta = _currentSurahMeta;
    if (meta == null) return;
    final repository = QuranRepository();
    final locale = Localizations.localeOf(hostContext).languageCode;

    // IMPORTANT: every follow-up action uses [hostContext] (this screen), never the
    // bottom-sheet context — that one is already unmounted after Navigator.pop, which
    // left the old "loading" dialog open forever (the "stuck" Quran screen).
    Widget option(BuildContext sheetCtx, IconData icon, String title, Future<void> Function() run) {
      return _buildBottomSheetOption(icon, title, colorScheme, () async {
        Navigator.pop(sheetCtx);
        if (!hostContext.mounted) return;
        await run();
      });
    }

    await showModalBottomSheet<void>(
      context: hostContext,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          option(sheetCtx, Icons.close_rounded, locale == 'ar' ? 'إغلاق السورة والعودة' : 'Close Surah & return', () async {
            _closeSurah();
          }),
          option(sheetCtx, Icons.menu_book, l10n.tafsirOption, () async {
            await showModalBottomSheet<void>(
              context: hostContext,
              isScrollControlled: true,
              useSafeArea: true,
              backgroundColor: Colors.transparent,
              builder: (_) => SurahTafsirBottomSheet(
                  surahNumber: meta.number, surahName: meta.name, locale: locale),
            );
          }),
          option(sheetCtx, Icons.play_circle_fill_rounded,
              locale == 'ar' ? 'تلاوة مع المتابعة' : 'Recite & follow along', () async {
            try {
              await ReaderPlayback.instance.playFrom(meta.number, 1, arabic: locale == 'ar');
            } catch (_) {
              if (hostContext.mounted) AppFeedback.message(hostContext, l10n.audioLoadFailed, isError: true);
            }
          }),
          option(sheetCtx, Icons.headset, l10n.recitationOption, () async {
            final surah = repository.getSurahSync(meta.number);
            await showModalBottomSheet<void>(
              context: hostContext,
              isScrollControlled: true,
              useSafeArea: true,
              backgroundColor: Colors.transparent,
              builder: (_) => SurahRecitationBottomSheet(surah: surah, locale: locale),
            );
          }),
          option(sheetCtx, Icons.download_for_offline_rounded,
              locale == 'ar' ? 'التلاوات والتحميل' : 'Audio & Downloads', () async {
            await Navigator.of(hostContext).push(
                MaterialPageRoute(builder: (_) => const QuranDownloadsScreen()));
          }),
          option(sheetCtx, Icons.palette_outlined, locale == 'ar' ? 'مظهر القراءة' : 'Reading appearance', () async {
            await showReaderAppearanceSheet(hostContext);
          }),
          option(sheetCtx, Icons.fullscreen_rounded, locale == 'ar' ? 'وضع التركيز' : 'Focus mode', () async {
            ReaderSettings.focus.value = true;
          }),
          option(sheetCtx, Icons.bookmarks_rounded, locale == 'ar' ? 'علاماتي' : 'My marks', () async {
            await Navigator.of(hostContext).push(MaterialPageRoute(builder: (_) => const MarksScreen()));
          }),
          option(sheetCtx, Icons.auto_stories_rounded, locale == 'ar' ? 'خطة الختمة' : 'Khatma plan', () async {
            await Navigator.of(hostContext).push(MaterialPageRoute(builder: (_) => const KhatmaScreen()));
          }),
          option(sheetCtx, Icons.info_outline, l10n.infoOption, () async {
            await showModalBottomSheet<void>(
              context: hostContext,
              isScrollControlled: true,
              useSafeArea: true,
              backgroundColor: Colors.transparent,
              builder: (_) => SurahInfoBottomSheet(surahMeta: meta, locale: locale),
            );
          }),
        ]),
      ),
    );
  }
}
