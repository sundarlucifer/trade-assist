import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/calculation_providers.dart';
import '../domain/calculation_service.dart';
import 'widgets/input_field.dart';
import 'widgets/stock_selector.dart';
import 'widgets/swipe_to_execute.dart';

String _toString(double val, [int precision = 2]) =>
    val != 0 ? val.toStringAsFixed(precision) : '-';

class CalculationScreen extends ConsumerWidget {
  const CalculationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      behavior: .opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    leadingWidth: .infinity,
                    actions: [_SettingsButton()],
                    actionsPadding: .only(right: 18),
                    leading: Padding(
                      padding: .only(left: 18),
                      child: StockSelector(),
                    ),
                    shape: Border(
                      bottom: BorderSide(
                        width: 1,
                        color: colors.outlineVariant,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const .fromLTRB(15, 18.75, 15, 11.25),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _AccountMetrics(),
                        const SizedBox(height: 15),
                        _TradeSetup(),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
            _BottomBar(),
          ],
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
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

class _AccountMetrics extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final metrics = ref.watch(accountMetricsProvider);
    final notifier = ref.watch(accountMetricsProvider.notifier);
    return Column(
      children: [
        Row(
          children: [
            Text('ACCOUNT', style: TextStyle(fontSize: 10, height: 1.5)),
            const SizedBox(width: 7.5),
            Expanded(child: Container(height: 1, color: colors.outlineVariant)),
          ],
        ),
        const SizedBox(height: 11.25),
        InputField(
          title: 'ACCOUNT SIZE',
          leadingSymbol: '\$',
          hintText: '50000.00',
          textInputAction: .next,
          value: metrics.size ?? '',
          onChanged: notifier.updateAccountSize,
        ),
        const SizedBox(height: 11.25),
        Row(
          children: [
            Expanded(
              child: InputField(
                title: 'RISK',
                hintText: '2.5',
                trailingSymbol: '%',
                textInputAction: .next,
                value: metrics.riskPct ?? '',
                onChanged: notifier.updateRiskPct,
              ),
            ),
            const SizedBox(width: 11.25),
            Expanded(
              child: InputField(
                title: 'PROFIT',
                hintText: '5.25',
                trailingSymbol: '%',
                textInputAction: .next,
                value: metrics.profitPct ?? '',
                onChanged: notifier.updateProfitPct,
              ),
            ),
            const SizedBox(width: 11.25),
            Expanded(
              child: Padding(
                padding: const .symmetric(horizontal: 3.75),
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'RISK',
                          style: TextStyle(fontSize: 9, height: 1.5),
                        ),
                        Text(
                          _toString(metrics.riskVal),
                          style: TextStyle(
                            height: 1.33,
                            fontSize: 11.25,
                            fontWeight: .w600,
                            color: colors.error,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5.63,
                      child: Center(
                        child: Container(
                          height: 1,
                          color: colors.outlineVariant,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'PROFIT',
                          style: TextStyle(fontSize: 9, height: 1.5),
                        ),
                        Text(
                          _toString(metrics.profitVal),
                          style: TextStyle(
                            height: 1.33,
                            fontSize: 11.25,
                            fontWeight: .w600,
                            color: colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TradeSetup extends ConsumerStatefulWidget {
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TradeSetupState();
}

class _TradeSetupState extends ConsumerState<_TradeSetup> {
  final _groupKey = GlobalKey();
  final _stopFocus = FocusNode();
  final _entryFocus = FocusNode();

  @override
  void initState() {
    _stopFocus.addListener(_onFocusChange);
    _entryFocus.addListener(_onFocusChange);
    super.initState();
  }

  void _onFocusChange() async {
    if (!_entryFocus.hasFocus && !_stopFocus.hasFocus) return;
    await Future.delayed(const Duration(milliseconds: 300)); // Keyboard
    if (!mounted || _groupKey.currentContext == null) return;
    Scrollable.ensureVisible(
      _groupKey.currentContext!,
      curve: Curves.easeInOut,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void dispose() {
    _stopFocus.removeListener(_onFocusChange);
    _entryFocus.removeListener(_onFocusChange);
    _stopFocus.dispose();
    _entryFocus.dispose();
    super.dispose();
  }

  Color _colorForType(TradeType type, double alpha) {
    final colors = Theme.of(context).colorScheme;
    return type == .long
        ? colors.primary.withValues(alpha: alpha)
        : colors.error.withValues(alpha: alpha);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final inputs = ref.watch(tradeInputsProvider);
    final notifier = ref.watch(tradeInputsProvider.notifier);
    return Column(
      key: _groupKey,
      children: [
        SizedBox(
          height: 20.77,
          child: Row(
            children: [
              Text('TRADE SETUP', style: TextStyle(fontSize: 10, height: 1.5)),
              const SizedBox(width: 7.5),
              Expanded(
                child: Container(height: 1, color: colors.outlineVariant),
              ),
              if (inputs.type != null) ...[
                const SizedBox(width: 7.5),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(10),
                    color: _colorForType(inputs.type!, 0.1),
                    border: Border.all(color: _colorForType(inputs.type!, 0.3)),
                  ),
                  padding: .symmetric(horizontal: 9.38, vertical: 1.88),
                  child: Text(
                    inputs.type!.name.toUpperCase(),
                    style: TextStyle(
                      height: 1.5,
                      fontSize: 10,
                      fontWeight: .bold,
                      letterSpacing: 0.5,
                      color: _colorForType(inputs.type!, 1),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 11.25),
        Row(
          children: [
            Expanded(
              child: InputField(
                title: 'ENTRY PRICE',
                hintText: '100',
                leadingSymbol: '\$',
                focusNode: _entryFocus,
                textInputAction: .next,
                value: inputs.entry ?? '',
                onChanged: notifier.updateEntry,
              ),
            ),
            const SizedBox(width: 11.25),
            Expanded(
              child: InputField(
                title: 'STOP LOSS',
                error: true,
                hintText: '95',
                leadingSymbol: '\$',
                focusNode: _stopFocus,
                textInputAction: .previous,
                value: inputs.stopLoss ?? '',
                onChanged: notifier.updateStopLoss,
              ),
            ),
          ],
        ),
        const SizedBox(height: 11.25),
        Container(
          height: 32,
          padding: .symmetric(vertical: 7.5, horizontal: 11.25),
          decoration: BoxDecoration(
            borderRadius: .circular(5.63),
            color: colors.surfaceContainerLow,
            border: Border.all(color: colors.outlineVariant, width: 1),
          ),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'STOP DISTANCE',
                style: TextStyle(fontSize: 10, height: 1.5),
              ),
              Text(
                '${_toString(inputs.stopGap)} · ${_toString(inputs.stopPct)}%',
                style: TextStyle(
                  height: 1.33,
                  fontSize: 11.25,
                  fontWeight: .w600,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final divider = Container(width: 1, color: colors.outlineVariant);
    final calc = ref.watch(tradeCalcProvider);
    return Container(
      height: 141.25,
      padding: const .symmetric(horizontal: 15, vertical: 11.25),
      child: Column(
        children: [
          Container(
            height: 55,
            decoration: BoxDecoration(
              borderRadius: .circular(9.63),
              color: colors.surfaceContainerLowest,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Row(
              children: [
                _buildItem(
                  'QTY',
                  calc.qty != 0 ? '${calc.qty}' : '-',
                  colors.onSurface,
                ),
                divider,
                _buildItem(
                  'CHARGES',
                  _toString(calc.charges),
                  colors.onSurface,
                ),
                divider,
                _buildItem(
                  'BREAKEVEN',
                  _toString(calc.breakeven),
                  colors.onSurface,
                ),
                divider,
                _buildItem('TARGET', _toString(calc.target), colors.primary),
                divider,
                _buildItem('RR', _toString(calc.rr, 1), colors.primary),
              ],
            ),
          ),
          const SizedBox(height: 11.25),
          SwipeToExecute(),
        ],
      ),
    );
  }

  Expanded _buildItem(String title, String content, Color color) {
    return Expanded(
      child: Padding(
        padding: const .symmetric(vertical: 11),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: 9, height: 1.5)),
            const SizedBox(height: 1.88),
            Text(
              content,
              style: TextStyle(
                fontSize: 11.25,
                height: 1.33,
                fontWeight: .bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
