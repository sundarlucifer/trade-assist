import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/calculation_service.dart';

part 'calculation_providers.freezed.dart';
part 'calculation_providers.g.dart';
part 'calculation_states.dart';

@riverpod
class AccountMetrics extends _$AccountMetrics {
  @override
  AccountMetric build() => AccountMetric();

  void updateAccountSize(String? value) {
    state = state.copyWith(size: value);
    _sync();
  }

  void updateRiskPct(String? value) {
    state = state.copyWith(riskPct: value);
    _sync();
  }

  void updateProfitPct(String? value) {
    state = state.copyWith(profitPct: value);
    _sync();
  }

  void _sync() {
    final size = double.tryParse(state.size ?? '0') ?? 0;
    final riskPct = double.tryParse(state.riskPct ?? '0') ?? 0;
    final profitPct = double.tryParse(state.profitPct ?? '0') ?? 0;

    final riskVal = size * riskPct / 100;
    final profitVal = size * profitPct / 100;
    state = state.copyWith(riskVal: riskVal, profitVal: profitVal);
  }
}

@riverpod
class TradeInputs extends _$TradeInputs {
  @override
  TradeInput build() => TradeInput();

  void updateEntry(String? value) {
    state = state.copyWith(entry: value);
    _sync();
  }

  void updateStopLoss(String? value) {
    state = state.copyWith(stopLoss: value);
    _sync();
  }

  void _sync() {
    final entry = double.tryParse(state.entry ?? '0') ?? 0;
    final stopLoss = double.tryParse(state.stopLoss ?? '0') ?? 0;

    TradeType? type;
    if (entry != 0 && stopLoss != 0 && entry != stopLoss) {
      type = entry > stopLoss ? .long : .short;
    }

    final gap = (entry - stopLoss).abs();
    final pct = gap / entry * 100;
    state = state.copyWith(stopGap: gap, stopPct: pct, type: type);
  }
}

// Trade Calculations
final _tradeCalcService = TradeCalcService();

@riverpod
TradeCalc tradeCalc(Ref ref) {
  final inputs = ref.watch(tradeInputsProvider);
  final metrics = ref.watch(accountMetricsProvider);

  final size = double.tryParse(metrics.size ?? '0') ?? 0;
  final riskPct = double.tryParse(metrics.riskPct ?? '0') ?? 0;
  final profitPct = double.tryParse(metrics.profitPct ?? '0') ?? 0;
  final entry = double.tryParse(inputs.entry ?? '0') ?? 0;
  final stopLoss = double.tryParse(inputs.stopLoss ?? '0') ?? 0;

  if (entry <= 0 ||
      stopLoss <= 0 ||
      size <= 0 ||
      riskPct <= 0 ||
      profitPct <= 0) {
    return TradeCalc();
  }

  _tradeCalcService.accountSize = size;
  _tradeCalcService.riskPct = riskPct;
  _tradeCalcService.profitPct = profitPct;
  final result = _tradeCalcService.calculate(entry, stopLoss);

  return TradeCalc(
    qty: result.quantity,
    target: result.target,
    charges: result.charges,
    breakeven: result.breakeven,
    rr: (result.target - entry).abs() / inputs.stopGap,
  );
}
