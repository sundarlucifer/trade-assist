import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'fee_handler.dart' as fh;

typedef TradeCalcResult = ({
  int quantity,
  double breakeven,
  double target,
  double charges,
});

enum TradeType { long, short }

class TradeCalcService {
  /// Total fund available in account for trading
  double accountSize = 0;

  double riskPct = 0;

  double profitPct = 0;

  TradeCalcResult calculate(double entry, double stopLoss) {
    debugPrint('${toString()}.calculate(entry=$entry,stopLoss=$stopLoss)');
    final riskPerShare = (entry - stopLoss).abs();
    if (riskPerShare == 0) {
      return (quantity: 0, breakeven: 0, target: 0, charges: 0);
    }

    final risk = accountSize * riskPct / 100;
    final (qty, charges) = findQty(accountSize, risk, entry, stopLoss);

    final TradeType type = entry > stopLoss ? .long : .short;
    final breakeven = findTarget(qty, type, entry, 0);
    final target = findTarget(qty, type, entry, accountSize * profitPct / 100);

    return (
      quantity: qty,
      breakeven: breakeven,
      target: target,
      charges: charges,
    );
  }

  (int qty, double charges) findQty(
    double buyPower,
    double riskAmount,
    double entryPrice,
    double slPrice,
  ) {
    final qtyByCapital = (buyPower / entryPrice).floor();
    if (qtyByCapital < 1) return (0, 0);

    final priceDrop = (entryPrice - slPrice).abs();

    final TradeType type = entryPrice > slPrice ? .long : .short;
    final buyPrice = type == .long ? entryPrice : slPrice;
    final sellPrice = type == .long ? slPrice : entryPrice;

    final buyBrokerage = fh.brokerageUncapped(buyPrice);
    final sellBrokerage = fh.brokerageUncapped(sellPrice);

    final buyQty = fh.qtyThreshold(buyBrokerage);
    final sellQty = fh.qtyThreshold(sellBrokerage);

    final feePerShare = fh.turnaroundFee(buyPrice, sellPrice);

    int qty =
        (riskAmount / (priceDrop + feePerShare + buyBrokerage + sellBrokerage))
            .floor();
    if (qty > qtyByCapital) qty = qtyByCapital;

    if (qty <= buyQty && qty <= sellQty) {
      // Uncapped brokerage
      final charges = qty * (feePerShare + buyBrokerage + sellBrokerage);
      return (qty, _round(charges));
    }

    if (qty > buyQty && qty > sellQty) {
      // Capped brokerage
      qty = ((riskAmount - 2 * fh.brokerageCap()) / (priceDrop + feePerShare))
          .floor();
      if (qty > qtyByCapital) qty = qtyByCapital;
      final charges = qty * feePerShare + 2 * fh.brokerageCap();
      return (qty, _round(charges));
    }

    if (qty > buyQty) {
      // Buy brokerage capped
      qty =
          ((riskAmount - fh.brokerageCap()) /
                  (priceDrop + feePerShare + sellBrokerage))
              .floor();
      if (qty > qtyByCapital) qty = qtyByCapital;
      final charges = qty * (feePerShare + sellBrokerage) + fh.brokerageCap();
      return (qty, _round(charges));
    }

    // Sell brokerage capped
    qty =
        ((riskAmount - fh.brokerageCap()) / priceDrop +
                feePerShare +
                buyBrokerage)
            .floor();
    if (qty > qtyByCapital) qty = qtyByCapital;
    final charges = qty * (feePerShare + buyBrokerage) + fh.brokerageCap();
    return (qty, _round(charges));
  }

  double findTarget(
    int qty,
    TradeType type,
    double entryPrice,
    double expectedProfit,
  ) {
    final entryCost = qty * entryPrice;

    double exitPrice = 0, totalEntry = 0;
    switch (type) {
      case .long:
        totalEntry = entryCost + fh.brokerage(entryCost) + fh.buyFee(entryCost);
        exitPrice =
            (totalEntry + expectedProfit) /
            (qty * (1 - fh.SELL_FEE_PCT - fh.BROKERAGE_PCT * fh.GST_ADDER));
      case .short:
        totalEntry =
            entryCost - fh.brokerage(entryCost) - fh.sellFee(entryCost);
        exitPrice =
            (totalEntry - expectedProfit) /
            (qty * (1 + fh.BUY_FEE_PCT + fh.BROKERAGE_PCT * fh.GST_ADDER));
    }
    exitPrice = _round(exitPrice);

    // Uncapped brokerage
    final exitPriceThreshold = fh.priceThreshold(qty);
    if (exitPrice <= exitPriceThreshold) return exitPrice;

    // Capped brokerage
    switch (type) {
      case .long:
        exitPrice =
            (totalEntry + expectedProfit + fh.brokerageCap()) /
            (qty * (1 - fh.SELL_FEE_PCT));
      case .short:
        exitPrice =
            (totalEntry - expectedProfit - fh.brokerageCap()) /
            (qty * (1 + fh.BUY_FEE_PCT));
    }
    return _round(exitPrice);
  }

  double _round(double value) => double.parse(value.toStringAsFixed(2));

  @override
  String toString() =>
      '$runtimeType(accountSize=$accountSize,riskPct=$riskPct,profitPct=$profitPct)';
}
