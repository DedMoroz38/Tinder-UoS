import 'package:flutter/material.dart';
import 'router.dart';
import 'shared/themes/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter App',
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}