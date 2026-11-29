import 'package:flutter/material.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/services/telemetry.dart';
import '../../../../core/utils/date_text.dart';
import '../../../tracker/data/hijri_calendar.dart';
import '../../data/letters_store.dart';

/// "A letter to myself": write a short message now, it stays sealed until a Hijri date you pick
/// (next Ramadan, Arafah…) and then reaches you with a notification. Stored only on the device.
class LettersScreen extends StatefulWidget {
  /// Set when the screen is opened from a letter's notification → that letter opens straight away.
  final int? openLetterId;
  const LettersScreen({super.key, this.openLetterId});

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen> {
  List<Letter> _letters = const [];
  bool _loaded = false;
  bool _autoOpened = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await HijriCalendar.load();
    final l = await LettersStore.load();
    if (!mounted) return;
    setState(() {
      _letters = l;
      _loaded = true;
    });
    final id = widget.openLetterId;
    if (id != null && !_autoOpened) {
      _autoOpened = true;
      final i = l.indexWhere((e) => e.id == id);
      if (i >= 0 && l[i].availableAt(DateTime.now())) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _open(l[i]);
        });
      }
    }
  }

  String _timeOf(int hour, int minute) =>
      MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: hour, minute: minute));

  String _hijriOf(DateTime d) {
    final h = HijriCalendar.fromGregorian(d);
    return '${h.day} ${HijriCalendar.monthName(h.month, _ar)} ${h.year} ${t('هـ', 'AH')}';
  }

  Future<void> _compose() async {
    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _ComposeSheet(),
    );
    if (created == true) {
      Telemetry.log('letter_created');
      NotificationCoordinator.instance.rescheduleAll(force: true);
      await _load();
    }
  }

  Future<void> _open(Letter l) async {
    await LettersStore.markOpened(l.id);
    NotificationCoordinator.instance.rescheduleAll(force: true); // its notification is no longer needed
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('رسالة من نفسك ✉️', 'A letter from yourself ✉️')),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('كتبتها في ${_hijriOf(l.created)}', 'Written on ${_hijriOf(l.created)}'), style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 12),
            Text(l.text, style: const TextStyle(fontSize: 17, height: 1.7)),
          ]),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t('جزاك الله خيرًا يا نفسي', 'Thank you, my past self')))],
      ),
    );
    await _load();
  }

  Future<void> _delete(Letter l) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('حذف الرسالة؟', 'Delete the letter?')),
        content: Text(t('مش هتقدر تسترجعها.', 'You cannot get it back.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t('حذف', 'Delete'))),
        ],
      ),
    );
    if (ok == true) {
      await LettersStore.delete(l.id);
      NotificationCoordinator.instance.rescheduleAll(force: true);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    return Scaffold(
      appBar: AppBar(title: Text(t('رسالة لنفسي', 'A letter to myself'))),
      floatingActionButton: FloatingActionButton.extended(onPressed: _compose, icon: const Icon(Icons.edit_rounded), label: Text(t('اكتب رسالة', 'Write a letter'))),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _letters.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Text('✉️', style: TextStyle(fontSize: 56)),
                      const SizedBox(height: 12),
                      Text(t('اكتب رسالة قصيرة لنفسك، وتتفتح في ميعاد هجري تختاره.', 'Write a short letter to yourself, sealed until a Hijri date you choose.'),
                          textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.5)),
                      const SizedBox(height: 8),
                      Text(t('مثلًا: أول رمضان القادم — تتذكّر نيتك ودعاءك وقتها.', 'For example: the first of next Ramadan — to remember your intentions then.'),
                          textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant, height: 1.5)),
                    ]),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                  children: [
                    for (final l in _letters)
                      Builder(builder: (_) {
                        final ready = l.availableAt(now);
                        final days = DateTime(l.target.year, l.target.month, l.target.day).difference(DateTime(now.year, now.month, now.day)).inDays;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          elevation: 0,
                          color: ready && !l.opened ? Colors.amber.withValues(alpha: 0.18) : cs.surfaceContainerLow,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          child: ListTile(
                            leading: Text(l.opened ? '📖' : (ready ? '💌' : '🔒'), style: const TextStyle(fontSize: 26)),
                            title: Text(l.opened ? t('رسالة مفتوحة', 'Opened letter') : (ready ? t('وصلت رسالتك — افتحها!', 'Your letter has arrived — open it!') : t('رسالة مختومة', 'Sealed letter')),
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(
                              ready
                                  ? t('تاريخ الفتح: ${_hijriOf(l.target)} (${DateText.date(l.target, true)}) • ${_timeOf(l.hour, l.minute)}',
                                      'Opens: ${_hijriOf(l.target)} (${DateText.date(l.target, false)}) • ${_timeOf(l.hour, l.minute)}')
                                  : (days <= 0
                                      ? t('تُفتح النهارده الساعة ${_timeOf(l.hour, l.minute)}', 'Opens today at ${_timeOf(l.hour, l.minute)}')
                                      : t('تُفتح ${_hijriOf(l.target)} الساعة ${_timeOf(l.hour, l.minute)} — بعد $days يوم',
                                          'Opens ${_hijriOf(l.target)} at ${_timeOf(l.hour, l.minute)} — in $days days')),
                            ),
                            onTap: ready ? () => _open(l) : null,
                            trailing: IconButton(icon: const Icon(Icons.delete_outline_rounded), onPressed: () => _delete(l)),
                          ),
                        );
                      }),
                    const SizedBox(height: 8),
                    Text(t('الرسائل محفوظة على جهازك فقط؛ لو مسحت بيانات التطبيق هتضيع.', 'Letters live only on your device; clearing the app data deletes them.'),
                        style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant)),
                  ],
                ),
    );
  }
}

class _ComposeSheet extends StatefulWidget {
  const _ComposeSheet();

  @override
  State<_ComposeSheet> createState() => _ComposeSheetState();
}

class _ComposeSheetState extends State<_ComposeSheet> {
  final _c = TextEditingController();
  int _month = 9;
  int _day = 1;
  int _preset = 0;
  bool _custom = false;
  bool _busy = false;
  DateTime? _pickedDate; // a specific day chosen from the calendar (null → use the Hijri preset / custom date)
  TimeOfDay _time = const TimeOfDay(hour: 9, minute: 0);

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    await LettersStore.add(_c.text, _month, _day, date: _pickedDate, hour: _time.hour, minute: _time.minute);
    if (mounted) Navigator.pop(context, true);
  }

  DateTime get _target => LettersStore.resolveTarget(_month, _day, date: _pickedDate, hour: _time.hour, minute: _time.minute);
  DateTime get _opensAt => DateTime(_target.year, _target.month, _target.day, _time.hour, _time.minute);
  bool get _inFuture => _opensAt.isAfter(DateTime.now());

  Future<void> _pickDate() async {
    final today = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _pickedDate ?? DateTime(today.year, today.month, today.day),
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(today.year + 5, today.month, today.day),
    );
    if (d == null || !mounted) return;
    await HijriCalendar.load();
    final h = HijriCalendar.fromGregorian(d);
    setState(() {
      _pickedDate = d;
      _custom = false;
      _month = h.month;
      _day = h.day;
    });
  }

  Future<void> _pickTime() async {
    final x = await showTimePicker(context: context, initialTime: _time);
    if (x != null && mounted) setState(() => _time = x);
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    final h = HijriCalendar.fromGregorian(target);
    final timeLabel = MaterialLocalizations.of(context).formatTimeOfDay(_time);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('رسالة لنفسي ✉️', 'A letter to myself ✉️'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            controller: _c,
            maxLines: 5,
            maxLength: 600,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: t('اكتب نيتك، دعاءك، وصية لنفسك…', 'Write your intention, a du‘a, advice to yourself…'),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 10),
          Text(t('تتفتح في:', 'Opens on:'), style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < LettersStore.presets.length; i++)
              ChoiceChip(
                label: Text(_ar ? LettersStore.presets[i].ar : LettersStore.presets[i].en),
                selected: !_custom && _pickedDate == null && _preset == i,
                onSelected: (_) => setState(() {
                  _custom = false;
                  _pickedDate = null;
                  _preset = i;
                  _month = LettersStore.presets[i].month;
                  _day = LettersStore.presets[i].day;
                }),
              ),
            ChoiceChip(
              avatar: const Icon(Icons.calendar_month_rounded, size: 18),
              label: Text(t('اختار يوم', 'Pick a day')),
              selected: _pickedDate != null,
              onSelected: (_) => _pickDate(),
            ),
            ChoiceChip(
                label: Text(t('تاريخ هجري آخر', 'Another Hijri date')),
                selected: _custom && _pickedDate == null,
                onSelected: (_) => setState(() {
                      _custom = true;
                      _pickedDate = null;
                    })),
          ]),
          if (_custom)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(children: [
                Expanded(
                  child: DropdownButton<int>(
                    isExpanded: true,
                    value: _month,
                    items: [for (var m = 1; m <= 12; m++) DropdownMenuItem(value: m, child: Text(HijriCalendar.monthName(m, _ar)))],
                    onChanged: (v) => setState(() => _month = v ?? _month),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 90,
                  child: DropdownButton<int>(
                    isExpanded: true,
                    value: _day,
                    items: [for (var d = 1; d <= 30; d++) DropdownMenuItem(value: d, child: Text('$d'))],
                    onChanged: (v) => setState(() => _day = v ?? _day),
                  ),
                ),
              ]),
            ),
          const SizedBox(height: 12),
          Text(t('الساعة:', 'At:'), style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          OutlinedButton.icon(
            onPressed: _pickTime,
            icon: const Icon(Icons.access_time_rounded),
            label: Text(timeLabel),
          ),
          const SizedBox(height: 10),
          Text(
              t('هتوصلك الرسالة في إشعار يوم ${h.day} ${HijriCalendar.monthName(h.month, true)} ${h.year} هـ (${DateText.date(target, true)}) الساعة $timeLabel',
                  'You will get it as a notification on ${h.day} ${HijriCalendar.monthName(h.month, false)} ${h.year} AH (${DateText.date(target, false)}) at $timeLabel'),
              style: const TextStyle(fontSize: 12.5)),
          if (!_inFuture)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(t('الميعاد ده عدّى — اختار ساعة أو يوم لسه جاي.', 'That moment has already passed — pick a later time or day.'),
                  style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              onPressed: _busy || _c.text.trim().isEmpty || !_inFuture ? null : _save,
              icon: const Icon(Icons.lock_rounded),
              label: Text(t('اختم الرسالة', 'Seal the letter')),
            ),
          ),
        ]),
      ),
    );
  }
}
