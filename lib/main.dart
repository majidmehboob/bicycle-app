import 'package:bicycle/screens/auth/layout.dart';
import 'package:bicycle/screens/layout.dart';
import 'package:bicycle/widgets/scafford_second.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'core/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: !kDebugMode,
      theme: AppTheme.appTheme,
      home: const ScaffordSecond(),
    );
  }
}

