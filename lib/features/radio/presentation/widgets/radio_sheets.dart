import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/radio_model.dart';
import '../../data/radio_catalog.dart';
import '../providers/radio_provider.dart';
import 'radio_image.dart';

String radioKindLabel(AppLocalizations l10n, RadioKind k) {
  switch (k) {
    case RadioKind.quran:
      return l10n.radioKindQuran;
    case RadioKind.tafsir:
      return l10n.radioKindTafsir;
    case RadioKind.lectures:
      return l10n.radioKindLectures;
    case RadioKind.hadith:
      return l10n.radioKindHadith;
    case RadioKind.dhikr:
      return l10n.radioKindDhikr;
    case RadioKind.translation:
      return l10n.radioKindTranslation;
    case RadioKind.nasheed:
      return l10n.radioKindNasheed;
  }
}

String radioRiwayaLabel(AppLocalizations l10n, RadioRiwaya r) {
  switch (r) {
    case RadioRiwaya.warsh:
      return l10n.radioRiwayaWarsh;
    case RadioRiwaya.qalun:
      return l10n.radioRiwayaQalun;
    case RadioRiwaya.duri:
      return l10n.radioRiwayaDuri;
    case RadioRiwaya.susi:
      return l10n.radioRiwayaSusi;
    case RadioRiwaya.shuba:
      return l10n.radioRiwayaShuba;
    case RadioRiwaya.bazzi:
      return l10n.radioRiwayaBazzi;
    case RadioRiwaya.qunbul:
      return l10n.radioRiwayaQunbul;
  }
}

String _sleepMinutesLabel(AppLocalizations l10n, String lang, int m) {
  if (m % 60 == 0) {
    final h = m ~/ 60;
    if (h == 1) return l10n.radioSleepOneHour;
    if (h == 2) return l10n.radioSleepTwoHours;
    return l10n.radioSleepHours(AppLocaleUtils.formatDigits(h, lang));
  }
  return l10n.radioSleepMinutes(AppLocaleUtils.formatDigits(m, lang));
}

/// "1:05:09" / "12:30"
String formatRadioDuration(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}

// ═══════════════════════════ stations list (search + filters) ═══════════════════════════

Future<void> showRadioListSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _RadioListSheet(),
  );
}

enum _Tab { all, favorites, recent }

class _RadioListSheet extends StatefulWidget {
  const _RadioListSheet();

  @override
  State<_RadioListSheet> createState() => _RadioListSheetState();
}

class _RadioListSheetState extends State<_RadioListSheet> {
  final _search = TextEditingController();
  String _query = '';
  _Tab _tab = _Tab.all;
  RadioKind? _kind;
  RadioRiwaya? _riwaya;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<RadioModel> _visible(RadioProvider p) {
    List<RadioModel> base;
    switch (_tab) {
      case _Tab.favorites:
        base = p.favoriteStations;
        break;
      case _Tab.recent:
        base = p.recentStations;
        break;
      case _Tab.all:
        base = p.radios;
        break;
    }
    return RadioCatalog.filter(base, query: _query, kind: _kind, riwaya: _riwaya);
  }

  Widget _chip(String label, bool selected, VoidCallback onTap, {IconData? icon}) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        avatar: icon == null
            ? null
            : Icon(icon, size: 16, color: selected ? AppColors.lightPrimaryDark : null),
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: AppColors.lightGoldenAccent,
        labelStyle: TextStyle(
          fontSize: 13,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          color: selected ? AppColors.lightPrimaryDark : (dark ? Colors.white70 : null),
        ),
        onSelected: (_) {
          HapticFeedback.selectionClick();
          onTap();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<RadioProvider>();
    final l10n = AppLocalizations.of(context)!;
    final kinds = RadioCatalog.kindsPresent(p.radios);
    final riwayat = RadioCatalog.riwayatPresent(p.radios);
    final list = _visible(p);
    final showRiwaya = riwayat.isNotEmpty && _tab == _Tab.all && (_kind == null || _kind == RadioKind.quran);

    return DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scroll) {
        return Material(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 12),
              Text(l10n.radioStationsTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: l10n.radioSearchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _search.clear();
                              setState(() => _query = '');
                            },
                          ),
                    isDense: true,
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _chip(l10n.radioFilterAll, _tab == _Tab.all && _kind == null, () {
                      setState(() {
                        _tab = _Tab.all;
                        _kind = null;
                      });
                    }),
                    _chip(l10n.radioFilterFavorites, _tab == _Tab.favorites, () {
                      setState(() {
                        _tab = _Tab.favorites;
                        _kind = null;
                        _riwaya = null;
                      });
                    }, icon: Icons.favorite_rounded),
                    _chip(l10n.radioFilterRecent, _tab == _Tab.recent, () {
                      setState(() {
                        _tab = _Tab.recent;
                        _kind = null;
                        _riwaya = null;
                      });
                    }, icon: Icons.history_rounded),
                    for (final k in kinds)
                      _chip(radioKindLabel(l10n, k), _tab == _Tab.all && _kind == k, () {
                        setState(() {
                          _tab = _Tab.all;
                          _kind = _kind == k ? null : k;
                          if (_kind != null && _kind != RadioKind.quran) _riwaya = null;
                        });
                      }),
                  ],
                ),
              ),
              if (showRiwaya)
                SizedBox(
                  height: 42,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 10),
                        child: Center(
                          child: Text(l10n.radioRiwayaLabel, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        ),
                      ),
                      for (final r in riwayat)
                        _chip(radioRiwayaLabel(l10n, r), _riwaya == r, () {
                          setState(() => _riwaya = _riwaya == r ? null : r);
                        }),
                    ],
                  ),
                ),
              const Divider(height: 1),
              Expanded(
                child: list.isEmpty
                    ? _empty(l10n)
                    : ListView.builder(
                        controller: scroll,
                        itemCount: list.length,
                        itemBuilder: (context, i) => _row(context, p, l10n, list[i]),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _empty(AppLocalizations l10n) {
    final msg = _query.isNotEmpty || _kind != null || _riwaya != null
        ? l10n.radioNoResults
        : _tab == _Tab.favorites
            ? l10n.radioNoFavorites
            : _tab == _Tab.recent
                ? l10n.radioNoRecent
                : l10n.radioNoResults;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(msg, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
      ),
    );
  }

  Widget _row(BuildContext context, RadioProvider p, AppLocalizations l10n, RadioModel radio) {
    final selected = p.selectedRadio == radio;
    final fav = p.isFavorite(radio);
    return ListTile(
      leading: RadioImage(url: radio.img, name: radio.name, size: 46),
      title: Text(
        radio.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          color: selected ? AppColors.lightGoldenAccent : null,
        ),
      ),
      subtitle: Text(
        radioKindLabel(l10n, RadioCatalog.kindOf(radio)),
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected && p.isPlaying)
            const Icon(Icons.equalizer, color: AppColors.lightGoldenAccent),
          IconButton(
            tooltip: fav ? l10n.radioRemoveFavorite : l10n.radioAddFavorite,
            icon: Icon(
              fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: fav ? AppColors.lightGoldenAccent : Colors.grey,
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              p.toggleFavorite(radio);
            },
          ),
        ],
      ),
      onTap: () {
        p.playSpecificRadio(radio);
        Navigator.pop(context);
      },
    );
  }
}

// ═══════════════════════════ sleep timer + options ═══════════════════════════

Future<void> showRadioSleepSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _RadioSleepSheet(),
  );
}

class _RadioSleepSheet extends StatelessWidget {
  const _RadioSleepSheet();

  static const _options = [10, 15, 30, 45, 60, 90, 120];

  @override
  Widget build(BuildContext context) {
    final p = context.watch<RadioProvider>();
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;

    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.bedtime_rounded, color: AppColors.lightGoldenAccent),
                  const SizedBox(width: 10),
                  Text(l10n.radioSleepTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 6),
              Text(l10n.radioSleepSubtitle, style: const TextStyle(fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 16),

              // Active timer: countdown + extend / cancel.
              ValueListenableBuilder<Duration?>(
                valueListenable: p.sleepRemaining,
                builder: (context, left, _) {
                  if (left == null) return const SizedBox.shrink();
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.lightGoldenAccent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.radioSleepLeft(formatRadioDuration(left)),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        TextButton(
                          onPressed: () => p.extendSleepTimer(const Duration(minutes: 15)),
                          child: Text(l10n.radioSleepAdd15),
                        ),
                        TextButton(
                          onPressed: () {
                            p.cancelSleepTimer();
                            Navigator.pop(context);
                          },
                          child: Text(
                            l10n.radioSleepCancel,
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in _options)
                    ActionChip(
                      label: Text(_sleepMinutesLabel(l10n, lang, m)),
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        p.startSleepTimer(Duration(minutes: m));
                        Navigator.pop(context);
                      },
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.radioSleepFade),
                subtitle: Text(l10n.radioSleepFadeSub, style: const TextStyle(fontSize: 12)),
                value: p.gradualFade,
                onChanged: p.setGradualFade,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.radioAdhanPause),
                subtitle: Text(l10n.radioAdhanPauseSub, style: const TextStyle(fontSize: 12)),
                value: p.pauseAtAdhan,
                onChanged: p.setPauseAtAdhan,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
