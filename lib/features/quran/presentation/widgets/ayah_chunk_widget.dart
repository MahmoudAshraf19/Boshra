import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../../data/marks/marks_store.dart';
import '../../data/models/quran_models.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_text_utils.dart';
import '../../data/reader_settings.dart';
import '../../data/surah_loader.dart';
import '../../data/tajweed/tajweed_source.dart';
import 'ayah_actions_sheet.dart';

/// Ayahs per list row. Small chunks keep every layout pass cheap
/// (Al-Baqarah has 286 ayahs — one giant RichText used to freeze the UI).
const int kAyahsPerChunk = 10;

const Color _gold = Color(0xFFDDA15E);

String? _family() {
  final f = ReaderSettings.fontFamily.value;
  return f.isEmpty ? null : f;
}

/// Surah title banner (+ Bismillah when applicable). Fully synchronous.
class SurahHeaderItem extends StatelessWidget {
  final int surahNumber;
  final SurahLoader loader;
  const SurahHeaderItem({super.key, required this.surahNumber, required this.loader});

  @override
  Widget build(BuildContext context) {
    final surah = loader.peek(surahNumber);
    return AnimatedBuilder(
      animation: ReaderSettings.look,
      builder: (context, _) {
        final p = ReaderSettings.paletteOf(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 28, 16, 8),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: p.headerBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: p.accent, width: 2),
              ),
              child: Center(
                child: Text(surah.name,
                    style: TextStyle(
                        fontFamily: _family() == null ? null : 'AmiriQuran',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: p.headerFg)),
              ),
            ),
            if (surah.number != 1 && surah.number != 9) ...[
              const SizedBox(height: 20),
              Text('بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(fontFamily: _family() == null ? null : 'AmiriQuran', fontSize: 24, color: p.fg)),
            ],
          ]),
        );
      },
    );
  }
}

bool _isSajda(dynamic v) => v == true || v is Map;

/// A block of up to [kAyahsPerChunk] consecutive ayahs as Mushaf-style text.
///
/// Visual states of an ayah (strongest first): playing (follow-along) → selected / flashed →
/// user highlight colour. The ayah end-marker takes the colour of the user's mark; ۩ marks
/// the places of prostration.
class AyahChunkItem extends StatefulWidget {
  final int surahNumber;
  final int startAyah; // 1-based, inclusive
  final int endAyah; // inclusive
  final SurahLoader loader;
  final int? highlightAyah;
  const AyahChunkItem({
    super.key,
    required this.surahNumber,
    required this.startAyah,
    required this.endAyah,
    required this.loader,
    this.highlightAyah,
  });

  @override
  State<AyahChunkItem> createState() => _AyahChunkItemState();
}

class _AyahChunkItemState extends State<AyahChunkItem> {
  late final SurahModel _surah;
  late final List<AyahModel> _ayahs;
  late final List<String> _texts;
  late final List<TapGestureRecognizer> _recognizers;
  late final Listenable _look;
  final ReaderPlayback _pb = ReaderPlayback.instance;
  final GlobalKey _paraKey = GlobalKey();
  List<int> _starts = const [];
  List<int> _lens = const [];
  int? _selected;
  int? _flash;
  int? _lastRevealed;
  Timer? _flashTimer;

  @override
  void initState() {
    super.initState();
    _surah = widget.loader.peek(widget.surahNumber);
    _ayahs = _surah.ayahs.sublist(widget.startAyah - 1, widget.endAyah);
    _texts = [
      for (final a in _ayahs)
        QuranText.stripBismillah(a.text, surahNumber: _surah.number, ayahNumber: a.numberInSurah),
    ];
    _recognizers = [for (final a in _ayahs) TapGestureRecognizer()..onTap = () => _open(a)];
    _look = Listenable.merge([ReaderSettings.look, MarksStore.instance, _pb.current, TajweedSource.ready]);
    MarksStore.instance.load();
    _pb.current.addListener(_onPlaying);
    _startFlash();
    // The row may have been built BECAUSE the audio moved here (follow-along scrolled to it).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _onPlaying();
    });
  }

  @override
  void didUpdateWidget(AyahChunkItem old) {
    super.didUpdateWidget(old);
    if (old.highlightAyah != widget.highlightAyah) _startFlash();
  }

  void _startFlash() {
    final h = widget.highlightAyah;
    if (h == null || h < widget.startAyah || h > widget.endAyah) return;
    _flash = h;
    _flashTimer?.cancel();
    _flashTimer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) setState(() => _flash = null);
    });
  }

  @override
  void dispose() {
    _pb.current.removeListener(_onPlaying);
    _flashTimer?.cancel();
    for (final r in _recognizers) {
      r.dispose();
    }
    super.dispose();
  }

  Future<void> _open(AyahModel ayah) async {
    setState(() => _selected = ayah.numberInSurah);
    await showAyahActionsSheet(context, ayah: ayah, surah: _surah);
    if (mounted) setState(() => _selected = null);
  }

  // ───────────────────────── follow-along ─────────────────────────

  void _onPlaying() {
    final cur = _pb.current.value;
    if (cur == null ||
        cur.surah != widget.surahNumber ||
        cur.ayah < widget.startAyah ||
        cur.ayah > widget.endAyah) {
      _lastRevealed = null;
      return;
    }
    if (_lastRevealed == cur.ayah) return;
    _lastRevealed = cur.ayah;
    if (!_pb.follow.value || ReaderFollowGate.busy) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal(cur.ayah));
  }

  /// Scrolls so the START of the playing ayah (and a few lines after it) is on screen —
  /// precise even inside a tall 10-ayah block, because it measures the text itself.
  void _reveal(int ayahNo) {
    if (!mounted) return;
    final ro = _paraKey.currentContext?.findRenderObject();
    if (ro is! RenderParagraph) return;
    final i = ayahNo - widget.startAyah;
    if (i < 0 || i >= _starts.length) return;
    try {
      final boxes = ro.getBoxesForSelection(
          TextSelection(baseOffset: _starts[i], extentOffset: _starts[i] + _lens[i]));
      if (boxes.isEmpty) return;
      var rect = boxes.first.toRect();
      for (final b in boxes) {
        rect = rect.expandToInclude(b.toRect());
      }
      final h = rect.height > 240 ? 240.0 : rect.height;
      // leave room under the ayah for the floating player bar
      final target = Rect.fromLTRB(rect.left, rect.top - 70, rect.right, rect.top + h + 190);
      ro.showOnScreen(rect: target, duration: const Duration(milliseconds: 450), curve: Curves.easeInOutCubic);
    } catch (_) {/* layout not ready — the next ayah will try again */}
  }

  // ───────────────────────── build ─────────────────────────

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _look,
      builder: (context, _) {
        final p = ReaderSettings.paletteOf(context);
        final fontSize = ReaderSettings.fontSize.value;
        final lineHeight = ReaderSettings.lineHeight.value;
        final family = _family();
        final useTajweed = ReaderSettings.tajweed.value && TajweedSource.available;
        final cur = _pb.current.value;
        final playing = (cur != null &&
                cur.surah == widget.surahNumber &&
                cur.ayah >= widget.startAyah &&
                cur.ayah <= widget.endAyah)
            ? cur.ayah
            : null;

        final spans = <InlineSpan>[];
        final starts = <int>[];
        final lens = <int>[];
        var offset = 0;

        for (var i = 0; i < _ayahs.length; i++) {
          final a = _ayahs[i];
          final mark = MarksStore.instance.markByGlobal(a.number);
          final isPlaying = playing == a.numberInSurah;
          final isSel = _selected == a.numberInSurah || _flash == a.numberInSurah;

          Color? bg;
          if (isPlaying) {
            bg = p.accent.withValues(alpha: 0.30);
          } else if (isSel) {
            bg = p.accent.withValues(alpha: 0.20);
          } else if (mark != null) {
            bg = mark.color.withValues(alpha: 0.20);
          }
          final base = TextStyle(fontFamily: family, fontSize: fontSize, height: lineHeight, color: p.fg, backgroundColor: bg);

          starts.add(offset);
          var len = 0;

          final segs = useTajweed ? TajweedSource.segments(widget.surahNumber, a.numberInSurah) : null;
          if (segs != null) {
            final kids = <InlineSpan>[];
            for (final s in segs) {
              final c = TajweedSource.colorOf(s.rule);
              kids.add(TextSpan(
                  text: s.text, recognizer: _recognizers[i], style: c == null ? null : TextStyle(color: c)));
              len += s.text.length;
            }
            kids.add(TextSpan(text: ' ', recognizer: _recognizers[i]));
            len += 1;
            spans.add(TextSpan(style: base, children: kids));
          } else {
            spans.add(TextSpan(text: '${_texts[i]} ', recognizer: _recognizers[i], style: base));
            len += _texts[i].length + 1;
          }

          spans.add(WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: () => _open(a),
              child: _EndMarker(
                number: a.numberInSurah,
                highlighted: isPlaying || isSel,
                color: mark?.color ?? _gold,
                accent: p.accent,
                hasNote: mark != null && mark.note.isNotEmpty,
              ),
            ),
          ));
          len += 1;

          if (_isSajda(a.sajda)) {
            spans.add(WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: GestureDetector(
                onTap: () => _open(a),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text('۩',
                      style: TextStyle(
                          fontFamily: family == null ? null : 'AmiriQuran',
                          fontSize: 24,
                          color: _gold,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            ));
            len += 1;
          }

          spans.add(const TextSpan(text: ' '));
          len += 1;
          lens.add(len);
          offset += len;
        }
        _starts = starts;
        _lens = lens;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: RichText(
              key: _paraKey,
              textAlign: TextAlign.justify,
              text: TextSpan(children: spans),
            ),
          ),
        );
      },
    );
  }
}

class _EndMarker extends StatelessWidget {
  final int number;
  final bool highlighted;
  final Color color;
  final Color accent;
  final bool hasNote;
  const _EndMarker({
    required this.number,
    required this.highlighted,
    required this.color,
    required this.accent,
    required this.hasNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted ? accent.withValues(alpha: 0.25) : null,
        border: Border.all(color: color, width: 1.5),
      ),
      alignment: Alignment.center,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Text(number.toString(),
              style: TextStyle(
                  fontSize: 12, fontFamily: 'IBMPlexSansArabic', color: color, fontWeight: FontWeight.bold)),
          if (hasNote)
            Positioned(
              top: -9,
              right: -9,
              child: Icon(Icons.sticky_note_2_rounded, size: 12, color: color),
            ),
        ],
      ),
    );
  }
}
