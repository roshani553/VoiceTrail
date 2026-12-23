import 'package:flutter/material.dart';

import 'app_shell.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const AppShell(),
    ),
  );
}
