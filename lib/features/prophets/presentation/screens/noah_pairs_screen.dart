import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/prophets_i18n.dart';
import '../../data/prophets_store.dart';
import '../widgets/prophets_ui.dart';

/// "Two of every kind": memory game with 6 pairs of animals.
class NoahPairsScreen extends StatefulWidget {
  const NoahPairsScreen({super.key});

  @override
  State<NoahPairsScreen> createState() => _NoahPairsScreenState();
}

class _NoahPairsScreenState extends State<NoahPairsScreen> {
  static const _emoji = ['🐘', '🦒', '🐑', '🐪', '🦁', '🦜'];
  late List<int> _cards;
  final Set<int> _open = {};
  final Set<int> _matched = {};
  int _moves = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset() {
    _cards = [for (var i = 0; i < _emoji.length; i++) ...[i, i]]..shuffle(math.Random());
    _open.clear();
    _matched.clear();
    _moves = 0;
    _busy = false;
  }

  Future<void> _tap(int i) async {
    if (_busy || _open.contains(i) || _matched.contains(i)) return;
    setState(() => _open.add(i));
    if (_open.length < 2) return;
    _moves++;
    _busy = true;
    final a = _open.first, b = _open.last;
    await Future<void>.delayed(const Duration(milliseconds: 750));
    if (!mounted) return;
    setState(() {
      if (_cards[a] == _cards[b]) _matched.addAll([a, b]);
      _open.clear();
      _busy = false;
    });
    if (_matched.length == _cards.length) _win();
  }

  Future<void> _win() async {
    final moves = _moves;
    final badges = await ProphetsStore.recordPairs(moves);
    if (!mounted) return;
    showBadgeToast(context, badges);
    final lang = PL.code(context);
    final stars = moves <= 8 ? 3 : (moves <= 12 ? 2 : 1);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: PC.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StarsRow(value: stars, size: 40),
            const SizedBox(height: 12),
            Text('${PL.ui(ctx, 'moves')}: ${PL.num(lang, moves)}',
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('+${PL.num(lang, 30)} ${PL.ui(ctx, 'xp')}', style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w700)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(_reset);
            },
            child: Text(PL.ui(ctx, 'replay'), style: const TextStyle(color: PC.gold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = PL.code(context);
    return Directionality(
      textDirection: PL.isRtl(context) ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: PC.bg0,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
          title: Text(PL.ui(context, 'pairs_game'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
            child: Column(
              children: [
                Text(PL.ui(context, 'pairs_sub'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _chip('${PL.ui(context, 'moves')}: ${PL.num(lang, _moves)}'),
                    const SizedBox(width: 10),
                    if (ProphetsStore.progress.value.pairsBest > 0)
                      _chip('${PL.ui(context, 'best')}: ${PL.num(lang, ProphetsStore.progress.value.pairsBest)}'),
                  ],
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 12, crossAxisSpacing: 12),
                    itemCount: _cards.length,
                    itemBuilder: (context, i) => _card(i),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(String s) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: PC.gold.withAlpha(30), borderRadius: BorderRadius.circular(20)),
        child: Text(s, style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w800, fontSize: 13)),
      );

  Widget _card(int i) {
    final show = _open.contains(i) || _matched.contains(i);
    final done = _matched.contains(i);
    return GestureDetector(
      onTap: () => _tap(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: show
              ? LinearGradient(colors: done ? [const Color(0xFF184B3A), const Color(0xFF0F2F27)] : [const Color(0xFF2A3A6E), const Color(0xFF16204A)])
              : const LinearGradient(colors: [Color(0xFF3A2E12), Color(0xFF1B1608)]),
          border: Border.all(color: done ? PC.teal : PC.gold.withAlpha(show ? 200 : 110), width: 1.4),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: show
                ? Text(_emoji[_cards[i]], key: ValueKey('e$i'), style: const TextStyle(fontSize: 44))
                : const Icon(Icons.water_drop_rounded, key: ValueKey('b'), color: PC.gold, size: 30),
          ),
        ),
      ),
    );
  }
}
