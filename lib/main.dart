import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trade_assist/core/routing/app_router.dart';

void main() {
  runApp(ProviderScope(child: TradeAssistApp()));
}

class TradeAssistApp extends StatelessWidget {
  const TradeAssistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router);
  }
}
