import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../routes/app_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Serenity Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Prototype starter ready.'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go(AppRoutes.prototype),
              child: const Text('Open Prototype'),
            ),
          ],
        ),
      ),
    );
  }
}
