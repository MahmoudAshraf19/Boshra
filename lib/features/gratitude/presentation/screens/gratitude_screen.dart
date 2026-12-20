import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/services/telemetry.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../core/utils/date_text.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../../tracker/data/hijri_calendar.dart';
import '../../../tracker/data/prayer_tracker.dart';
import '../../data/gratitude_store.dart';

/// "Shukran lillah": every night one question — "What blessing did you notice today?".
/// At the end of the Hijri month all your answers become one shareable card.
class GratitudeScreen extends StatefulWidget {
  const GratitudeScreen({super.key});

  @override
  State<GratitudeScreen> createState() => _GratitudeScreenState();
}

class _GratitudeScreenState extends State<GratitudeScreen> {
  final _c = TextEditingController();
  Map<String, String> _all = {};
  bool _remind = false;
  bool _loaded = false;
  bool _saved = false;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    await HijriCalendar.load();
    final all = await GratitudeStore.load();
    final on = await GratitudeStore.reminderOn();
    if (!mounted) return;
    setState(() {
      _all = all;
      _remind = on;
      _c.text = all[PrayerTracker.dayKey(DateTime.now())] ?? '';
      _saved = _c.text.isNotEmpty;
      _loaded = true;
    });
  }

  Future<void> _save() async {
    await GratitudeStore.save(DateTime.now(), _c.text);
    Telemetry.log('gratitude_saved');
    NotificationCoordinator.instance.rescheduleAll(force: true); // tonight's question is no longer needed
    await _load();
    if (mounted) setState(() => _saved = true);
  }

  /// Entries of the current Hijri month, oldest first: (hijri day, text).
  List<(int, String)> _monthEntries() {
    final h = HijriCalendar.fromGregorian(DateTime.now());
    final len = HijriCalendar.monthLength(h.year, h.month);
    final first = HijriCalendar.toGregorian(h.year, h.month, 1);
    final out = <(int, String)>[];
    for (var d = 0; d < len; d++) {
      final dt = DateTime(first.year, first.month, first.day + d);
      final v = _all[PrayerTracker.dayKey(dt)];
      if (v != null && v.isNotEmpty) out.add((d + 1, v));
    }
    return out;
  }

  Future<void> _share() async {
    if (_sharing) return;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final isRtl = AppLocaleUtils.isRtlCode(lang);
    final h = HijriCalendar.fromGregorian(DateTime.now());
    final entries = _monthEntries();
    if (entries.isEmpty) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    setState(() => _sharing = true);
    try {
      final monthName = AppLocaleUtils.hijriMonthName(h.month, lang);
      final yearStr = AppLocaleUtils.formatDigits(h.year, lang);
      final Uint8List bytes = await ScreenshotController()
          .captureFromWidget(
            Material(
              type: MaterialType.transparency,
              child: MediaQuery(
                data: const MediaQueryData(size: Size(GratitudeCard.width, GratitudeCard.height), devicePixelRatio: 1.0),
                child: GratitudeCard(
                  entries: entries,
                  header: l10n.gratitudeCardHeader(monthName, yearStr),
                  subtitle: l10n.gratitudeCardSubtitle,
                  moreLabel: (n) => l10n.gratitudeCardMore(AppLocaleUtils.formatDigits(n, lang)),
                  footer: l10n.gratitudeCardFooter,
                  isRtl: isRtl,
                  lang: lang,
                ),
              ),
            ),
            context: context,
            pixelRatio: 1.0,
            delay: const Duration(milliseconds: 300),
            targetSize: const Size(GratitudeCard.width, GratitudeCard.height),
          )
          .timeout(const Duration(seconds: 15));
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/boshra_gratitude_${h.year}_${h.month}.png');
      await file.writeAsBytes(bytes, flush: true);
      final code = await SadaqaJariyaScreen.inviteCode();
      Telemetry.log('gratitude_share');
      await Share.shareXFiles([XFile(file.path, mimeType: 'image/png')], text: SadaqaJariyaScreen.link(code), sharePositionOrigin: origin);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.gratitudeImageError)));
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final isRtl = AppLocaleUtils.isRtlCode(lang);
    if (!_loaded) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final h = HijriCalendar.fromGregorian(DateTime.now());
    final monthName = AppLocaleUtils.hijriMonthName(h.month, lang);
    final dayStr = AppLocaleUtils.formatDigits(h.day, lang);
    final yearStr = AppLocaleUtils.formatDigits(h.year, lang);
    final entries = _monthEntries();
    final past = _all.entries.toList()..sort((a, b) => b.key.compareTo(a.key));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.gratitudeTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3B2A57), Color(0xFF1E3A4F)]),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$dayStr $monthName $yearStr', style: const TextStyle(color: Colors.white60, fontSize: 12.5)),
              const SizedBox(height: 6),
              Text(l10n.gratitudePrompt,
                  style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold, height: 1.4)),
              const SizedBox(height: 12),
              TextField(
                controller: _c,
                maxLines: 3,
                maxLength: 200,
                onChanged: (_) => setState(() => _saved = false),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: l10n.gratitudeHint,
                  hintStyle: const TextStyle(color: Colors.white38),
                  counterStyle: const TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.10),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _c.text.trim().isEmpty ? null : _save,
                  child: Text(_saved ? l10n.gratitudeSavedLabel : l10n.save),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.nightlight_round),
            title: Text(l10n.gratitudeNightlyTitle),
            subtitle: Text(l10n.gratitudeNightlySub),
            value: _remind,
            onChanged: (v) async {
              await GratitudeStore.setReminder(v);
              NotificationCoordinator.instance.rescheduleAll(force: true);
              setState(() => _remind = v);
            },
          ),
          const SizedBox(height: 6),
          Text(l10n.gratitudeMonthCardTitle(monthName, yearStr),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          if (entries.isEmpty)
            Text(l10n.gratitudeMonthEmpty,
                style: TextStyle(color: cs.onSurfaceVariant))
          else ...[
            Text(l10n.gratitudeMonthCount(AppLocaleUtils.formatDigits(entries.length, lang)),
                style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _sharing ? null : _share,
              icon: _sharing ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.ios_share_rounded),
              label: Text(l10n.gratitudeShareCard),
            ),
          ],
          const SizedBox(height: 18),
          Text(l10n.gratitudeHistoryTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          for (final e in past.take(40))
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: const Text('🤍', style: TextStyle(fontSize: 18)),
              title: Text(e.value),
              subtitle: Text(DateText.date(DateTime.parse(e.key), isRtl), style: const TextStyle(fontSize: 11.5)),
            ),
          const SizedBox(height: 20),
          Text(l10n.gratitudeDeviceOnlyNote, style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant)),
        ],
      ),
    );
  }
}

/// 1080 × 1350 card with the month's gratitude lines.
class GratitudeCard extends StatelessWidget {
  static const width = 1080.0;
  static const height = 1350.0;
  final List<(int, String)> entries;
  final String header;
  final String subtitle;
  final String Function(int) moreLabel;
  final String footer;
  final bool isRtl;
  final String lang;
  const GratitudeCard({
    super.key,
    required this.entries,
    required this.header,
    required this.subtitle,
    required this.moreLabel,
    required this.footer,
    required this.isRtl,
    required this.lang,
  });

  @override
  Widget build(BuildContext context) {
    final shown = entries.length > 11 ? entries.sublist(0, 11) : entries;
    final more = entries.length - shown.length;
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2B1F47), Color(0xFF1E3A4F)])),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(80, 90, 80, 60),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(
                child: Text(header,
                    style: const TextStyle(color: Color(0xFFE9C46A), fontSize: 58, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
              ),
              const SizedBox(height: 10),
              Center(child: Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 32, decoration: TextDecoration.none))),
              const SizedBox(height: 40),
              for (final e in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 56,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: Color(0x33E9C46A), shape: BoxShape.circle),
                      child: Text(AppLocaleUtils.formatDigits(e.$1, lang), style: const TextStyle(color: Color(0xFFE9C46A), fontSize: 26, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
                    ),
                    const SizedBox(width: 22),
                    Expanded(
                      child: Text(e.$2, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 32, height: 1.35, decoration: TextDecoration.none)),
                    ),
                  ]),
                ),
              if (more > 0) Text(moreLabel(more), style: const TextStyle(color: Colors.white60, fontSize: 28, decoration: TextDecoration.none)),
              const Spacer(),
              Center(child: Text(footer, style: const TextStyle(color: Colors.white38, fontSize: 26, decoration: TextDecoration.none))),
            ]),
          ),
        ),
      ),
    );
  }
}
