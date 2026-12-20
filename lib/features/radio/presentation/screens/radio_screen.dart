import 'dart:ui' show FontFeature;

import '../../../../core/error/error_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/radio_provider.dart';
import '../widgets/radio_image.dart';
import '../widgets/radio_sheets.dart';
import '../../data/radio_catalog.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RadioProvider>().loadRadios();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RadioProvider>();
    final l10n = AppLocalizations.of(context)!;
    final radio = provider.selectedRadio;
    final compact = MediaQuery.of(context).size.height < 680;

    return Scaffold(
      backgroundColor: Colors.black, // fallback
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background_RadioScreen.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1B2316)), // Fallback dark olive
            ),
          ),
          // Gradient Overlay to ensure text readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.black.withValues(alpha: 0.6),
                    Colors.black.withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),

                if (provider.isLoading)
                  const Expanded(child: Center(child: CircularProgressIndicator(color: AppColors.lightGoldenAccent)))
                else if (provider.error != null)
                  Expanded(child: ErrorRetryView(message: AppLocalizations.of(context)!.radioLoadFailed, onRetry: provider.retryLoad))
                else if (radio != null) ...[
                  const Spacer(flex: 2),

                  // Artwork (disk-cached; falls back to a calm placeholder)
                  RadioImage(
                    url: radio.img,
                    name: radio.name,
                    size: compact ? 96 : 148,
                    radius: 28,
                  ),
                  SizedBox(height: compact ? 14 : 22),

                  // Radio name + favourite
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            radio.name,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'AmiriQuran',
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          tooltip: provider.isFavorite(radio) ? l10n.radioRemoveFavorite : l10n.radioAddFavorite,
                          icon: Icon(
                            provider.isFavorite(radio) ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            color: AppColors.lightGoldenAccent,
                          ),
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            provider.toggleFavorite(radio);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Subtitle
                  Text(
                    '${radioKindLabel(l10n, RadioCatalog.kindOf(radio))} - ${l10n.radioLiveStream}',
                    style: const TextStyle(fontSize: 15, color: Colors.white70),
                  ),

                  const Spacer(flex: 2),

                  // Progress Bar & Live Status
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          l10n.radioLiveBadge,
                          style: const TextStyle(
                            color: AppColors.lightGoldenAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 4,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                            activeTrackColor: AppColors.lightGoldenAccent,
                            inactiveTrackColor: Colors.white.withValues(alpha: 0.2),
                            thumbColor: AppColors.lightGoldenAccent,
                          ),
                          child: Slider(
                            value: 1.0, // Fixed to max for live stream
                            onChanged: (_) {}, // Disabled slider
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: compact ? 16 : 28),

                  // Main Audio Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 40,
                        icon: const Icon(Icons.skip_previous_rounded, color: Colors.white),
                        onPressed: () => provider.previousRadio(),
                      ),
                      const SizedBox(width: 24),
                      // Play/Pause with a real buffering indicator
                      GestureDetector(
                        onTap: provider.isBuffering ? null : () => provider.togglePlayPause(),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF3E5AB), // Vanilla/Beige color from mockup
                            shape: BoxShape.circle,
                          ),
                          child: provider.isBuffering
                              ? const Padding(
                                  padding: EdgeInsets.all(22),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3.2,
                                    color: Color(0xFF283618),
                                  ),
                                )
                              : Icon(
                                  provider.isActive ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                  size: 48,
                                  color: const Color(0xFF283618), // Dark olive color
                                ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      IconButton(
                        iconSize: 40,
                        icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
                        onPressed: () => provider.nextRadio(),
                      ),
                    ],
                  ),

                  // Status line: reconnecting / paused for the Adhan / error
                  _StatusLine(provider: provider, l10n: l10n),

                  const Spacer(flex: 1),

                  // Bottom row: sleep timer · volume · stations
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
                    child: Row(
                      children: [
                        _SleepButton(provider: provider),
                        const SizedBox(width: 4),
                        const Icon(Icons.volume_up_rounded, color: Colors.white, size: 24),
                        Expanded(
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 2,
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: Colors.white30,
                              thumbColor: Colors.white,
                            ),
                            child: Slider(
                              value: provider.volume,
                              onChanged: (val) => provider.setVolume(val),
                              onChangeEnd: (_) => provider.commitVolume(),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.radioStationsTitle,
                          icon: const Icon(Icons.queue_music_rounded, color: Colors.white, size: 28),
                          onPressed: () => showRadioListSheet(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Moon button: opens the sleep-timer sheet; shows the countdown while a timer is running.
class _SleepButton extends StatelessWidget {
  final RadioProvider provider;
  const _SleepButton({required this.provider});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Duration?>(
      valueListenable: provider.sleepRemaining,
      builder: (context, left, _) {
        final active = left != null;
        return InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => showRadioSleepSheet(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  active ? Icons.bedtime_rounded : Icons.bedtime_outlined,
                  color: active ? AppColors.lightGoldenAccent : Colors.white70,
                  size: 24,
                ),
                if (active) ...[
                  const SizedBox(width: 6),
                  Text(
                    formatRadioDuration(left),
                    style: const TextStyle(
                      color: AppColors.lightGoldenAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatusLine extends StatelessWidget {
  final RadioProvider provider;
  final AppLocalizations l10n;
  const _StatusLine({required this.provider, required this.l10n});

  @override
  Widget build(BuildContext context) {
    Widget? child;
    if (provider.pausedForAdhan) {
      child = _line(const Icon(Icons.mosque_rounded, color: AppColors.lightGoldenAccent, size: 18), l10n.radioAdhanPaused);
    } else if (provider.reconnecting) {
      child = _line(
        const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.lightGoldenAccent),
        ),
        l10n.radioReconnecting,
      );
    } else if (provider.playbackError != null) {
      child = Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off_rounded, color: AppColors.lightGoldenAccent, size: 18),
          const SizedBox(width: 8),
          Flexible(
            child: Text(l10n.radioPlaybackFailed, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => provider.playSelectedRadio(),
            child: Text(
              l10n.tafsirRetry,
              style: const TextStyle(color: AppColors.lightGoldenAccent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 24, right: 24),
      child: SizedBox(height: 36, child: child == null ? null : Center(child: child)),
    );
  }

  Widget _line(Widget leading, String text) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          leading,
          const SizedBox(width: 8),
          Flexible(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 13))),
        ],
      );
}
