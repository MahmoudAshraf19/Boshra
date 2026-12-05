import 'package:flutter/material.dart';

import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/services/qibla_calculator.dart';
import '../controllers/qibla_controller.dart';
import '../widgets/location_permission_widget.dart';
import '../widgets/qibla_calibration_widget.dart';
import '../widgets/qibla_compass_widget.dart';

class QiblaScreen extends StatefulWidget {
  final QiblaController? controller;

  const QiblaScreen({super.key, this.controller});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> with WidgetsBindingObserver {
  late final QiblaController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? QiblaController();
    if (_ownsController) {
      _controller.init();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _controller.pauseSensors();
    } else if (state == AppLifecycleState.resumed) {
      _controller.resumeSensors();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          l10n.qiblaDirection,
          style: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: StreamBuilder<QiblaState>(
        stream: _controller.stateStream,
        initialData: _controller.currentState,
        builder: (context, snapshot) {
          final state = snapshot.data ?? _controller.currentState;

          if (state.status == QiblaStatus.requestLocation) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.isLocationError) {
            return LocationPermissionWidget(
              key: const ValueKey('location_permission'),
              onRetry: () => _controller.init(),
            );
          }

          return SafeArea(
            child: Column(
              children: [
                // Location Header (only shown if not in calibration)
                if (state.status != QiblaStatus.calibration)
                  Padding(
                    padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
                    child: Column(
                      children: [
                        Text(
                          (state.locationName != null && state.locationName!.isNotEmpty)
                              ? state.locationName!
                              : l10n.findingLocation,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colorScheme.onSurface,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (state.location != null)
                          Text(
                            QiblaCalculator.formatCoordinates(
                              state.location!.latitude,
                              state.location!.longitude,
                            ),
                            style: TextStyle(
                              color: colorScheme.onSurfaceVariant,
                              fontSize: 14,
                            ),
                          ),
                        if (state.isCachedLocation) ...[
                          const SizedBox(height: 4),
                          Text(
                            l10n.qiblaUsingCachedLocation,
                            style: TextStyle(
                              color: colorScheme.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: _buildBodyForState(context, state),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBodyForState(BuildContext context, QiblaState state) {
    switch (state.status) {
      case QiblaStatus.calibration:
        return const QiblaCalibrationWidget(key: ValueKey('calibration'));
      case QiblaStatus.unsupported:
        return _UnsupportedCompassView(
          key: const ValueKey('unsupported'),
          qiblaBearing: state.qiblaBearing,
          onRetry: () => _controller.init(),
        );
      case QiblaStatus.qiblaLocked:
      case QiblaStatus.active:
      case QiblaStatus.locationReady:
        return QiblaCompassWidget(key: const ValueKey('compass'), state: state);
      case QiblaStatus.requestLocation:
      case QiblaStatus.init:
        return const Center(child: CircularProgressIndicator());
      case QiblaStatus.permissionDenied:
      case QiblaStatus.locationDisabled:
      case QiblaStatus.locationUnavailable:
      case QiblaStatus.error:
        return LocationPermissionWidget(
          key: const ValueKey('location_permission'),
          onRetry: () => _controller.init(),
        );
    }
  }
}

/// Clean fallback view preserving Boshra's existing theme when a device lacks a magnetometer.
class _UnsupportedCompassView extends StatelessWidget {
  final double? qiblaBearing;
  final VoidCallback onRetry;

  const _UnsupportedCompassView({
    super.key,
    required this.qiblaBearing,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final degText = qiblaBearing != null
        ? AppLocaleUtils.formatDigits(qiblaBearing!.round(), lang)
        : '--';

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cs.primary.withValues(alpha: 0.12),
            ),
            child: Icon(Icons.explore_off_rounded, size: 44, color: cs.primary),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.qiblaUnsupportedTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.qiblaUnsupportedDesc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.55,
              color: cs.onSurfaceVariant,
            ),
          ),
          if (qiblaBearing != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: BoxDecoration(
                color: cs.primaryContainer.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
              ),
              child: Column(
                children: [
                  Text(
                    '$degText°',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.qiblaBearingFromNorth(degText),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(l10n.tafsirRetry),
          ),
        ],
      ),
    );
  }
}
