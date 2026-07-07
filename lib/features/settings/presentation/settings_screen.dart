import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_providers.dart' as tp;

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 18),
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Material(
              child: Row(
                children: [
                  Icon(Icons.chevron_left, size: 18, color: colors.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text('BACK', style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Text('Dark Mode'),
              const Spacer(),
              TextButton(
                onPressed: () => ref.read(tp.themeProvider.notifier).toggle(),
                child: Text('Toggle'),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
