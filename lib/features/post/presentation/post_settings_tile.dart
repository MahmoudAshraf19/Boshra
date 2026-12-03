import 'package:flutter/material.dart';

import '../data/post_store.dart';
import '../data/post_strings.dart';
import 'post_screen.dart';

/// "Receive Bushra's letters" – a row with a switch for the app's Settings screen.
/// Looks like the other settings rows (round tinted icon, title, subtitle) and follows the app theme.
///  • ON  (first time): shows the explanation + consent sheet, then turns receiving on
///  • ON/OFF afterwards: just flips receiving (sending stays possible)
/// While receiving is on, a letter that waits in the queue is handed to this person as soon as they are available.
class PostReceiveTile extends StatelessWidget {
  const PostReceiveTile({super.key});

  Future<void> _toggle(BuildContext context, bool want) async {
    final store = PostStore.instance;
    if (want && !store.consent) {
      await showPostOnboarding(
        context,
      ); // its own switch decides; the tile follows the store
      return;
    }
    await store.setReceive(want);
  }

  @override
  Widget build(BuildContext context) {
    final store = PostStore.instance;
    final s = PostStrings.of(context);
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final on = store.consent && store.receive;
        return InkWell(
          onTap: () => _toggle(context, !on),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDark
                        ? cs.primaryContainer
                        : cs.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mail_outline_rounded,
                    size: 20,
                    color: isDark ? cs.onPrimaryContainer : cs.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.t('set_tile_title', name: store.birdName),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.t('set_receive_sub'),
                        style: TextStyle(
                          fontSize: 13,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(value: on, onChanged: (v) => _toggle(context, v)),
              ],
            ),
          ),
        );
      },
    );
  }
}
