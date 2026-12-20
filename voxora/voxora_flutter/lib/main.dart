import 'package:flutter/material.dart';

import 'client.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voxora',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const _PlaceholderHome(),
    );
  }
}

/// Temporary screen. Will be replaced by the real AppShell in Step 2.
class _PlaceholderHome extends StatelessWidget {
  const _PlaceholderHome();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Voxora',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}