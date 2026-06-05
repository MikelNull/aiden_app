import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Expone inclinación del dispositivo para fondos y pet reactivos.
class DeviceTiltService extends ChangeNotifier {
  double tiltX = 0;
  double tiltY = 0;
  StreamSubscription<AccelerometerEvent>? _sub;

  void start() {
    if (_sub != null) return;
    _sub = accelerometerEventStream().listen((e) {
      // Suavizado simple: valores típicos ±10 m/s²
      tiltX = (e.x / 10).clamp(-1.0, 1.0);
      tiltY = (e.y / 10).clamp(-1.0, 1.0);
      notifyListeners();
    });
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }

  @override
  void dispose() {
    stop();
    super.dispose();
  }
}
