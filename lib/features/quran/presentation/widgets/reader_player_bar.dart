import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_text_source.dart';
import '../../data/reader_settings.dart';

/// Floating mini-player shown over the Mushaf while audio plays.
/// Follow-along toggle, previous/next ayah, speed, repeat (each ayah ×N / loop surah / next surah),
/// sleep timer, and close.
class ReaderPlayerBar extends StatelessWidget {
  const ReaderPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    final pb = ReaderPlayback.instance;
    return AnimatedBuilder(
      animation: Listenable.merge([pb.current, pb.loading, ReaderSettings.look]),
      builder: (context, _) {
        final cur = pb.current.value;
        if (cur == null && !pb.loading.value) return const SizedBox.shrink();
        final p = ReaderSettings.paletteOf(context);
        final l10n = AppLocalizations.of(context)!;
        final lang = Localizations.localeOf(context).languageCode;
        final isRtl = AppLocaleUtils.isRtlCode(lang);
        final surahName = cur == null ? '' : (isRtl ? QuranTextSource.meta(cur.surah).name : QuranTextSource.meta(cur.surah).englishName);
        final bg = p.dark ? Color.alphaBlend(Colors.white.withValues(alpha: 0.08), p.bg) : Color.alphaBlend(p.accent.withValues(alpha: 0.10), Colors.white);

        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Material(
              elevation: 10,
              color: bg,
              borderRadius: BorderRadius.circular(22),
              shadowColor: Colors.black54,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 8, 8),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Row(children: [
                    Icon(Icons.graphic_eq_rounded, color: p.accent, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        cur == null
                            ? l10n.loadingEllipsis
                            : '$surahName · ${l10n.ayahLabel} ${AppLocaleUtils.formatDigits(cur.ayah, lang)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: FontWeight.bold, color: p.fg, fontSize: 14),
                      ),
                    ),
                    _SleepChip(pb: pb, p: p),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: l10n.stopAction,
                      icon: Icon(Icons.close_rounded, color: p.muted),
                      onPressed: pb.stop,
                    ),
                  ]),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    ValueListenableBuilder<bool>(
                      valueListenable: pb.follow,
                      builder: (_, f, __) => IconButton(
                        tooltip: l10n.readerFollowAlongTip,
                        icon: Icon(f ? Icons.my_location_rounded : Icons.location_disabled_rounded,
                            color: f ? p.accent : p.muted),
                        onPressed: () => pb.setFollow(!f),
                      ),
                    ),
                    ValueListenableBuilder<double>(
                      valueListenable: pb.speed,
                      builder: (_, s, __) => TextButton(
                        style: TextButton.styleFrom(minimumSize: const Size(44, 36), padding: EdgeInsets.zero),
                        onPressed: pb.cycleSpeed,
                        child: Text('${s}x',
                            style: TextStyle(color: p.accent, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    IconButton(
                      iconSize: 30,
                      color: p.fg,
                      icon: const Icon(Icons.skip_previous_rounded),
                      onPressed: pb.prev,
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: pb.playing,
                      builder: (_, playing, __) => Container(
                        decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle),
                        child: IconButton(
                          iconSize: 32,
                          color: p.dark ? Colors.black : Colors.white,
                          icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                          onPressed: pb.toggle,
                        ),
                      ),
                    ),
                    IconButton(
                      iconSize: 30,
                      color: p.fg,
                      icon: const Icon(Icons.skip_next_rounded),
                      onPressed: pb.next,
                    ),
                    _RepeatButton(pb: pb, p: p),
                  ]),
                ]),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RepeatButton extends StatelessWidget {
  final ReaderPlayback pb;
  final ReaderPalette p;
  const _RepeatButton({required this.pb, required this.p});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([pb.repeatEach, pb.loopSurah, pb.autoNextSurah]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context)!;
        final on = pb.repeatEach.value != 1 || pb.loopSurah.value || pb.autoNextSurah.value;
        final n = pb.repeatEach.value;
        return IconButton(
          tooltip: l10n.readerRepeatTip,
          icon: Stack(clipBehavior: Clip.none, children: [
            Icon(n == 1 ? Icons.repeat_rounded : Icons.repeat_one_rounded, color: on ? p.accent : p.muted),
            if (n >= 2 || n == 0)
              Positioned(
                right: -6,
                top: -6,
                child: Text(n == 0 ? '∞' : '×$n',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: p.accent)),
              ),
          ]),
          onPressed: () => _showRepeatSheet(context),
        );
      },
    );
  }

  void _showRepeatSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => AnimatedBuilder(
        animation: Listenable.merge([pb.repeatEach, pb.loopSurah, pb.autoNextSurah]),
        builder: (ctx, _) {
          final cs = Theme.of(ctx).colorScheme;
          final l10n = AppLocalizations.of(ctx)!;
          Widget chip(int v, String label) => ChoiceChip(
                label: Text(label),
                selected: pb.repeatEach.value == v,
                onSelected: (_) => pb.setRepeatEach(v),
              );
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.readerRepeatEachAyah,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: cs.onSurface)),
              const SizedBox(height: 4),
              Text(l10n.readerRepeatEachSub,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, children: [
                chip(1, l10n.readerRepeatOff),
                chip(2, '×2'),
                chip(3, '×3'),
                chip(5, '×5'),
                chip(0, l10n.readerRepeatEndless),
              ]),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.readerLoopSurah),
                value: pb.loopSurah.value,
                onChanged: pb.setLoopSurah,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.readerAutoNextSurah),
                value: pb.autoNextSurah.value,
                onChanged: pb.setAutoNextSurah,
              ),
            ]),
          );
        },
      ),
    );
  }
}

class _SleepChip extends StatelessWidget {
  final ReaderPlayback pb;
  final ReaderPalette p;
  const _SleepChip({required this.pb, required this.p});

  String _fmt(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([pb.sleepLeft, pb.sleepAtSurahEnd]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context)!;
        final left = pb.sleepLeft.value;
        final atEnd = pb.sleepAtSurahEnd.value;
        final on = left != null || atEnd;
        return TextButton.icon(
          style: TextButton.styleFrom(minimumSize: const Size(0, 34), padding: const EdgeInsets.symmetric(horizontal: 8)),
          onPressed: () => _showSleepSheet(context),
          icon: Icon(Icons.bedtime_rounded, size: 18, color: on ? p.accent : p.muted),
          label: Text(
            left != null ? _fmt(left) : (atEnd ? l10n.readerEndOfSurah : l10n.readerSleepChip),
            style: TextStyle(fontSize: 12, color: on ? p.accent : p.muted),
          ),
        );
      },
    );
  }

  void _showSleepSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        final lang = Localizations.localeOf(ctx).languageCode;
        Widget tile(String label, VoidCallback onTap, {IconData icon = Icons.timer_outlined}) => ListTile(
              leading: Icon(icon),
              title: Text(label),
              onTap: () {
                Navigator.pop(ctx);
                onTap();
              },
            );
        return SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(l10n.radioSleepTitle,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            for (final m in const [10, 15, 30, 45, 60])
              tile(l10n.radioSleepMinutes(AppLocaleUtils.formatDigits(m, lang)), () => pb.setSleep(Duration(minutes: m))),
            tile(l10n.readerAtEndOfSurah,
                () => pb.setSleep(null, atSurahEnd: true),
                icon: Icons.flag_outlined),
            tile(l10n.radioSleepCancel, () => pb.setSleep(null), icon: Icons.timer_off_outlined),
            const SizedBox(height: 8),
          ]),
        );
      },
    );
  }
}
