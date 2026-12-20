import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/tasbih_data.dart';
import '../../data/tasbih_haptics.dart';
import '../../data/tasbih_store.dart';

/// Result of the dhikr sheet when the user picks the after-prayer set instead of one dhikr.
const String kTsbPickSeq = '__seq__';

// ======================================================================= shared bits

/// A selectable rounded chip in the tasbih style.
class TsbPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final TsbTheme theme;
  final IconData? icon;

  const TsbPill({super.key, required this.label, required this.selected, required this.onTap, required this.theme, this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.glow.withValues(alpha: 0.20) : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? theme.glow : Colors.white.withValues(alpha: 0.12), width: 1.2),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 17, color: selected ? theme.glow : theme.ink), const SizedBox(width: 6)],
          Text(label, style: TextStyle(color: selected ? theme.glow : theme.ink, fontWeight: FontWeight.w600, fontSize: 14.5)),
        ]),
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  final TsbTheme theme;
  final String title;
  final Widget child;
  const _Frame({required this.theme, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [theme.bg1, theme.bg2]),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: theme.glow.withValues(alpha: 0.25))),
      ),
      child: SafeArea(
        top: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(height: 10),
          Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 14),
          Text(title, style: TextStyle(color: theme.ink, fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Flexible(child: child),
        ]),
      ),
    );
  }
}

/// Small round preview of a bead material.
class _BeadSwatch extends StatelessWidget {
  final TsbTheme t;
  final double size;
  const _BeadSwatch(this.t, {this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.40),
          radius: 0.95,
          colors: [t.light, t.base, t.dark],
          stops: const [0.0, 0.55, 1.0],
        ),
        boxShadow: [BoxShadow(color: t.glow.withValues(alpha: 0.35), blurRadius: 10)],
      ),
    );
  }
}

Future<String?> _askText(BuildContext context, {required bool ar}) async {
  final l10n = AppLocalizations.of(context)!;
  var text = '';
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.tasbihMyOwnDhikr),
      content: TextField(
        autofocus: true,
        maxLength: 120,
        minLines: 1,
        maxLines: 3,
        onChanged: (v) => text = v,
        decoration: InputDecoration(hintText: l10n.tasbihTypeDhikrHint),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, text.trim()), child: Text(l10n.addAction)),
      ],
    ),
  );
  if (r == null || r.isEmpty) return null;
  return r;
}

Future<int?> _askNumber(BuildContext context, {required bool ar}) async {
  final l10n = AppLocalizations.of(context)!;
  var text = '';
  final r = await showDialog<int>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.tasbihCustomCountTitle),
      content: TextField(
        autofocus: true,
        keyboardType: TextInputType.number,
        maxLength: 6,
        onChanged: (v) => text = v,
        decoration: InputDecoration(hintText: l10n.tasbihCustomCountHint),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, int.tryParse(text.trim())), child: Text(l10n.doneAction)),
      ],
    ),
  );
  if (r == null || r < 1) return null;
  return r;
}

// ======================================================================= dhikr sheet

/// Returns the chosen dhikr id, [kTsbPickSeq] for the after-prayer set, or null.
Future<String?> showTsbDhikrSheet(BuildContext context, {required bool ar}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _DhikrSheet(ar: ar),
  );
}

class _DhikrSheet extends StatefulWidget {
  final bool ar;
  const _DhikrSheet({required this.ar});

  @override
  State<_DhikrSheet> createState() => _DhikrSheetState();
}

class _DhikrSheetState extends State<_DhikrSheet> {
  final _s = TasbihStore.I;
  bool get ar => widget.ar;

  @override
  Widget build(BuildContext context) {
    final th = tsbThemeById(_s.themeId);
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return _Frame(
      theme: th,
      title: l10n.tasbihChooseDhikr,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        shrinkWrap: true,
        children: [
          // the after-prayer set
          GestureDetector(
            onTap: () => Navigator.pop(context, kTsbPickSeq),
            child: Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(colors: [th.glow.withValues(alpha: 0.30), th.glow.withValues(alpha: 0.08)]),
                border: Border.all(color: th.glow.withValues(alpha: 0.6)),
              ),
              child: Row(children: [
                Icon(Icons.self_improvement_rounded, color: th.glow, size: 30),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l10n.tasbihAfterPrayerSet,
                        style: TextStyle(color: th.ink, fontWeight: FontWeight.bold, fontSize: 16.5)),
                    const SizedBox(height: 3),
                    Text(
                      ar ? '٣٣ سبحان الله  ·  ٣٣ الحمد لله  ·  ٣٤ الله أكبر' : '33 Subhan Allah · 33 Alhamdulillah · 34 Allahu Akbar',
                      style: TextStyle(color: th.ink.withValues(alpha: 0.7), fontSize: 12.5),
                    ),
                  ]),
                ),
                Icon(Icons.play_circle_fill_rounded, color: th.glow, size: 30),
              ]),
            ),
          ),
          for (final d in _s.all) _tile(d, th, l10n, lang),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () async {
              final text = await _askText(context, ar: ar);
              if (text == null) return;
              final id = _s.addCustom(text, 33);
              if (context.mounted) Navigator.pop(context, id);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.add_rounded, color: th.glow),
                const SizedBox(width: 8),
                Text(l10n.tasbihMyOwnDhikr, style: TextStyle(color: th.glow, fontWeight: FontWeight.w700)),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(TsbDhikr d, TsbTheme th, AppLocalizations l10n, String lang) {
    final selected = d.id == _s.dhikrId;
    final today = _s.todayBy[d.id] ?? 0;
    final total = _s.lifetime[d.id] ?? 0;
    return GestureDetector(
      onTap: () => Navigator.pop(context, d.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected ? th.glow.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: selected ? th.glow : Colors.white.withValues(alpha: 0.10), width: selected ? 1.4 : 1),
        ),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(d.ar, style: TextStyle(color: th.ink, fontFamily: 'AmiriQuran', fontSize: 20, height: 1.7)),
              if (!ar && !d.custom) Text(d.en, style: TextStyle(color: th.ink.withValues(alpha: 0.65), fontSize: 12.5)),
              const SizedBox(height: 4),
              Text(
                l10n.tasbihTodayAndAllTime(
                  AppLocaleUtils.formatDigits(today, lang),
                  AppLocaleUtils.formatDigits(total, lang),
                ),
                style: TextStyle(color: th.glow.withValues(alpha: 0.85), fontSize: 12),
              ),
              if (selected && d.fadlAr.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  '${ar ? d.fadlAr : d.fadlEn} (${ar ? d.srcAr : d.srcEn})',
                  style: TextStyle(color: th.ink.withValues(alpha: 0.8), fontSize: 12.5, height: 1.5),
                ),
              ],
            ]),
          ),
          if (d.custom)
            IconButton(
              icon: Icon(Icons.delete_outline_rounded, color: th.ink.withValues(alpha: 0.6)),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l10n.tasbihDeleteDhikrTitle),
                    content: Text(l10n.tasbihRestartBody),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.deleteAction)),
                    ],
                  ),
                );
                if (ok == true) setState(() => _s.removeCustom(d.id));
              },
            )
          else if (selected)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Icon(Icons.check_circle_rounded, color: th.glow))
          else
            const SizedBox(width: 8),
        ]),
      ),
    );
  }
}

// ======================================================================= target sheet

/// Returns the new round size (0 = open) or null.
Future<int?> showTsbTargetSheet(BuildContext context, {required bool ar, required int current}) {
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetCtx) {
      final th = tsbThemeById(TasbihStore.I.themeId);
      final l10n = AppLocalizations.of(sheetCtx)!;
      final lang = Localizations.localeOf(sheetCtx).languageCode;
      return _Frame(
        theme: th,
        title: l10n.tasbihRoundSizeTitle,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 22),
          child: Builder(builder: (ctx) {
            final custom = !kTsbTargets.contains(current);
            return Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
              for (final t in kTsbTargets)
                TsbPill(
                  theme: th,
                  selected: t == current,
                  label: t == 0 ? l10n.tasbihOpenInfinity : AppLocaleUtils.formatDigits(t, lang),
                  onTap: () => Navigator.pop(ctx, t),
                ),
              TsbPill(
                theme: th,
                icon: Icons.edit_rounded,
                selected: custom,
                label: custom ? AppLocaleUtils.formatDigits(current, lang) : l10n.tasbihCustomLabel,
                onTap: () async {
                  final n = await _askNumber(ctx, ar: ar);
                  if (n != null && ctx.mounted) Navigator.pop(ctx, n);
                },
              ),
            ]);
          }),
        ),
      );
    },
  );
}

// ======================================================================= settings sheet

Future<void> showTsbSettingsSheet(BuildContext context, {required bool ar, required VoidCallback onChanged}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _SettingsSheet(ar: ar, onChanged: onChanged),
  );
}

class _SettingsSheet extends StatefulWidget {
  final bool ar;
  final VoidCallback onChanged;
  const _SettingsSheet({required this.ar, required this.onChanged});

  @override
  State<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<_SettingsSheet> {
  final _s = TasbihStore.I;
  String? _hint;
  bool get ar => widget.ar;

  void _changed() {
    widget.onChanged();
    setState(() {});
  }

  /// How to open a locked material: the badge that gives it, what it asks for and how far away it is.
  String _unlockHint(TsbTheme t, int life) {
    final b = t.badge == null ? null : tsbBadgeById(t.badge!);
    if (b == null) {
      return ar
          ? 'تُفتح "${t.ar}" عند ${tsbNum(t.unlockAt, true)} تسبيحة — باقي ${tsbNum(t.unlockAt - life, true)}'
          : '"${t.en}" unlocks at ${tsbNum(t.unlockAt, false)} — ${tsbNum(t.unlockAt - life, false)} to go';
    }
    final left = _s.remaining(b);
    return ar
        ? 'تُفتح "${t.ar}" بوسام «${b.ar}»: ${b.descAr} — باقي ${tsbNum(left, true)} ${tsbMetricUnit(b.metric, true)}'
        : '"${t.en}" opens with the “${b.en}” badge: ${b.descEn} — ${tsbNum(left, false)} ${tsbMetricUnit(b.metric, false)} to go';
  }

  Widget _label(TsbTheme th, String t) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(t, style: TextStyle(color: th.ink.withValues(alpha: 0.7), fontWeight: FontWeight.w700, fontSize: 13.5)),
      );

  @override
  Widget build(BuildContext context) {
    final th = tsbThemeById(_s.themeId);
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final life = _s.lifetimeTotal;
    return _Frame(
      theme: th,
      title: l10n.tasbihSettingsTitle,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _label(th, l10n.tasbihHapticsLabel),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final (i, l) in [(0, l10n.tasbihHapticOff), (1, l10n.tasbihHapticSoft), (2, l10n.tasbihHapticStrong)])
              TsbPill(
                theme: th,
                selected: _s.haptic == i,
                label: l,
                onTap: () {
                  _s.setHaptic(i);
                  TsbHaptics.tick(i);
                  _changed();
                },
              ),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: Text(l10n.tasbihClickSound, style: TextStyle(color: th.ink, fontSize: 15))),
            Switch(
              value: _s.tick,
              thumbColor: WidgetStatePropertyAll(th.ink),
              trackColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? th.glow.withValues(alpha: 0.6) : Colors.white24),
              onChanged: (v) {
                _s.setTick(v);
                _changed();
              },
            ),
          ]),
          _label(th, l10n.tasbihDailyGoalLabel),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final g in kTsbGoals)
              TsbPill(
                theme: th,
                selected: _s.goal == g,
                label: AppLocaleUtils.formatDigits(g, lang),
                onTap: () {
                  _s.setGoal(g);
                  _changed();
                },
              ),
          ]),
          _label(th, l10n.tasbihBeadMaterialLabel),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kTsbThemes.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final t = kTsbThemes[i];
                final open = _s.unlocked(t);
                final sel = t.id == _s.themeId;
                return GestureDetector(
                  onTap: () {
                    if (open) {
                      _s.setTheme(t.id);
                      _hint = null;
                      _changed();
                    } else {
                      setState(() => _hint = _unlockHint(t, life));
                    }
                  },
                  child: SizedBox(
                    width: 76,
                    child: Column(children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: sel ? th.glow : Colors.transparent, width: 2)),
                        child: Stack(alignment: Alignment.center, children: [
                          Opacity(opacity: open ? 1 : 0.35, child: _BeadSwatch(t, size: 46)),
                          if (!open) Icon(Icons.lock_rounded, size: 18, color: th.ink.withValues(alpha: 0.9)),
                          if (_s.isNewTheme(t))
                            PositionedDirectional(
                              top: 0,
                              end: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(color: th.glow, borderRadius: BorderRadius.circular(8)),
                                child: Text(l10n.tasbihNewTag, style: TextStyle(color: th.bg2, fontSize: 9.5, fontWeight: FontWeight.bold)),
                              ),
                            ),
                        ]),
                      ),
                      const SizedBox(height: 6),
                      Text(t.name(ar), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: open ? th.ink : th.ink.withValues(alpha: 0.5), fontSize: 12.5)),
                    ]),
                  ),
                );
              },
            ),
          ),
          if (_hint != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_hint!, style: TextStyle(color: th.glow, fontSize: 13)),
            ),
        ]),
      ),
    );
  }
}


// ======================================================================= badge sheet

/// Details of one badge: how to earn it, how far along the user is, and the gifts it brings.
Future<void> showTsbBadgeSheet(BuildContext context, {required TsbBadge badge, required bool ar, required VoidCallback onChanged}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _BadgeSheet(badge: badge, ar: ar, onChanged: onChanged),
  );
}

class _BadgeSheet extends StatefulWidget {
  final TsbBadge badge;
  final bool ar;
  final VoidCallback onChanged;
  const _BadgeSheet({required this.badge, required this.ar, required this.onChanged});

  @override
  State<_BadgeSheet> createState() => _BadgeSheetState();
}

class _BadgeSheetState extends State<_BadgeSheet> {
  final _s = TasbihStore.I;
  bool get ar => widget.ar;

  @override
  Widget build(BuildContext context) {
    final th = tsbThemeById(_s.themeId);
    final l10n = AppLocalizations.of(context)!;
    final b = widget.badge;
    final got = _s.earned(b);
    final prog = _s.progress(b);
    final reward = b.theme == null ? null : tsbThemeById(b.theme!);
    final using = reward != null && _s.themeId == reward.id;
    return _Frame(
      theme: th,
      title: b.name(ar),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: got ? RadialGradient(colors: [th.light, th.base, th.dark], stops: const [0, 0.6, 1], center: const Alignment(-0.3, -0.4)) : null,
              color: got ? null : Colors.white.withValues(alpha: 0.06),
              boxShadow: got ? [BoxShadow(color: th.glow.withValues(alpha: 0.5), blurRadius: 18)] : null,
              border: Border.all(color: got ? th.glow : Colors.white.withValues(alpha: 0.14)),
            ),
            child: Icon(got ? b.icon : Icons.lock_outline_rounded, size: 36, color: got ? Colors.white : th.ink.withValues(alpha: 0.4)),
          ),
          const SizedBox(height: 12),
          Text(b.desc(ar), textAlign: TextAlign.center, style: TextStyle(color: th.ink, fontSize: 15, height: 1.5)),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(children: [
              Container(height: 10, color: Colors.white.withValues(alpha: 0.10)),
              FractionallySizedBox(widthFactor: _s.fraction(b), alignment: AlignmentDirectional.centerStart, child: Container(height: 10, color: th.glow)),
            ]),
          ),
          const SizedBox(height: 6),
          Text(
            got
                ? l10n.tasbihBadgeEarned
                : '${tsbNum(prog, ar)} / ${tsbNum(b.target, ar)} ${tsbMetricUnit(b.metric, ar)}',
            style: TextStyle(color: th.ink.withValues(alpha: 0.75), fontSize: 13),
          ),
          if (b.hasReward) ...[
            const SizedBox(height: 18),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(l10n.tasbihBadgeGiftsTitle, style: TextStyle(color: th.ink.withValues(alpha: 0.7), fontWeight: FontWeight.w700, fontSize: 13.5)),
            ),
            const SizedBox(height: 8),
            if (reward != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withValues(alpha: 0.10))),
                child: Row(children: [
                  Opacity(opacity: got ? 1 : 0.45, child: _BeadSwatch(reward, size: 44)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(ar ? 'خامة خرز «${reward.ar}»' : '“${reward.en}” bead material', style: TextStyle(color: th.ink, fontSize: 14.5, fontWeight: FontWeight.w600))),
                  if (got)
                    using
                        ? Icon(Icons.check_circle_rounded, color: th.glow)
                        : TextButton(
                            onPressed: () {
                              _s.setTheme(reward.id);
                              widget.onChanged();
                              Navigator.pop(context);
                            },
                            child: Text(l10n.tasbihUseItAction, style: TextStyle(color: th.glow, fontWeight: FontWeight.bold)),
                          )
                  else
                    Icon(Icons.lock_rounded, size: 18, color: th.ink.withValues(alpha: 0.5)),
                ]),
              ),
            if (b.titleAr != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withValues(alpha: 0.10))),
                child: Row(children: [
                  Icon(Icons.workspace_premium_rounded, color: got ? th.glow : th.ink.withValues(alpha: 0.4), size: 30),
                  const SizedBox(width: 12),
                  Expanded(child: Text(ar ? 'لقب «${b.titleAr}»' : 'Title “${b.titleEn}”', style: TextStyle(color: th.ink, fontSize: 14.5, fontWeight: FontWeight.w600))),
                ]),
              ),
          ],
        ]),
      ),
    );
  }
}
