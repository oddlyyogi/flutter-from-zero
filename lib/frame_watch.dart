import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

void watchFrames() {
  var frames = 0;
  var slow = 0;
  var worst = 0;
  SchedulerBinding.instance.addTimingsCallback((timings) {
    for (final timing in timings) {
      final build = timing.buildDuration.inMilliseconds;
      final raster = timing.rasterDuration.inMilliseconds;
      frames++;
      if (build > 16 || raster > 16) slow++;
      worst = max(worst, max(build, raster));
    }
    if (frames >= 30) {
      debugPrint(
        'frames: $frames, over 16 ms: $slow, worst: $worst ms',
      );
      frames = 0;
      slow = 0;
      worst = 0;
    }
  });
}
