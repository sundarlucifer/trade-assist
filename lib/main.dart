import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_providers.dart';

void main() {
  runApp(ProviderScope(child: TradeAssistApp()));
}

class TradeAssistApp extends ConsumerWidget {
  const TradeAssistApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ref.watch(themeProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
