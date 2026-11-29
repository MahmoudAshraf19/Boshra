import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../data/treasure_data.dart';
import '../../data/treasure_store.dart';

/// Friday treasure chest: a surprise every week (rare dua, hadith or short story) that joins your collection.
class TreasureScreen extends StatefulWidget {
  const TreasureScreen({super.key});

  @override
  State<TreasureScreen> createState() => _TreasureScreenState();
}

class _TreasureScreenState extends State<TreasureScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  TreasureState? _s;
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    final s = await TreasureStore.load();
    if (mounted) setState(() => _s = s);
  }

  Future<void> _open() async {
    if (_opening) return;
    setState(() => _opening = true);
    HapticFeedback.mediumImpact();
    await _shake.forward(from: 0);
    final idx = await TreasureStore.open();
    await _reload();
    if (!mounted) return;
    setState(() => _opening = false);
    if (idx != null) _showItem(TreasureData.all[idx], isNew: true);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final s = _s;
    final total = TreasureData.all.length;
    final ar = context.isAr;
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('صندوق الكنز', 'Treasure Chest'))),
      body: s == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
              children: [
                _chest(context, cs, s),
                const SizedBox(height: 24),
                Text(
                  context.qt('🗂️ مجموعتي (${qNum(s.opened.toSet().length, ar)}/${qNum(total, ar)})',
                      '🗂️ My collection (${s.opened.toSet().length}/$total)'),
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: total,
                  itemBuilder: (c, i) => _slot(c, cs, i, s),
                ),
              ],
            ),
    );
  }

  Widget _chest(BuildContext context, ColorScheme cs, TreasureState s) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: s.canOpen
              ? [const Color(0xFFDDA15E), const Color(0xFFBC6C25)]
              : [cs.surfaceContainerHighest, cs.surfaceContainerHighest.withValues(alpha: 0.6)],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _shake,
            builder: (_, child) => Transform.rotate(angle: sin(_shake.value * pi * 8) * 0.18 * (1 - _shake.value), child: child),
            child: Text(s.canOpen ? '🎁' : '📦', style: const TextStyle(fontSize: 84)),
          ),
          const SizedBox(height: 8),
          Text(
            s.canOpen ? context.qt('صندوق الجمعة جاهز!', 'Your Friday chest is ready!') : context.qt('الصندوق مغلق', 'The chest is closed'),
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: s.canOpen ? Colors.white : null),
          ),
          const SizedBox(height: 6),
          Text(
            s.canOpen
                ? context.qt('فيه مفاجأة: دعاء نادر أو معلومة أو قصة قصيرة', 'A surprise inside: a rare dua, a fact or a short story')
                : context.qt('الصندوق الجاي بعد ${s.daysLeft == 1 ? 'يوم واحد' : s.daysLeft == 2 ? 'يومين' : '${qNum(s.daysLeft, true)} أيام'}',
                    'Next chest in ${s.daysLeft} day${s.daysLeft == 1 ? '' : 's'}'),
            textAlign: TextAlign.center,
            style: TextStyle(color: s.canOpen ? Colors.white70 : cs.onSurfaceVariant),
          ),
          if (s.canOpen) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFFBC6C25)),
              onPressed: _opening ? null : _open,
              icon: const Icon(Icons.card_giftcard_rounded),
              label: Text(context.qt('افتح الصندوق', 'Open the chest')),
            ),
          ],
        ],
      ),
    );
  }

  Widget _slot(BuildContext context, ColorScheme cs, int slot, TreasureState s) {
    final have = slot < s.opened.length;
    final item = have ? TreasureData.all[s.opened[slot]] : null;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: item == null ? null : () => _showItem(item),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: item == null ? cs.surfaceContainerHighest.withValues(alpha: 0.45) : cs.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item?.emoji ?? '🔒', style: TextStyle(fontSize: 30, color: item == null ? Colors.grey : null)),
            const SizedBox(height: 6),
            Text(
              item == null ? context.qt('لسه مقفول', 'Locked') : context.qt(item.titleAr, item.titleEn),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: item == null ? cs.onSurfaceVariant : null),
            ),
          ],
        ),
      ),
    );
  }

  void _showItem(TreasureItem it, {bool isNew = false}) {
    final kind = switch (it.kind) {
      TreasureKind.dua => context.qt('🤲 دعاء', '🤲 Dua'),
      TreasureKind.fact => context.qt('💡 معلومة', '💡 Fact'),
      TreasureKind.story => context.qt('📖 قصة', '📖 Story'),
    };
    final rarity = switch (it.rarity) {
      3 => context.qt('نادر ⭐⭐⭐', 'Rare ⭐⭐⭐'),
      2 => context.qt('مميّز ⭐⭐', 'Special ⭐⭐'),
      _ => context.qt('عادي ⭐', 'Common ⭐'),
    };
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        final isDua = it.kind != TreasureKind.story;
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isNew)
                  Text(context.qt('🎉 كنز جديد!', '🎉 New treasure!'), style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold, fontSize: 16)),
                Text(it.emoji, style: const TextStyle(fontSize: 64)),
                Text(context.qt(it.titleAr, it.titleEn), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Wrap(spacing: 8, children: [Chip(label: Text(kind)), Chip(label: Text(rarity))]),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(18)),
                  child: Text(
                    context.qt(it.textAr, it.textEn),
                    textAlign: isDua ? TextAlign.center : TextAlign.start,
                    style: TextStyle(fontSize: isDua && context.isAr ? 20 : 16, height: 1.9),
                  ),
                ),
                const SizedBox(height: 10),
                Text(context.qt(it.noteAr, it.noteEn), textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant, height: 1.6)),
                const SizedBox(height: 4),
                Text(context.qt(it.srcAr, it.srcEn), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: '${context.qt(it.textAr, it.textEn)}\n— ${context.qt(it.srcAr, it.srcEn)}'));
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.qt('تم النسخ', 'Copied'))));
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: Text(context.qt('نسخ', 'Copy')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
