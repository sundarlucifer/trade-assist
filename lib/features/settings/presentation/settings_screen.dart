import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/src/core.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_providers.dart';
import '../../calculation/presentation/widgets/input_field.dart';
import '../application/settings_providers.dart';
import 'widgets/shield_shlash_icon.dart';
import 'widgets/toggle_button.dart';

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
    var mode = ref.watch(themeProvider);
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
                    Text(
                      '${mode == .dark ? 'Dark' : 'Light'} theme active',
                      style: TextStyle(fontSize: 10),
                    ),
                  ],
                ),
                const Spacer(),
                ToggleButton(
                  value: mode == .dark,
                  onChanged: ref.watch(themeProvider.notifier).toggle,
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
              'Trade Assit v1.0.0', // TODO: Read from pubspec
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

class _Broker extends ConsumerStatefulWidget {
  @override
  ConsumerState<_Broker> createState() => _BrokerState();
}

class _BrokerState extends ConsumerState<_Broker> {
  late final TextEditingController _keyCtrl, _secretCtrl;

  @override
  void initState() {
    super.initState();
    final creds = ref.read(brokerCredsProvider);
    _keyCtrl = TextEditingController(text: creds.apiKey ?? '');
    _secretCtrl = TextEditingController(text: creds.apiSecret ?? '');
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    _secretCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final creds = ref.watch(brokerCredsProvider);
    final notifier = ref.watch(brokerCredsProvider.notifier);
    // TODO: Listen for provider async initialisation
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
                    creds.isSet
                        ? Icon(
                            Icons.shield_outlined,
                            size: 13,
                            color: colors.primary,
                          )
                        : ShieldShlashIcon(
                            size: 13,
                            color: colors.onSurfaceVariant,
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
                        color: creds.isSet
                            ? colors.primaryContainer
                            : colors.surfaceContainer,
                        border: .all(
                          color: creds.isSet
                              ? colors.primary.withValues(alpha: 0.25)
                              : colors.outlineVariant,
                        ),
                      ),
                      padding: .symmetric(horizontal: 7.5, vertical: 1.88),
                      child: Text(
                        creds.isSet ? 'CONNECTED' : 'NOT SET',
                        style: TextStyle(
                          height: 1.5,
                          fontSize: 10,
                          fontWeight: .bold,
                          letterSpacing: 0.5,
                          color: creds.isSet ? colors.primary : null,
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
                      secret: true,
                      keyboardType: .text,
                      controller: _keyCtrl,
                      textInputAction: .next,
                      leadingSymbol: Icons.vpn_key_outlined,
                      hintText: 'Enter your API key',
                    ),
                    const SizedBox(height: 11.25),
                    InputField(
                      title: 'API SECRET',
                      secret: true,
                      keyboardType: .text,
                      textInputAction: .done,
                      controller: _secretCtrl,
                      leadingSymbol: Icons.lock_outlined,
                      hintText: 'Enter your API secret',
                    ),
                    const SizedBox(height: 11.25),
                    InkWell(
                      onTap: () =>
                          notifier.saveCreds(_keyCtrl.text, _secretCtrl.text),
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
    final isPaper = ref.watch(tradeModeProvider) == .paper;
    final isBrokerSet = ref.watch(brokerCredsProvider).isSet;
    final notifier = ref.watch(tradeModeProvider.notifier);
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
                      color: isPaper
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
                    Text(
                      isPaper
                          ? 'Simulated · No real capital'
                          : 'Live · Real capital at risk',
                      style: TextStyle(
                        fontSize: 10,
                        color: isPaper
                            ? colors.tertiary
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ToggleButton(value: isPaper, onChanged: notifier.toggle),
              ],
            ),
          ),
        ),
        const SizedBox(height: 7.5),
        if (isPaper || isBrokerSet) _infoBox(isPaper, colors),
      ],
    );
  }

  Container _infoBox(bool isPaper, ColorScheme colors) {
    final fgColor = isPaper ? colors.tertiary : colors.error;
    final bgColor = isPaper ? colors.tertiaryContainer : colors.errorContainer;
    return Container(
      decoration: BoxDecoration(
        borderRadius: .circular(5.63),
        color: bgColor,
        border: Border.all(color: fgColor.withValues(alpha: 0.2)),
      ),
      padding: .symmetric(horizontal: 11.25, vertical: 9.38),
      child: Row(
        children: [
          isPaper
              ? Icon(Icons.science_outlined, size: 12, color: fgColor)
              : ShieldShlashIcon(size: 12, color: fgColor),
          const SizedBox(width: 7.5),
          Text(
            isPaper
                ? 'Paper mode — all orders will be simulated.'
                : 'Live mode — real orders will be placed.',
            style: TextStyle(height: 1.63, fontSize: 10, color: fgColor),
          ),
        ],
      ),
    );
  }
}
