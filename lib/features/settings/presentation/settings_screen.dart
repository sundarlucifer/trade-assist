import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trade_assist/features/calculation/presentation/widgets/input_field.dart';
import 'package:trade_assist/features/settings/presentation/widgets/toggle_button.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_providers.dart' as tp;

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: _appBar(context),
      body: ListView(
        padding: .symmetric(horizontal: 15),
        children: [
          _Broker(),
          const SizedBox(height: 18.75),
          _Appearance(),
          const SizedBox(height: 18.75),
          _Paper(),
          const SizedBox(height: 18.75),
          _AppInfo(),
          const SizedBox(height: 18.75),
        ],
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppBar(
      title: const Text(
        'Settings',
        style: TextStyle(fontSize: 15, height: 1.5, fontWeight: .w600),
      ),
      centerTitle: true,
      leadingWidth: 80,
      leading: Padding(
        padding: .only(left: 18.75),
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Material(
            color: Colors.transparent,
            child: Row(
              children: [
                Icon(
                  Icons.chevron_left,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 5.63),
                Text(
                  'BACK',
                  style: TextStyle(
                    height: 1.33,
                    fontSize: 11.25,
                    fontWeight: .w500,
                    letterSpacing: 0.56,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Appearance extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    var mode = ref.watch(tp.themeProvider);
    return Column(
      children: [
        Padding(
          padding: .symmetric(horizontal: 3.75),
          child: Row(
            children: [
              Text('APPEARANCE', style: TextStyle(fontSize: 10, height: 1.5)),
              const SizedBox(width: 7.5),
              Expanded(
                child: Container(height: 1, color: colors.outlineVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 7.5),
        Container(
          decoration: BoxDecoration(
            borderRadius: .circular(9.63),
            color: colors.surfaceContainerLowest,
            border: .all(color: colors.outlineVariant),
          ),
          child: Padding(
            padding: .symmetric(horizontal: 15, vertical: 13.13),
            child: Row(
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    borderRadius: .circular(5.63),
                    color: colors.surfaceContainer,
                    border: .all(color: colors.outlineVariant),
                  ),
                  child: Center(
                    child: mode == .dark
                        ? Transform.rotate(
                            angle: math.pi * 0.75,
                            child: Icon(
                              Icons.mode_night_outlined,
                              size: 13,
                              color: colors.tertiary,
                            ),
                          )
                        : Icon(
                            Icons.wb_sunny_outlined,
                            size: 13,
                            color: AppColors.yellow,
                          ),
                  ),
                ),
                const SizedBox(width: 11.25),
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Dark Mode',
                      style: TextStyle(
                        fontSize: 13.13,
                        fontWeight: .w500,
                        color: colors.onSurface,
                      ),
                    ),
                    // TODO: Update with state
                    Text(
                      '${mode == .dark ? 'Dark' : 'Light'} theme active',
                      style: TextStyle(fontSize: 10),
                    ),
                  ],
                ),
                const Spacer(),
                ToggleButton(
                  value: mode == .dark,
                  onChanged: ref.watch(tp.themeProvider.notifier).toggle,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AppInfo extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        const SizedBox(height: 7.5),
        Row(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.trending_up, color: colors.primary, size: 11),
            const SizedBox(width: 5.6),
            Text(
              'Trade Assit v1.0.0',
              style: TextStyle(height: 1.5, fontSize: 10, letterSpacing: 0.5),
            ),
          ],
        ),
        const SizedBox(height: 3.75),
        Text(
          'Risk management · Position sizing',
          style: TextStyle(
            height: 1.5,
            fontSize: 9,
            color: colors.onSurfaceVariant.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}

class _Broker extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        Padding(
          padding: .symmetric(horizontal: 3.75),
          child: Row(
            children: [
              Text('BROKER API', style: TextStyle(fontSize: 10, height: 1.5)),
              const SizedBox(width: 7.5),
              Expanded(
                child: Container(height: 1, color: colors.outlineVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 7.5),
        Container(
          decoration: BoxDecoration(
            borderRadius: .circular(9.63),
            color: colors.surfaceContainerLowest,
            border: .all(color: colors.outlineVariant),
          ),
          child: Column(
            children: [
              Padding(
                padding: .symmetric(horizontal: 15, vertical: 11.25),
                child: Row(
                  children: [
                    // TODO: Update with state
                    Stack(
                      alignment: .center,
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 13,
                          color: colors.onSurfaceVariant,
                        ),
                        Transform.rotate(
                          angle: math.pi / 4,
                          child: Icon(
                            Icons.horizontal_rule,
                            size: 13,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 7.5),
                    Text(
                      'INTERACTIVE BROKER',
                      style: TextStyle(height: 1.5, fontSize: 10),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: .circular(10),
                        color: colors.surfaceContainer,
                        border: .all(color: colors.outlineVariant),
                      ),
                      padding: .symmetric(horizontal: 7.5, vertical: 1.88),
                      child: Text(
                        'NOT SET', // TODO: Update with state
                        style: TextStyle(
                          height: 1.5,
                          fontSize: 10,
                          fontWeight: .bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 1, color: colors.outlineVariant),
              Padding(
                padding: .symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  children: [
                    InputField(
                      title: 'API KEY',
                      value: '', // TODO: Read from state
                      secret: true,
                      keyboardType: .text,
                      textInputAction: .next,
                      leadingSymbol: Icons.vpn_key_outlined,
                      hintText: 'Enter your API key',
                      onChanged: (val) {}, // TODO: Update notifier
                    ),
                    const SizedBox(height: 11.25),
                    InputField(
                      title: 'API SECRET',
                      value: '', // TODO: Read from state
                      secret: true,
                      keyboardType: .text,
                      textInputAction: .done,
                      leadingSymbol: Icons.lock_outlined,
                      hintText: 'Enter your API secret',
                      onChanged: (val) {}, // TODO: Update notifier
                    ),
                    const SizedBox(height: 11.25),
                    InkWell(
                      onTap: () {}, // TODO: Update notifier
                      borderRadius: .circular(5.63),
                      child: Container(
                        height: 37.5,
                        width: double.infinity,
                        padding: .symmetric(vertical: 11.25),
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius: .circular(5.63),
                        ),
                        child: Center(
                          child: Text(
                            'SAVE CREDENTIALS',
                            style: TextStyle(
                              height: 1.33,
                              fontSize: 11.25,
                              fontWeight: .bold,
                              letterSpacing: 1.13,
                              color: colors.surface,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 11.25),
                    Text(
                      'Credentials are stored locally and never',
                      style: TextStyle(fontSize: 10, height: 1.63),
                    ),
                    Text(
                      'transmitted to third parties.',
                      style: TextStyle(fontSize: 10, height: 1.63),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Paper extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = false; // TODO: Read from state
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        Padding(
          padding: .symmetric(horizontal: 3.75),
          child: Row(
            children: [
              Text('TRADING MODE', style: TextStyle(fontSize: 10, height: 1.5)),
              const SizedBox(width: 7.5),
              Expanded(
                child: Container(height: 1, color: colors.outlineVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 7.5),
        Container(
          decoration: BoxDecoration(
            borderRadius: .circular(9.63),
            color: colors.surfaceContainerLowest,
            border: .all(color: colors.outlineVariant),
          ),
          child: Padding(
            padding: .symmetric(horizontal: 15, vertical: 13.13),
            child: Row(
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    borderRadius: .circular(5.63),
                    color: colors.surfaceContainer,
                    border: .all(color: colors.outlineVariant),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.science_outlined,
                      size: 13,
                      color: enabled
                          ? colors.tertiary
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 11.25),
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Paper Trading',
                      style: TextStyle(
                        fontSize: 13.13,
                        fontWeight: .w500,
                        color: colors.onSurface,
                      ),
                    ),
                    // TODO: Update with state
                    Text(
                      enabled
                          ? 'Simulated · No real capital'
                          : 'Live · Real capital at risk',
                      style: TextStyle(
                        fontSize: 10,
                        color: enabled
                            ? colors.tertiary
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ToggleButton(
                  value: enabled,
                  onChanged: () {}, // TODO: Update notifier
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
