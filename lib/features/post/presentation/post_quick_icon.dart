import 'package:flutter/material.dart';

import '../data/post_store.dart';
import 'post_bird.dart';
import 'post_widgets.dart';

/// The icon of the quick-access tile: Bushra holding her letter. The tile paints the gradient square,
/// this draws what is inside it (bird + soft glow) and [PostQuickBadge] the "you have a letter" mark.
class PostQuickIcon extends StatelessWidget {
  const PostQuickIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withValues(alpha: 0.28),
                Colors.white.withValues(alpha: 0),
              ],
            ),
          ),
        ),
        const PostBirdLive(size: 52, holdScroll: true),
      ],
    );
  }
}

/// Badge for the corner of the 60×60 tile (mirrors in RTL); only visible when a letter is waiting.
class PostQuickBadge extends StatelessWidget {
  const PostQuickBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: PostStore.instance,
      builder: (_, __) => PostStore.instance.hasInbox
          ? const PositionedDirectional(top: -6, end: -6, child: PostBadge())
          : const SizedBox.shrink(),
    );
  }
}
