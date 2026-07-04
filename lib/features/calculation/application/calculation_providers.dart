import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/calculation_service.dart';

part 'calculation_providers.g.dart';

@riverpod
class TradeCalcService extends _$TradeCalcService {
  @override
  CalculationService build() => CalculationService();

  void updateAccountSize(String value) {
    final accountSize = double.tryParse(value) ?? 0.0;
    state = state.copyWith(accountSize: accountSize);
  }

  void updateRiskPct(String value) {
    final riskPct = double.tryParse(value) ?? 0.0;
    state = state.copyWith(riskPct: riskPct);
  }

  void updateProfitPct(String value) {
    final profitPct = double.tryParse(value) ?? 0.0;
    state = state.copyWith(profitPct: profitPct);
  }
}

@riverpod
CalculationService _calculationService(Ref ref) => CalculationService();

typedef TradeInputs = ({double entry, double stopLoss});

@riverpod
class TradeInput extends _$TradeInput {
  @override
  TradeInputs build() => (entry: 0, stopLoss: 0);

  void updateEntry(String value) {
    final entry = double.tryParse(value) ?? 0.0;
    state = (entry: entry, stopLoss: state.stopLoss);
  }

  void updateStopLoss(String value) {
    final sl = double.tryParse(value) ?? 0.0;
    state = (entry: state.entry, stopLoss: sl);
  }
}

@riverpod
Calculation calculation(Ref ref) {
  final inputs = ref.watch(tradeInputProvider);
  final service = ref.watch(tradeCalcServiceProvider);

  if (inputs.entry <= 0 || inputs.stopLoss <= 0) {
    return (quantity: 0, breakeven: 0, target: 0);
  }

  return service.calculate(inputs.entry, inputs.stopLoss);
}
