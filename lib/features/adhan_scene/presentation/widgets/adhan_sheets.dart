import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/adhan_banner.dart';
import '../../data/adhan_i18n.dart';

/// Colours of the bottom sheets – follow the app theme (light / dark).
class _SheetColors {
  final bool dark;
  _SheetColors(this.dark);
  Color get surface => dark ? AppColors.darkSurface : AppColors.lightBackground;
  Color get card => dark ? AppColors.darkElevatedSurface : Colors.white;
  Color get primary => dark ? AppColors.darkPrimary : AppColors.lightPrimary;
  Color get main => dark ? AppColors.darkMainText : AppColors.lightMainText;
  Color get sub => dark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText;
  Color get gold => AppColors.lightGoldenAccent;
  Color get divider => dark ? AppColors.darkDivider : AppColors.lightDivider;
}

Widget _sheetFrame(BuildContext context, _SheetColors c, Widget child) {
  final maxH = MediaQuery.of(context).size.height * 0.86;
  return ConstrainedBox(
    constraints: BoxConstraints(maxHeight: maxH),
    child: Container(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: c.gold.withValues(alpha: 0.6), width: 1.2)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(color: c.divider, borderRadius: BorderRadius.circular(4)),
            ),
            Flexible(child: child),
          ],
        ),
      ),
    ),
  );
}

TextStyle _titleStyle(BuildContext context, _SheetColors c) {
  final ar = Localizations.localeOf(context).languageCode == 'ar';
  return TextStyle(
    fontFamily: ar ? AdhanBannerView.arabicFont : null,
    fontSize: ar ? 24 : 19,
    fontWeight: FontWeight.w800,
    color: c.main,
  );
}

// ---------------------------------------------------------------------------
// Dua after the Adhan
// ---------------------------------------------------------------------------

class DuaSheet extends StatefulWidget {
  const DuaSheet({super.key});

  @override
  State<DuaSheet> createState() => _DuaSheetState();
}

class _DuaSheetState extends State<DuaSheet> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final c = _SheetColors(Theme.of(context).brightness == Brightness.dark);
    return _sheetFrame(
      context,
      c,
      SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.volunteer_activism_rounded, color: c.gold, size: 26),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(AdhanI18n.t(context, 'dua_btn'), style: _titleStyle(context, c), textAlign: TextAlign.center),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: c.gold.withValues(alpha: 0.5)),
              ),
              child: Text(
                AdhanI18n.duaAr,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(fontSize: 23, height: 2.0, color: c.main, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              AdhanI18n.t(context, 'dua_hint'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, height: 1.5, color: c.sub),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                AdhanI18n.t(context, 'dua_meaning'),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, height: 1.6, color: c.main),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: AdhanI18n.duaAr));
                HapticFeedback.selectionClick();
                if (!mounted) return;
                setState(() => _copied = true);
                Future<void>.delayed(const Duration(seconds: 2), () {
                  if (mounted) setState(() => _copied = false);
                });
              },
              icon: Icon(_copied ? Icons.check_rounded : Icons.copy_rounded, size: 18),
              label: Text(AdhanI18n.t(context, _copied ? 'copied' : 'copy')),
              style: OutlinedButton.styleFrom(
                foregroundColor: c.primary,
                side: BorderSide(color: c.gold.withValues(alpha: 0.7)),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "Repeat with the muezzin": every line is tappable – tick it when you have said it
// ---------------------------------------------------------------------------

class RespondSheet extends StatefulWidget {
  final int prayer; // 0 = Fajr adds "as-salatu khayrun mina-n-nawm"
  const RespondSheet({super.key, required this.prayer});

  @override
  State<RespondSheet> createState() => _RespondSheetState();
}

class _RespondSheetState extends State<RespondSheet> {
  late final List<(String, String, bool)> _rows = [
    for (final r in AdhanI18n.phrases) (r.$1, r.$2, false),
    if (widget.prayer == 0) (AdhanI18n.fajrPhrase.$1, AdhanI18n.fajrPhrase.$2, true),
    for (final r in AdhanI18n.closingPhrases) (r.$1, r.$2, false),
  ];
  late final List<bool> _done = List<bool>.filled(_rows.length, false);

  int get _count => _done.where((d) => d).length;

  void _toggle(int i) {
    HapticFeedback.selectionClick();
    setState(() => _done[i] = !_done[i]);
    if (_count == _rows.length) HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    final c = _SheetColors(Theme.of(context).brightness == Brightness.dark);
    final all = _count == _rows.length;
    return _sheetFrame(
      context,
      c,
      ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.record_voice_over_rounded, color: c.gold, size: 26),
              const SizedBox(width: 10),
              Flexible(
                child: Text(AdhanI18n.t(context, 'respond_btn'), style: _titleStyle(context, c), textAlign: TextAlign.center),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            AdhanI18n.t(context, 'respond_intro'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, height: 1.55, color: c.sub),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _count / _rows.length,
              minHeight: 7,
              backgroundColor: c.divider,
              valueColor: AlwaysStoppedAnimation<Color>(c.gold),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: all
                ? Padding(
                    key: const ValueKey('all'),
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      AdhanI18n.t(context, 'all_done'),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: c.primary),
                    ),
                  )
                : const SizedBox(key: ValueKey('none'), height: 10),
          ),
          const SizedBox(height: 6),
          for (var i = 0; i < _rows.length; i++) _row(context, c, i),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, _SheetColors c, int i) {
    final (says, reply, fajr) = _rows[i];
    final done = _done[i];
    final different = says != reply;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: done ? c.primary.withValues(alpha: 0.16) : c.card,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _toggle(i),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: done ? c.primary : c.gold.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done ? c.primary : Colors.transparent,
                    border: Border.all(color: done ? c.primary : c.sub.withValues(alpha: 0.6), width: 1.6),
                  ),
                  child: done ? const Icon(Icons.check_rounded, color: Colors.white, size: 18) : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Text(AdhanI18n.t(context, 'muezzin_says'),
                              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: c.sub)),
                          if (fajr) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: c.gold.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(AdhanI18n.t(context, 'fajr_only'),
                                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: c.main)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(says,
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 19, height: 1.7, fontWeight: FontWeight.w700, color: c.main)),
                      if (different) ...[
                        const SizedBox(height: 4),
                        Text(AdhanI18n.t(context, 'you_say'),
                            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: c.gold)),
                        const SizedBox(height: 2),
                        Text(reply,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18, height: 1.7, fontWeight: FontWeight.w700, color: c.primary)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
