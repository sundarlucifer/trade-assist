import 'package:go_router/go_router.dart';
import 'package:trade_assist/features/settings/presentation/settings_screen.dart';

import '../../features/calculation/presentation/calculation_screen.dart';
import '../../features/orders/presentation/order_management_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, _) => CalculationScreen(),
      routes: [
      GoRoute(path: 'settings', builder: (_, _) => SettingsScreen())
      ],
    ),
    GoRoute(
      path: '/orders',
      builder: (_, _) => OrderManagementScreen(),
    ),
  ],
);
