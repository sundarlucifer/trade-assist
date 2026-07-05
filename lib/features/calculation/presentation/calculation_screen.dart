import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CalculationScreen extends ConsumerWidget {
  const CalculationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: Padding(padding: .only(left: 18), child: SelectedStock()),
            leadingWidth: .infinity,
            actions: [SettingsButton()],
            actionsPadding: .only(right: 18),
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
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 60,
      margin: .all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: .circular(16),
        border: .all(color: colors.primary),
      ),
      alignment: .center,
      child: Text(
        'Swipe to Execute >>>',
        style: TextStyle(
          fontSize: 18,
          color: colors.primary.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}

class SelectedStock extends StatelessWidget {
  const SelectedStock({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {}, // TODO: Show stock selection modal
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.10),
              border: .all(
                color: colors.primary.withValues(alpha: 0.25),
                width: 1,
              ),
              borderRadius: .circular(10),
            ),
            child: Icon(Icons.trending_up, size: 14, color: colors.primary),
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
                      fontSize: 15,
                      fontWeight: .bold,
                      letterSpacing: -0.38,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: .only(top: 1),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Stock Name', // TODO: Read from state
                style: TextStyle(
                  fontSize: 10,
                  height: 1,
                  color: colors.onSurfaceVariant,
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
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: colors.outline, width: 1),
      ),
      child: InkWell(
        onTap: () => context.go('/settings'),
        borderRadius: .circular(12),
        child: SizedBox(
          width: 33,
          height: 33,
          child: Icon(Icons.settings, size: 15),
        ),
      ),
    );
  }
}
