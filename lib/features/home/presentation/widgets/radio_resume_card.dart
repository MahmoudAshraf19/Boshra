import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../radio/data/radio_catalog.dart';
import '../../../radio/presentation/providers/radio_provider.dart';
import '../../../radio/presentation/widgets/radio_image.dart';
import '../../../radio/presentation/widgets/radio_sheets.dart';

/// One-tap shortcut to the last station the user listened to (or their first favourite).
/// Renders nothing until the user has listened to / saved a station.
class RadioResumeCard extends StatefulWidget {
  /// Opens the Radio tab (full player) when the card body is tapped.
  final VoidCallback? onOpenRadio;

  const RadioResumeCard({super.key, this.onOpenRadio});

  @override
  State<RadioResumeCard> createState() => _RadioResumeCardState();
}

class _RadioResumeCardState extends State<RadioResumeCard> {
  @override
  void initState() {
    super.initState();
    // Local data only: no network request just because the home screen was opened.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<RadioProvider>().ensureLocalLoaded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<RadioProvider>();
    final radio = p.selectedRadio;
    if (!p.hasResume || radio == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final playing = p.isActive;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Material(
        color: isDark ? AppColors.darkElevatedSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: widget.onOpenRadio,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.lightGoldenAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                RadioImage(url: radio.img, name: radio.name, size: 52, radius: 14),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.radioContinueListening,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        radio.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        playing ? l10n.radioLiveBadge : radioKindLabel(l10n, RadioCatalog.kindOf(radio)),
                        style: TextStyle(
                          fontSize: 12,
                          color: playing ? AppColors.lightSuccess : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightGoldenAccent,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    iconSize: 30,
                    color: AppColors.lightPrimaryDark,
                    tooltip: playing ? null : l10n.radioTapToPlay,
                    icon: p.isBuffering
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.lightPrimaryDark),
                          )
                        : Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                    onPressed: p.isBuffering
                        ? null
                        : () {
                            HapticFeedback.lightImpact();
                            p.togglePlayPause();
                          },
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
