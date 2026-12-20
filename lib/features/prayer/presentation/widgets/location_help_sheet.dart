import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/permissions/permission_center.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import 'city_picker_sheet.dart';

/// Step-by-step help for "my phone can't get / gets the wrong location", tailored to the
/// phone's brand (Samsung, Xiaomi, Huawei, Oppo/Vivo/Realme/OnePlus, generic Android).
/// Returns true when the user asks to retry.
class LocationHelpSheet extends StatelessWidget {
  final String? issue;
  const LocationHelpSheet({super.key, this.issue});

  static Future<bool> show(BuildContext context, {String? issue}) async {
    final r = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => LocationHelpSheet(issue: issue),
    );
    return r ?? false;
  }

  List<String> _steps(String brand, AppLocalizations l10n) {
    final common = [l10n.locHelpStepCommon];
    if (brand.contains('samsung')) {
      return [
        ...common,
        l10n.locHelpStepSamsungAccuracy,
        l10n.locHelpStepGoogleAccuracy,
        l10n.locHelpStepAppPerm,
        l10n.locHelpStepPowerSaving,
        l10n.locHelpStepMockOff,
      ];
    }
    if (brand.contains('xiaomi') || brand.contains('redmi') || brand.contains('poco')) {
      return [
        ...common,
        l10n.locHelpStepGoogleAccuracy,
        l10n.locHelpStepAppPerm,
        l10n.locHelpStepBattery,
      ];
    }
    if (brand.contains('huawei') || brand.contains('honor')) {
      return [
        ...common,
        l10n.locHelpStepHuawei,
        l10n.locHelpStepAppPerm,
      ];
    }
    if (brand.contains('oppo') || brand.contains('realme') || brand.contains('vivo') || brand.contains('oneplus')) {
      return [
        ...common,
        l10n.locHelpStepGoogleAccuracy,
        l10n.locHelpStepAppPerm,
        l10n.locHelpStepBattery,
      ];
    }
    return [
      ...common,
      l10n.locHelpStepGoogleAccuracy,
      l10n.locHelpStepAppPerm,
    ];
  }

  String _headline(AppLocalizations l10n) {
    switch (issue) {
      case 'service_off':
        return l10n.locHelpServiceOff;
      case 'permission_denied':
      case 'permission_forever':
        return l10n.locHelpPermissionDenied;
      case 'mock_location':
        return l10n.locHelpMockLocation;
      case 'tz_mismatch':
        return l10n.locHelpTzMismatch;
      default:
        return l10n.locHelpInaccurate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final cs = Theme.of(context).colorScheme;
    return FutureBuilder<String>(
      future: PermissionCenter.brand(),
      builder: (context, snap) {
        final steps = _steps(snap.data ?? '', l10n);
        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            Text(_headline(l10n), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(
              l10n.locHelpIntro,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < steps.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  CircleAvatar(radius: 12, backgroundColor: cs.primary, child: Text(AppLocaleUtils.formatDigits(i + 1, lang), style: TextStyle(color: cs.onPrimary, fontSize: 12))),
                  const SizedBox(width: 10),
                  Expanded(child: Text(steps[i], style: const TextStyle(height: 1.5))),
                ]),
              ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: () => LocationService().openAccuracySettings(),
              icon: const Icon(Icons.location_searching_rounded),
              label: Text(l10n.locHelpOpenAccuracy),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => Geolocator.openAppSettings(),
              icon: const Icon(Icons.settings_applications_rounded),
              label: Text(l10n.locHelpOpenAppSettings),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () async {
                final changed = await CityPickerSheet.show(context);
                if (changed && context.mounted) Navigator.pop(context, false);
              },
              icon: const Icon(Icons.location_city_rounded),
              label: Text(l10n.locHelpChooseCity),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.tafsirRetry),
            ),
          ],
        );
      },
    );
  }
}
