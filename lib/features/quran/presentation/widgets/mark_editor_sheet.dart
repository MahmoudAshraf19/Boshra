import 'package:flutter/material.dart';
import '../../data/marks/marks_store.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_text_source.dart';

/// Bottom sheet to bookmark / highlight an ayah: collection, colour, note.
Future<void> showMarkEditor(BuildContext host, {required int surah, required int ayah}) async {
  await MarksStore.instance.load();
  if (!host.mounted) return;
  await showModalBottomSheet<void>(
    context: host,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _MarkEditor(surah: surah, ayah: ayah),
  );
}

class _MarkEditor extends StatefulWidget {
  final int surah;
  final int ayah;
  const _MarkEditor({required this.surah, required this.ayah});

  @override
  State<_MarkEditor> createState() => _MarkEditorState();
}

class _MarkEditorState extends State<_MarkEditor> {
  final _store = MarksStore.instance;
  late String _collection;
  late int _color;
  late final TextEditingController _note;
  late final bool _existing;

  @override
  void initState() {
    super.initState();
    final m = _store.markFor(widget.surah, widget.ayah);
    _existing = m != null;
    _collection = m?.collection ?? 'bookmark';
    _color = m?.colorIdx ?? 0;
    _note = TextEditingController(text: m?.note ?? '');
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _newCollection() async {
    final c = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.qt('مجموعة جديدة', 'New collection')),
        content: TextField(
            controller: c, autofocus: true, decoration: InputDecoration(hintText: ctx.qt('اسم المجموعة', 'Name'))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.qt('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(ctx.qt('إضافة', 'Add'))),
        ],
      ),
    );
    c.dispose();
    if (name == null || name.trim().isEmpty) return;
    final col = await _store.addCollection(name);
    if (mounted) setState(() => _collection = col.id);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final sName = QuranTextSource.meta(widget.surah).name;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$sName · ${context.qt('آية', 'Ayah')} ${qNum(widget.ayah, ar)}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: cs.primary)),
          const SizedBox(height: 16),
          Text(context.qt('المجموعة', 'Collection'), style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: _store,
            builder: (_, __) => Wrap(spacing: 8, runSpacing: 4, children: [
              for (final c in _store.collections)
                ChoiceChip(
                  avatar: Icon(c.icon, size: 16),
                  label: Text(ar ? c.ar : c.en),
                  selected: _collection == c.id,
                  onSelected: (_) => setState(() => _collection = c.id),
                ),
              ActionChip(
                  avatar: const Icon(Icons.add, size: 16),
                  label: Text(context.qt('جديدة', 'New')),
                  onPressed: _newCollection),
            ]),
          ),
          const SizedBox(height: 16),
          Text(context.qt('لون التظليل', 'Highlight colour'), style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Row(children: [
            for (var i = 0; i < MarkPalette.colors.length; i++)
              GestureDetector(
                onTap: () => setState(() => _color = i),
                child: Container(
                  margin: const EdgeInsetsDirectional.only(end: 12),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: MarkPalette.colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(color: _color == i ? cs.onSurface : Colors.transparent, width: 2.5),
                  ),
                  child: _color == i ? const Icon(Icons.check, size: 18, color: Colors.white) : null,
                ),
              ),
          ]),
          const SizedBox(height: 16),
          TextField(
            controller: _note,
            minLines: 2,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: context.qt('ملاحظة (اختياري)', 'Note (optional)'),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 16),
          Row(children: [
            if (_existing)
              TextButton.icon(
                icon: const Icon(Icons.delete_outline),
                label: Text(context.qt('حذف', 'Remove')),
                style: TextButton.styleFrom(foregroundColor: cs.error),
                onPressed: () async {
                  await _store.remove(widget.surah, widget.ayah);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            const Spacer(),
            FilledButton.icon(
              icon: const Icon(Icons.bookmark_added_rounded),
              label: Text(context.qt('حفظ', 'Save')),
              onPressed: () async {
                await _store.upsert(widget.surah, widget.ayah,
                    collection: _collection, colorIdx: _color, note: _note.text);
                if (context.mounted) Navigator.pop(context);
              },
            ),
          ]),
        ]),
      ),
    );
  }
}
