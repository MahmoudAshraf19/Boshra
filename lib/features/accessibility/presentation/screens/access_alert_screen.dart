import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/services/adhan_native_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../prayer/domain/prayer_settings.dart';

/// OPTIONAL visual + vibration alerts for each prayer, for anyone who prefers not to depend on sound
/// (deaf, hard of hearing, or simply in a quiet place). The user decides everything here:
/// nothing is switched on automatically and the app never tries to guess a disability.
class AccessAlertScreen extends StatefulWidget {
  const AccessAlertScreen({super.key});

  @override
  State<AccessAlertScreen> createState() => _AccessAlertScreenState();
}

class _AccessAlertScreenState extends State<AccessAlertScreen> {
  bool _vibrate = false;
  bool _flash = false;
  int _seconds = 20;
  bool _loaded = false;

  /// On-durations in ms, same table as the native side (AccessAlert.kt).
  static const _patterns = [
    [900],
    [300, 300],
    [300, 300, 300],
    [300, 900],
    [300, 300, 300, 300],
  ];

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    AdhanNativeService.instance.stopAccess();
    super.dispose();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _vibrate = p.getBool('access_vibrate') ?? false;
      _flash = p.getBool('access_flash') ?? false;
      _seconds = p.getInt('access_seconds') ?? 20;
      _loaded = true;
    });
  }

  Future<void> _setBool(String k, bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(k, v);
    setState(() {
      if (k == 'access_vibrate') _vibrate = v;
      if (k == 'access_flash') _flash = v;
    });
  }

  Future<void> _setSeconds(int s) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('access_seconds', s);
    setState(() => _seconds = s);
  }

  Future<void> _setAllSilent(bool silent) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(silent ? t('جعل الصلوات بدون صوت؟', 'Make prayers silent?') : t('إرجاع الأذان؟', 'Bring the Adhan back?')),
        content: Text(silent
            ? t('هيتحوّل إشعار كل صلاة إلى إشعار بدون صوت (مرئي فقط). الاهتزاز والوميض اللي فعّلتهم هنا بيشتغلوا في نفس وقت الصلاة. تقدر ترجّع الأذان في أي وقت.',
                'Every prayer will become a silent (visual) notification. The vibration/flash you enabled here still fire at prayer time. You can bring the Adhan back any time.')
            : t('هيرجع الأذان الكامل لكل الصلوات.', 'The full Adhan returns for all prayers.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t('تأكيد', 'Confirm'))),
        ],
      ),
    );
    if (ok != true) return;
    var s = await PrayerSettings.load();
    for (var i = 0; i < 5; i++) {
      s = s.withSound(i, silent ? 'silent' : 'adhan');
    }
    await s.save();
    await NotificationCoordinator.instance.rescheduleAll(force: true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(silent ? t('تم — الصلوات بدون صوت الآن', 'Done — prayers are silent now') : t('تم — الأذان رجع', 'Done — the Adhan is back'))));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final names = [l.fajr, l.dhuhr, l.asr, l.maghrib, l.isha];

    return Scaffold(
      appBar: AppBar(title: Text(t('تنبيه بالاهتزاز والضوء', 'Vibration & light alerts'))),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: cs.primaryContainer.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(18)),
                  child: Text(
                    t('خيار اختياري لمن يفضّل ألا يعتمد على الصوت وحده (الصم وضعاف السمع، أو الأماكن الهادئة). أنت اللي بتقرّر: مفيش حاجة بتتفعّل لوحدها، وتقدر توقفها في أي وقت.',
                        'An optional setting for anyone who prefers not to rely on sound alone (deaf, hard of hearing, or quiet places). You decide: nothing turns on by itself and you can switch it off any time.'),
                    style: const TextStyle(height: 1.5),
                  ),
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.vibration_rounded),
                  title: Text(t('اهتزاز مميز لكل صلاة', 'A distinct vibration for each prayer')),
                  subtitle: Text(t('نمط مختلف لكل صلاة، يعمل حتى والموبايل صامت والتطبيق مقفول', 'A different pattern per prayer; works when the phone is silent and the app is closed')),
                  value: _vibrate,
                  onChanged: (v) => _setBool('access_vibrate', v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.flashlight_on_rounded),
                  title: Text(t('وميض فلاش الكاميرا', 'Camera flash')),
                  subtitle: Text(t('بنفس النمط. الوميض بطيء (أقل من مرتين في الثانية). لو عندك حساسية من الضوء الوامض اتركه مقفولًا.',
                      'Same pattern. The flash is slow (under 2 per second). If you are sensitive to flashing light, keep it off.')),
                  value: _flash,
                  onChanged: (v) => _setBool('access_flash', v),
                ),
                const SizedBox(height: 6),
                Text(t('مدة التنبيه', 'How long it lasts'), style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Wrap(spacing: 8, children: [
                  for (final s in const [10, 20, 30, 60])
                    ChoiceChip(label: Text(t('$s ثانية', '$s s')), selected: _seconds == s, onSelected: (_) => _setSeconds(s)),
                ]),
                const SizedBox(height: 18),
                Text(t('أنماط الصلوات (اضغط للتجربة)', 'Prayer patterns (tap to try)'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (var i = 0; i < 5; i++)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    elevation: 0,
                    color: cs.surfaceContainerLow,
                    child: ListTile(
                      title: Text(names[i], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(children: [
                          for (final on in _patterns[i])
                            Container(
                              margin: const EdgeInsetsDirectional.only(end: 6),
                              width: on / 900 * 42 + 10,
                              height: 12,
                              decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(6)),
                            ),
                        ]),
                      ),
                      trailing: FilledButton.tonal(
                        onPressed: () => AdhanNativeService.instance.previewAccess(i),
                        child: Text(t('جرّب', 'Try')),
                      ),
                    ),
                  ),
                Text(t('التجربة بتشغّل الاهتزاز والوميض حتى لو كانوا مقفولين فوق (لمدة ثواني).', 'Trying plays the vibration and flash for a few seconds even if they are switched off above.'),
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                const SizedBox(height: 18),
                Text(t('الأذان بدون صوت', 'Silent Adhan'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(t('لو عايز تعتمد على الاهتزاز والضوء بس، اجعل كل الصلوات إشعارات صامتة بضغطة. (تقدر تضبط كل صلاة لوحدها من «نوع إشعار الصلاة».)',
                    'To rely on vibration and light only, make every prayer a silent notification in one tap. (You can set each prayer separately in "Alert type per prayer".)'),
                    style: TextStyle(color: cs.onSurfaceVariant, height: 1.45)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, children: [
                  FilledButton.icon(
                      onPressed: () => _setAllSilent(true), icon: const Icon(Icons.volume_off_rounded), label: Text(t('كل الصلوات بدون صوت', 'All prayers silent'))),
                  OutlinedButton.icon(
                      onPressed: () => _setAllSilent(false), icon: const Icon(Icons.volume_up_rounded), label: Text(t('إرجاع الأذان', 'Bring the Adhan back'))),
                ]),
                const SizedBox(height: 24),
              ],
            ),
    );
  }
}
