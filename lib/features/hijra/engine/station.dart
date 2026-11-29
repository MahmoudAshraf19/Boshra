import '../data/hijra_content.dart';
import 'h3_env.dart';

/// Which soundscape plays at a given point of the walk.
enum AudioZone { nightOpen, cave, dayOpen, oasis, dusk }

/// One station of the Hijrah journey: a world, a path through it, and its narration.
abstract class HijraStation {
  const HijraStation();

  String get id;
  String get titleAr;
  String get titleEn;
  String get subtitleAr;
  String get subtitleEn;

  SceneEnv get env;

  /// Distance (m) along the path at which the walk ends.
  double get walkEnd;

  List<HijraCard> get cards;

  String get finaleTitleAr;
  String get finaleTitleEn;
  String get finaleBodyAr;
  String get finaleBodyEn;
  String get finaleNoteAr;
  String get finaleNoteEn;

  /// The station that follows this one (null = none yet).
  String? get nextId => null;

  /// Builds all meshes (called once, yields to the UI between stages).
  Future<WorldData> build({void Function(double)? onProgress});

  /// Camera base pose for distance [d] along the path.
  /// out: [0]=x, [1]=eye y, [2]=z, [3]=heading (yaw), [4]=spine coordinate s (cave) or -999.
  void pose(double d, List<double> out);

  double walkSpeed(double d);

  AudioZone audioZone(double d);

  /// 0..1 how deep inside the cave (for the vignette), 0 for open-air stations.
  double caveAmount(double d) => 0.0;

  /// True where the heart-beat (haptics + vignette) plays.
  bool inChamber(double d) => false;
}
