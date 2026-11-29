import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/sky_theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../prayer/data/repositories/prayer_repository.dart';
import '../../data/models/quran_models.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_text_utils.dart';
import 'ayah_share_service.dart';
import 'ayah_share_widget.dart';

/// Live preview + template chooser, then shares the card as an image.
Future<void> showAyahSharePicker(BuildContext host, {required AyahModel ayah, required SurahModel surah}) {
  return showModalBottomSheet<void>(
    context: host,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _SharePicker(host: host, ayah: ayah, surah: surah),
  );
}

class _SharePicker extends StatefulWidget {
  final BuildContext host;
  final AyahModel ayah;
  final SurahModel surah;
  const _SharePicker({required this.host, required this.ayah, required this.surah});

  @override
  State<_SharePicker> createState() => _SharePickerState();
}

class _SharePickerState extends State<_SharePicker> {
  ShareTemplate _t = ShareTemplate.classic;
  SkyState? _sky;

  @override
  void initState() {
    super.initState();
    _restore();
    _loadSky();
  }

  Future<void> _restore() async {
    try {
      final p = await SharedPreferences.getInstance();
      final i = p.getInt('share_template');
      if (i != null && i >= 0 && i < ShareTemplate.values.length && mounted) {
        setState(() => _t = ShareTemplate.values[i]);
      }
    } catch (_) {}
  }

  /// The real sky above the user now (needs today's prayer times; the card falls back to a day gradient).
  Future<void> _loadSky() async {
    try {
      final m = await PrayerRepository().getTodayPrayerTimes(skipLocationFetch: true).timeout(const Duration(seconds: 4));
      if (m == null) return;
      final p = await SharedPreferences.getInstance();
      final lat = p.getDouble('home_loc_lat') ?? p.getDouble('last_latitude') ?? 30.0;
      final s = SkyTheme.compute(DateTime.now(), m.timings, lat);
      if (mounted) setState(() => _sky = s);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final plain = QuranText.stripBismillah(widget.ayah.text,
        surahNumber: widget.surah.number, ayahNumber: widget.ayah.numberInSurah);
    final l10n = AppLocalizations.of(context)!;
    final maxH = MediaQuery.of(context).size.height * 0.5;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxH),
          child: AspectRatio(
            aspectRatio: 4 / 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: FittedBox(
                fit: BoxFit.contain,
                child: AyahShareWidget(
                  ayah: widget.ayah,
                  surah: widget.surah,
                  displayText: plain,
                  ayahLabel: l10n.ayahNumber(widget.ayah.numberInSurah.toString()),
                  template: _t,
                  sky: _sky,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: ShareTemplate.values.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final t = ShareTemplate.values[i];
              final sel = t == _t;
              final sw = t.swatch(_sky);
              return GestureDetector(
                onTap: () => setState(() => _t = t),
                child: Column(children: [
                  Container(
                    width: 56,
                    height: 66,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: sw),
                      border: Border.all(color: sel ? cs.primary : cs.outlineVariant, width: sel ? 3 : 1),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(ar ? t.ar : t.en,
                      style: TextStyle(fontSize: 11, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
                ]),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            icon: const Icon(Icons.share_rounded),
            label: Text(context.qt('مشاركة', 'Share')),
            onPressed: () async {
              final host = widget.host;
              final t = _t, sky = _sky;
              try {
                final p = await SharedPreferences.getInstance();
                await p.setInt('share_template', t.index);
              } catch (_) {}
              if (context.mounted) Navigator.pop(context);
              if (host.mounted) {
                await AyahShareService.share(host, ayah: widget.ayah, surah: widget.surah, template: t, sky: sky);
              }
            },
          ),
        ),
      ]),
    );
  }
}
