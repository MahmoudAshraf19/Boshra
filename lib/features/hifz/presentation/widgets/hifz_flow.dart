import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../data/hifz_achievements.dart';
import '../../data/hifz_store.dart';
import 'hifz_widgets.dart';

/// Everything that must happen when a memorisation session ends:
/// time + session count, new badges (celebrated once), and fresh notifications —
/// e.g. today's "streak at risk" reminder is cancelled the moment the user has practised.
Future<void> hifzFinishSession(BuildContext context, {required int seconds}) async {
  final s = HifzStore.instance;
  s.addSeconds(seconds);
  s.sessionDone();
  final fresh = await s.checkAchievements();
  await s.flush();
  unawaited(NotificationCoordinator.instance.rescheduleAll(force: true));
  if (!context.mounted || fresh.isEmpty) return;
  final ar = context.isAr;
  await showHifzUnlocked(context, [
    for (final a in fresh) (a.icon, ar ? a.ar : a.en, ar ? a.descAr : a.descEn),
  ]);
}

/// Re-plans the notifications after a setting / goal change.
void hifzReschedule() => unawaited(NotificationCoordinator.instance.rescheduleAll(force: true));
