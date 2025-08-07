import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'service_locator.dart' as di;

void main() {
  di.init();
  runApp(const ProviderScope(child: MyApp()));
}