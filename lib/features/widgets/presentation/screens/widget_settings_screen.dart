import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../data/widget_settings.dart';
import '../../data/widget_strings.dart';
import '../../data/widget_sync_service.dart';

/// Settings → "Home screen widget". The user decides whether the widgets are shown (default: on).
class WidgetSettingsScreen extends StatefulWidget {
  const WidgetSettingsScreen({super.key});

  @override
  State<WidgetSettingsScreen> createState() => _WidgetSettingsScreenState();
}

class _WidgetSettingsScreenState extends State<WidgetSettingsScreen> {
  bool _enabled = true;
  bool _pinSupported = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final e = await WidgetSettings.isEnabled();
    final p = await WidgetSyncService.pinSupported();
    if (mounted) {
      setState(() {
        _enabled = e;
        _pinSupported = p;
        _loaded = true;
      });
    }
  }

  Future<void> _requestPin(BuildContext ctx, Map<String, String> s, {required bool gardenWidget}) async {
    try {
      await WidgetSyncService.sync();
      await WidgetSyncService.requestPin(gardenWidget: gardenWidget);
    } catch (_) {
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(content: Text(s['pinNo']!)),
        );
      }
    }
  }

  Future<void> _toggle(bool v) async {
    HapticFeedback.selectionClick();
    setState(() => _enabled = v);
    await WidgetSettings.setEnabled(v);
    await WidgetSyncService.sync();
  }

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final s = WidgetStrings.of(lang);
    final cs = Theme.of(context).colorScheme;
    final names = [s['fajr']!, s['dhuhr']!, s['asr']!, s['maghrib']!, s['isha']!];

    return Scaffold(
      appBar: AppBar(title: Text(s['title']!), centerTitle: true),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(16), children: [
              Text(s['subtitle']!, style: TextStyle(color: cs.onSurfaceVariant, height: 1.5)),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
                child: SwitchListTile(
                  value: _enabled,
                  onChanged: _toggle,
                  title: Text(s['enable']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(s['enableSub']!),
                  secondary: const Icon(Icons.widgets_outlined),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: _enabled ? 1 : 0.35,
                child: Column(children: [
                  _NextPreview(label: s['next']!, name: names[2]),
                  const SizedBox(height: 12),
                  _GardenPreview(title: s['garden']!, names: names),
                ]),
              ),
              const SizedBox(height: 20),
              if (_enabled && _pinSupported) ...[
                FilledButton.icon(
                  key: const Key('pin_next_prayer_widget_btn'),
                  onPressed: () => _requestPin(context, s, gardenWidget: false),
                  icon: const Icon(Icons.access_time_filled_rounded),
                  label: Text(s['addNext'] ?? s['add']!),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  key: const Key('pin_garden_widget_btn'),
                  onPressed: () => _requestPin(context, s, gardenWidget: true),
                  icon: const Icon(Icons.add_to_home_screen_rounded),
                  label: Text(s['addGarden'] ?? s['add']!),
                ),
              ],
              if (_enabled) ...[
                const SizedBox(height: 10),
                Text(s['help']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.5)),
              ],
            ]),
    );
  }
}

const _bg = Color(0xFF151D17);
const _accent = Color(0xFFD98A52);

class _NextPreview extends StatelessWidget {
  final String label, name;
  const _NextPreview({required this.label, required this.name});

  @override
  Widget build(BuildContext context) => Container(
        width: 170,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: _bg, borderRadius: BorderRadius.circular(22)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('00:24:02',
              style: TextStyle(color: _accent, fontSize: 24, fontWeight: FontWeight.w600, letterSpacing: 1)),
        ]),
      );
}

class _GardenPreview extends StatelessWidget {
  final String title;
  final List<String> names;
  const _GardenPreview({required this.title, required this.names});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: _bg, borderRadius: BorderRadius.circular(22)),
        child: Column(children: [
          Row(children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: _accent.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
              child: const Text('🔥 8', style: TextStyle(color: _accent, fontWeight: FontWeight.bold)),
            ),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            for (var i = 0; i < 5; i++)
              Expanded(
                child: Column(children: [
                  Text(i < 2 ? '🌳' : '🌱', style: const TextStyle(fontSize: 26)),
                  Text(names[i], style: const TextStyle(color: Colors.white70, fontSize: 11), maxLines: 1),
                  Icon(i < 2 ? Icons.check_circle : Icons.circle_outlined,
                      size: 16, color: i < 2 ? Colors.greenAccent : Colors.white38),
                ]),
              ),
          ]),
        ]),
      );
}
