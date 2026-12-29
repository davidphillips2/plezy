import 'package:flutter_test/flutter_test.dart';
import 'package:plezy/screens/video_player_screen.dart';
import 'package:plezy/utils/platform_detector.dart';

void main() {
  setUp(TvDetectionService.debugReset);
  tearDown(TvDetectionService.debugReset);

  test('automotive background policy pauses independently of handheld and TV detection', () {
    expect(shouldPauseVideoForBackground(isHandheld: false, isTv: false, isAutomotive: true), isTrue);
    expect(shouldPauseVideoForBackground(isHandheld: true, isTv: false, isAutomotive: false), isTrue);
    expect(shouldPauseVideoForBackground(isHandheld: false, isTv: true, isAutomotive: false), isTrue);
    expect(shouldPauseVideoForBackground(isHandheld: false, isTv: false, isAutomotive: false), isFalse);
  });
}
