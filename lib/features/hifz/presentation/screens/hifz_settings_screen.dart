import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';

/// Daily targets, reminder times and learning preferences.
class HifzSettingsScreen extends StatefulWidget {
  const HifzSettingsScreen({super.key});

  @override
  State<HifzSettingsScreen> createState() => _HifzSettingsScreenState();
}

class _HifzSettingsScreenState extends State<HifzSettingsScreen> {
  final _store = HifzStore.instance;
  late HifzSettings _s = HifzSettings();
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      _s = HifzSettings.fromJson(_store.settings.toJson());
      if (mounted) setState(() => _ready = true);
    });
  }

  Future<void> _save() async {
    await _store.updateSettings(_s);
    hifzReschedule();
  }

  Widget _time(String title, bool on, int h, int m, ValueChanged<bool> onOn, void Function(int, int) onTime) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final l10n = AppLocalizations.of(context)!;
    return Column(children: [
      SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(title), value: on, onChanged: onOn),
      if (on)
        ListTile(
          contentPadding: const EdgeInsetsDirectional.only(start: 16),
          leading: const Icon(Icons.schedule_rounded),
          title: Text(l10n.hifzTimeLabel),
          trailing: Text(hifzTimeLabel(h, m, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
          onTap: () async {
            final t = await pickHifzTime(context, h, m);
            if (t != null) onTime(t.hour, t.minute);
          },
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.hifzSettingsTitle), centerTitle: true),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : _body(context),
    );
  }

  Widget _body(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return ListView(padding: const EdgeInsets.all(20), children: [
      HifzSectionTitle(l10n.hifzDailyTargets),
      Text(l10n.hifzDailyNewLabel(AppLocaleUtils.formatDigits(_s.dailyNew, lang))),
      Slider(value: _s.dailyNew.toDouble(), min: 1, max: 30, divisions: 29, label: '${_s.dailyNew}', onChanged: (v) => setState(() => _s.dailyNew = v.round()), onChangeEnd: (_) => _save()),
      Text(l10n.hifzReviewPerSession(AppLocaleUtils.formatDigits(_s.reviewPerSession, lang))),
      Slider(value: _s.reviewPerSession.toDouble(), min: 5, max: 60, divisions: 11, label: '${_s.reviewPerSession}', onChanged: (v) => setState(() => _s.reviewPerSession = v.round()), onChangeEnd: (_) => _save()),
      Text(l10n.hifzMaxInterval(AppLocaleUtils.formatDigits(_s.maxInterval, lang))),
      Slider(value: _s.maxInterval.toDouble(), min: 14, max: 180, divisions: 83, label: '${_s.maxInterval}', onChanged: (v) => setState(() => _s.maxInterval = v.round()), onChangeEnd: (_) => _save()),
      HifzSectionTitle(l10n.hifzWhileLearning),
      Text(l10n.hifzRepeatListen(AppLocaleUtils.formatDigits(_s.repeatListen, lang))),
      Slider(value: _s.repeatListen.toDouble(), min: 1, max: 10, divisions: 9, label: '${_s.repeatListen}', onChanged: (v) => setState(() => _s.repeatListen = v.round()), onChangeEnd: (_) => _save()),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.hifzHintInReviews),
        subtitle: Text(l10n.hifzHintInReviewsSub),
        value: _s.hint,
        onChanged: (v) {
          setState(() => _s.hint = v);
          _save();
        },
      ),
      HifzSectionTitle(l10n.hifzRemindersSection),
      _time(l10n.hifzDailyNewReminder, _s.planOn, _s.planH, _s.planM, (v) {
        setState(() => _s.planOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.planH = h;
          _s.planM = m;
        });
        _save();
      }),
      _time(l10n.hifzReviewReminder, _s.reviewOn, _s.reviewH, _s.reviewM, (v) {
        setState(() => _s.reviewOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.reviewH = h;
          _s.reviewM = m;
        });
        _save();
      }),
      _time(l10n.hifzStreakProtection, _s.streakOn, _s.streakH, _s.streakM, (v) {
        setState(() => _s.streakOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.streakH = h;
          _s.streakM = m;
        });
        _save();
      }),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.hifzComebackTitle),
        subtitle: Text(l10n.hifzComebackSub),
        value: _s.comebackOn,
        onChanged: (v) {
          setState(() => _s.comebackOn = v);
          _save();
        },
      ),
      const SizedBox(height: 8),
      Text(l10n.hifzReminderFootnote,
          style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]);
  }
}
