part of 'calculation_providers.dart';

@freezed
abstract class AccountMetric with _$AccountMetric {
  const factory AccountMetric({
    String? size,
    String? riskPct,
    String? profitPct,
    @Default(0.0) double riskVal,
    @Default(0.0) double profitVal,
  }) = _AccountMetric;
}

@freezed
abstract class TradeInput with _$TradeInput {
  const factory TradeInput({
    String? entry,
    TradeType? type,
    String? stopLoss,
    @Default(0.0) double stopGap,
    @Default(0.0) double stopPct,
  }) = _TradeInput;
}

@freezed
abstract class TradeCalc with _$TradeCalc {
  const factory TradeCalc({
    @Default(0) int qty,
    @Default(0.0) double rr,
    @Default(0.0) double target,
    @Default(0.0) double charges,
    @Default(0.0) double breakeven,
  }) = _TradeCalc;
}
