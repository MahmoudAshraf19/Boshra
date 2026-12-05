import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/mawarith_engine.dart';
import '../../data/mawarith_i18n.dart';

/// Inheritance (mawarith) calculator. ADVISORY ONLY: a clear notice is shown every time the screen
/// opens, on top of the screen, above the result and inside the shared text. Must be reviewed by a
/// qualified scholar before publishing (see [kMawarithScholarReviewed]).
class MawarithScreen extends StatefulWidget {
  const MawarithScreen({super.key});

  @override
  State<MawarithScreen> createState() => _MawarithScreenState();
}

class _MawarithScreenState extends State<MawarithScreen> {
  bool _maleDeceased = true;
  final Map<Heir, int> _counts = {};
  final _estate = TextEditingController();
  final _debts = TextEditingController();
  final _bequest = TextEditingController();
  bool _mandatory = false;

  MawarithResult? _result;
  double? _net; // net estate to distribute
  bool _capped = false;
  String? _error;
  final _scroll = ScrollController();
  final _resultKey = GlobalKey();

  static const _groups = <String, List<Heir>>{
    'g_spouse': [Heir.husband, Heir.wife],
    'g_parents': [Heir.father, Heir.mother, Heir.grandfather, Heir.maternalGrandmother, Heir.paternalGrandmother],
    'g_children': [Heir.son, Heir.daughter, Heir.grandson, Heir.granddaughter],
    'g_siblings': [
      Heir.fullBrother,
      Heir.fullSister,
      Heir.paternalBrother,
      Heir.paternalSister,
      Heir.maternalBrother,
      Heir.maternalSister,
    ],
    'g_far': [
      Heir.fullNephew,
      Heir.paternalNephew,
      Heir.fullUncle,
      Heir.paternalUncle,
      Heir.fullCousin,
      Heir.paternalCousin,
    ],
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showDisclaimer());
  }

  @override
  void dispose() {
    _estate.dispose();
    _debts.dispose();
    _bequest.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _showDisclaimer() async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => PopScope(
        canPop: false,
        child: AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded, size: 40, color: Color(0xFFE65100)),
          title: Text(MawarithI18n.t(ctx, 'disc_title')),
          content: SingleChildScrollView(child: Text(MawarithI18n.t(ctx, 'disc_body'), style: const TextStyle(height: 1.6))),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(MawarithI18n.t(ctx, 'disc_ack')),
            ),
          ],
        ),
      ),
    );
  }

  int _n(Heir h) => _counts[h] ?? 0;

  void _change(Heir h, int delta) {
    final max = kSingleHeirs.contains(h) ? 1 : (h == Heir.wife ? 4 : 30);
    final v = (_n(h) + delta).clamp(0, max).toInt();
    if (h == Heir.wife && _n(h) == 4 && delta > 0) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(MawarithI18n.t(context, 'max_wives'))));
    }
    setState(() {
      _counts[h] = v;
      _result = null;
    });
  }

  double _parse(TextEditingController c) => double.tryParse(c.text.trim().replaceAll(',', '.')) ?? 0;

  void _calculate() {
    FocusScope.of(context).unfocus();
    final res = MawarithEngine.compute(_counts, maleDeceased: _maleDeceased);
    double? net;
    var capped = false;
    String? err;
    final estate = _parse(_estate);
    if (estate > 0) {
      final debts = _parse(_debts);
      if (debts > estate) {
        err = MawarithI18n.t(context, 'bad_numbers');
      } else {
        final afterDebts = estate - debts;
        var beq = _parse(_bequest);
        final cap = afterDebts / 3;
        if (beq > cap) {
          beq = cap;
          capped = true;
        }
        net = afterDebts - beq;
      }
    }
    setState(() {
      _result = res;
      _net = net;
      _capped = capped;
      _error = err;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _resultKey.currentContext;
      if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
    });
  }

  void _reset() {
    setState(() {
      _counts.clear();
      _estate.clear();
      _debts.clear();
      _bequest.clear();
      _mandatory = false;
      _result = null;
      _net = null;
      _error = null;
    });
  }

  String _money(double v) => v.toStringAsFixed(2);

  String _pct(Frac f) {
    final p = f.value * 100;
    final s = p.toStringAsFixed(2);
    return '${s.replaceFirst(RegExp(r'\.?0+$'), '')}%';
  }

  String _shareText() {
    final c = context;
    final r = _result;
    final b = StringBuffer()
      ..writeln('⚠️ ${MawarithI18n.t(c, 'disc_short')}')
      ..writeln()
      ..writeln('${MawarithI18n.t(c, 'menu_title')} — ${MawarithI18n.t(c, _maleDeceased ? 'male' : 'female')}')
      ..writeln();
    if (r != null) {
      for (final s in r.shares) {
        final amt = _net == null ? '' : ' = ${_money(_net! * s.total.value)}';
        b.writeln('• ${MawarithI18n.heir(c, s.heir)} (${s.count}): ${s.total} (${_pct(s.total)})$amt');
      }
    }
    b
      ..writeln()
      ..writeln('⚠️ ${MawarithI18n.t(c, 'disc_short')}');
    return b.toString();
  }

  // ---------------------------------------------------------------- UI

  @override
  Widget build(BuildContext context) {
    final t = MawarithI18n.t;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(t(context, 'menu_title'))),
      body: ListView(
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          if (!kMawarithScholarReviewed) _banner(t(context, 'review_pending'), Colors.red.shade700, Icons.gpp_maybe_rounded),
          _banner(t(context, 'disc_short'), const Color(0xFFE65100), Icons.warning_amber_rounded),
          const SizedBox(height: 8),
          _sectionTitle(t(context, 'sec_deceased')),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: true, label: Text(t(context, 'male')), icon: const Icon(Icons.man_rounded)),
              ButtonSegment(value: false, label: Text(t(context, 'female')), icon: const Icon(Icons.woman_rounded)),
            ],
            selected: {_maleDeceased},
            onSelectionChanged: (v) => setState(() {
              _maleDeceased = v.first;
              _result = null;
            }),
          ),
          const SizedBox(height: 16),
          _sectionTitle(t(context, 'sec_heirs')),
          for (final e in _groups.entries) _groupCard(e.key, e.value, cs),
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _mandatory,
            onChanged: (v) => setState(() => _mandatory = v ?? false),
            title: Text(t(context, 'mand_check'), style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(height: 8),
          _sectionTitle(t(context, 'sec_estate')),
          _field(_estate, t(context, 'estate_total')),
          _field(_debts, t(context, 'estate_debts')),
          _field(_bequest, t(context, 'estate_bequest')),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate_rounded),
                  label: Text(t(context, 'calc')),
                ),
              ),
              const SizedBox(width: 12),
              TextButton(onPressed: _reset, child: Text(t(context, 'reset'))),
            ],
          ),
          const SizedBox(height: 16),
          if (_result != null) _resultView(context, _result!, cs),
          const SizedBox(height: 16),
          _assumptions(context, cs),
        ],
      ),
    );
  }

  Widget _banner(String text, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w600, height: 1.4))),
        ],
      ),
    );
  }

  Widget _sectionTitle(String s) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(s, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      );

  Widget _field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: (_) => setState(() => _result = null),
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Widget _groupCard(String key, List<Heir> heirs, ColorScheme cs) {
    final visible = heirs.where((h) {
      if (h == Heir.husband) return !_maleDeceased;
      if (h == Heir.wife) return _maleDeceased;
      return true;
    }).toList();
    return Card(
      elevation: 0,
      color: cs.surfaceContainerLow,
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 4),
              child: Text(MawarithI18n.t(context, key), style: TextStyle(fontWeight: FontWeight.w700, color: cs.primary)),
            ),
            for (final h in visible)
              Row(
                children: [
                  Expanded(child: Text(MawarithI18n.heir(context, h), style: const TextStyle(fontSize: 14))),
                  IconButton.filledTonal(
                    visualDensity: VisualDensity.compact,
                    onPressed: _n(h) > 0 ? () => _change(h, -1) : null,
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  SizedBox(width: 32, child: Center(child: Text('${_n(h)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)))),
                  IconButton.filledTonal(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _change(h, 1),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _resultView(BuildContext context, MawarithResult r, ColorScheme cs) {
    final t = MawarithI18n.t;
    final children = <Widget>[
      _banner(t(context, 'disc_short'), const Color(0xFFE65100), Icons.warning_amber_rounded),
    ];

    if (r.issue == MawarithIssue.noHeirs) {
      children.add(_note(t(context, 'issue_none'), cs.primary));
    } else if (r.issue == MawarithIssue.grandfatherWithSiblings) {
      children.add(_note(t(context, 'issue_gf'), Colors.red.shade700));
    } else if (r.issue == MawarithIssue.mushtarakah) {
      children.add(_note(t(context, 'issue_mushtarakah'), Colors.red.shade700));
    } else {
      if (r.issue == MawarithIssue.spouseOnlyRemainder) {
        children.add(_note(t(context, 'issue_spouse'), Colors.red.shade700));
      }
      if (_error != null) children.add(_note(_error!, Colors.red.shade700));
      if (_net != null) {
        children.add(Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('${t(context, 'net_estate')}: ${_money(_net!)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ));
        if (_capped) children.add(_note(t(context, 'bequest_capped'), cs.primary));
      }
      for (final s in r.shares) {
        children.add(_shareRow(context, s, cs));
      }
      if (r.excluded.isNotEmpty) {
        children.add(Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(t(context, 'excluded_title'), style: const TextStyle(fontWeight: FontWeight.w700)),
        ));
        for (final x in r.excluded) {
          children.add(Text('• ${MawarithI18n.heir(context, x.heir)} (${x.count})', style: TextStyle(color: cs.onSurfaceVariant)));
        }
      }
      if (r.awl) children.add(_note(t(context, 'note_awl', {'a': r.awlFrom, 'b': r.awlTo}), cs.primary));
      if (r.radd) children.add(_note(t(context, 'note_radd'), cs.primary));
      if (r.umariyya) children.add(_note(t(context, 'note_umar'), cs.primary));
      if (_mandatory) children.add(_note(t(context, 'mand_note'), const Color(0xFFE65100)));
      if (r.shares.isNotEmpty) {
        children.add(const SizedBox(height: 8));
        children.add(OutlinedButton.icon(
          onPressed: () => Share.share(_shareText()),
          icon: const Icon(Icons.share_rounded),
          label: Text(t(context, 'share_btn')),
        ));
      }
    }
    if (!kMawarithScholarReviewed) {
      children.add(const SizedBox(height: 8));
      children.add(_banner(t(context, 'review_pending'), Colors.red.shade700, Icons.gpp_maybe_rounded));
    }

    return Column(
      key: _resultKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_sectionTitle(t(context, 'result')), ...children],
    );
  }

  Widget _note(String text, Color color) => Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 13, height: 1.5)),
      );

  Widget _shareRow(BuildContext context, HeirShare s, ColorScheme cs) {
    final t = MawarithI18n.t;
    final kind = switch (s.kind) {
      ShareKind.fixed => t(context, 'k_fixed'),
      ShareKind.residuary => t(context, 'k_res'),
      ShareKind.fixedAndResiduary => t(context, 'k_both'),
    };
    return Card(
      elevation: 0,
      color: cs.surfaceContainerLow,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('${MawarithI18n.heir(context, s.heir)} × ${s.count}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('${s.total}  (${_pct(s.total)})', style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
              ],
            ),
            const SizedBox(height: 4),
            Text(kind, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
            if (s.count > 1)
              Text('${t(context, 'each_col')}: ${s.each}  (${_pct(s.each)})', style: const TextStyle(fontSize: 13)),
            if (_net != null) ...[
              Text('${t(context, 'amount_col')}: ${_money(_net! * s.total.value)}', style: const TextStyle(fontSize: 13)),
              if (s.count > 1) Text('${t(context, 'each_col')}: ${_money(_net! * s.each.value)}', style: const TextStyle(fontSize: 13)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _assumptions(BuildContext context, ColorScheme cs) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(MawarithI18n.t(context, 'assume_title'), style: const TextStyle(fontWeight: FontWeight.w700)),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(MawarithI18n.t(context, 'assume_body'), style: const TextStyle(height: 1.6, fontSize: 13)),
        ),
      ],
    );
  }
}
