import 'package:flutter/foundation.dart';

typedef Calculation = ({int quantity, double breakeven, double target});

enum TradeType { long, short }

@immutable
class CalculationService {
  /// Total fund available in account for trading
  final double accountSize;

  final double riskPct;

  final double profitPct;

  const CalculationService({
    this.accountSize = 0,
    this.riskPct = 0,
    this.profitPct = 0,
  });

  // TODO: Add charges and brokerage into the algorithm
  Calculation calculate(double entryPrice, double stopLoss) {
    final riskPerShare = (entryPrice - stopLoss).abs();
    if (riskPerShare == 0) return (quantity: 0, breakeven: 0, target: 0);

    final TradeType type = entryPrice > stopLoss ? .long : .short;

    debugPrint(toString());
    final quantity = (accountSize / entryPrice).floor();
    final breakeven = entryPrice;

    final profitPerShare = accountSize * profitPct / quantity;
    final target = type == .long
        ? entryPrice + profitPerShare
        : entryPrice - profitPerShare;

    return (quantity: quantity, breakeven: breakeven, target: target);
  }

  CalculationService copyWith({
    double? accountSize,
    double? riskPct,
    double? profitPct,
  }) => CalculationService(
    accountSize: accountSize ?? this.accountSize,
    riskPct: riskPct ?? this.riskPct,
    profitPct: profitPct ?? this.profitPct,
  );

  @override
  String toString() =>
      'accountSize=$accountSize,riskPct=$riskPct,profitPct=$profitPct';
}
