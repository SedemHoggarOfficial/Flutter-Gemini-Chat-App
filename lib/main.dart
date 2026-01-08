import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: kIsWeb && !kReleaseMode,
      builder: (context) => const MyApp(),
    ),
  );
}
