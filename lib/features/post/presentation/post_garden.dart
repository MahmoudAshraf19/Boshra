import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/post_store.dart';
import '../data/post_strings.dart';
import 'post_bird.dart';
import 'post_screen.dart';
import 'post_widgets.dart';

/// Lives inside the Prayer Garden's stack (wrap the usual Bushra companion with it):
///  • a letter is waiting      → Bushra holds a letter and says there is a letter for you; tap opens it
///  • a letter of mine is out  → Bushra flies around with a letter: "…is delivering your letter and will be back"
///  • otherwise                → the normal [companion]
/// Use it as `Positioned.fill(child: PostGardenLayer(companion: …))`.
class PostGardenLayer extends StatelessWidget {
  const PostGardenLayer({super.key, required this.companion});
  final Widget companion;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: PostStore.instance,
      builder: (context, _) {
        final store = PostStore.instance;
        final s = PostStrings.of(context);
        // keep notification language = the language the person uses in the app
        PostStore.instance.syncLang(Localizations.localeOf(context).languageCode);
        if (store.hasInbox) return _GardenInbox(s: s, name: store.birdName);
        if (store.isFlying)
          return _GardenFlight(
            s: s,
            name: store.birdName,
            minutes: store.flightMinutesLeft,
          );
        return companion;
      },
    );
  }
}

class _GardenInbox extends StatelessWidget {
  const _GardenInbox({required this.s, required this.name});
  final PostStrings s;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.bottomStart,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 2, start: 2),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const PostScreen(openInbox: true),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(
                width: 74,
                height: 74,
                child: PostBirdLive(
                  size: 74,
                  holdScroll: true,
                  eyes: PostEyes.happy,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 34),
                child: PostBubble(
                  maxWidth: 190,
                  child: Text(s.t('garden_inbox', name: name)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GardenFlight extends StatefulWidget {
  const _GardenFlight({
    required this.s,
    required this.name,
    required this.minutes,
  });
  final PostStrings s;
  final String name;
  final int minutes;

  @override
  State<_GardenFlight> createState() => _GardenFlightState();
}

class _GardenFlightState extends State<_GardenFlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        const size = 66.0;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedBuilder(
              animation: _c,
              builder: (_, __) {
                final t = _c.value * 2 * math.pi;
                final x = (box.maxWidth - size) * (0.5 + 0.42 * math.sin(t));
                final y = 26 + 18 * (0.5 + 0.5 * math.sin(t * 2 + 1));
                final heading = math.cos(t) >= 0
                    ? 1.0
                    : -1.0; // mirror when flying back
                return Positioned(
                  left: x,
                  bottom: y,
                  child: Transform.scale(
                    scaleX: heading,
                    child: const PostBirdLive(
                      size: size,
                      flying: true,
                      holdScroll: true,
                    ),
                  ),
                );
              },
            ),
            PositionedDirectional(
              start: 8,
              top: 4,
              child: PostBubble(
                maxWidth: math.min(260, box.maxWidth - 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.s.t('garden_flying', name: widget.name)),
                    if (widget.minutes > 0)
                      Text(
                        widget.s.t('st_flying_min', min: widget.minutes),
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11.5,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
