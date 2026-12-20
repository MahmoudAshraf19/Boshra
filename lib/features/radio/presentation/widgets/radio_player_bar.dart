import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../providers/radio_provider.dart';
import '../../../../core/theme/app_colors.dart';
import 'radio_image.dart';

class RadioPlayerBar extends StatelessWidget {
  const RadioPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RadioProvider>();
    final radio = provider.selectedRadio;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (radio == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkElevatedSurface : AppColors.lightSurface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Radio Image
            RadioImage(url: radio.img, name: radio.name, size: 50),
            const SizedBox(width: 12),
            
            // Radio Name and Status
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    radio.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    provider.isPlaying
                        ? AppLocalizations.of(context)!.radioLiveBadge
                        : AppLocalizations.of(context)!.closedStatus,
                    style: TextStyle(
                      fontSize: 12,
                      color: provider.isPlaying ? Colors.green : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            
            // Play/Pause Button
            IconButton(
              iconSize: 32,
              icon: provider.isBuffering
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    )
                  : Icon(
                      provider.isActive ? Icons.pause_circle_filled : Icons.play_circle_fill,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              onPressed: provider.isBuffering ? null : () => provider.togglePlayPause(),
            ),
          ],
        ),
      ),
    );
  }
}
