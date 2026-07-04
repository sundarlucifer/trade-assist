import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/calculation_providers.dart';

class CalculationScreen extends ConsumerWidget {
  const CalculationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calculation = ref.watch(calculationProvider);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: Padding(
              padding: .only(left: 8.0),
              child: SelectedStock(),
            ),
            leadingWidth: .infinity,
            actions: [SettingsButton()],
            actionsPadding: .symmetric(horizontal: 8),
          ),
          SliverList(delegate: SliverChildListDelegate([Text('Account')])),
        ],
      ),
      bottomNavigationBar: SafeArea(child: SwipeToExecute()),
    );
  }
}

class SwipeToExecute extends StatelessWidget {
  const SwipeToExecute({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: .all(16),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: .circular(30),
        border: .all(color: Colors.orange),
      ),
      alignment: .center,
      child: const Text(
        'Swipe to Execute >>>',
        style: TextStyle(fontSize: 18, fontWeight: .bold),
      ),
    );
  }
}

class SelectedStock extends StatelessWidget {
  const SelectedStock({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // TODO: Show stock selection modal
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.10),
              border: .all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.25),
                width: 1,
              ),
              borderRadius: .circular(12),
            ),
            child: Icon(
              Icons.trending_up,
              size: 14,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Row(
                mainAxisSize: .min,
                children: [
                  Text(
                    'APPL', // TODO: Read from state
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: .bold,
                      color: Theme.of(context).colorScheme.onSurface,
                      letterSpacing: -0.5,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: .only(top: 1),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 13,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Stock Name', // TODO: Read from state
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.secondaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outline,
          width: 1.0,
        ),
      ),
      child: InkWell(
        onTap: () => context.go('/settings'),
        borderRadius: .circular(12),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            Icons.settings,
            size: 15,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
