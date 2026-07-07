// Constant fee and rates
const BROKERAGE_CAP = 20.0;
const GST_PCT = 0.18; // 18%
const STT_PCT = 0.00025; // Rs.2,500 per crore
const BROKERAGE_PCT = 0.0003;
const SEBI_FEE_PCT = 0.000001; // Rs.10 per crore
const STAMP_DUTY_PCT = 0.00003; // Rs.300 per crore
const EXCH_FEE_PCT_NSE = 0.0000307; // Rs.307 per crore

// Derived constants
const GST_ADDER = 1 + GST_PCT; // 118%
const BUY_FEE_PCT =
    (EXCH_FEE_PCT_NSE + SEBI_FEE_PCT) * GST_ADDER + STAMP_DUTY_PCT;
const SELL_FEE_PCT = (EXCH_FEE_PCT_NSE + SEBI_FEE_PCT) * GST_ADDER + STT_PCT;

// Helper functions
double buyFee(double val) => val * BUY_FEE_PCT;

double sellFee(double val) => val * SELL_FEE_PCT;

double turnaroundFee(double buyPrice, double sellPrice) =>
    buyFee(buyPrice) + sellFee(sellPrice);

double brokerage(double val) {
  final brokerage = val * BROKERAGE_PCT;
  return brokerage < BROKERAGE_CAP ? brokerage * GST_ADDER : brokerageCap();
}

double brokerageUncapped(double val) => val * BROKERAGE_PCT * GST_ADDER;

double brokerageCap() => BROKERAGE_CAP * GST_ADDER;

int qtyThreshold(double brokerage) => (brokerageCap() / brokerage).floor();

double priceThreshold(int qty) => _round(BROKERAGE_CAP / BROKERAGE_PCT / qty);

double _round(double value) => double.parse(value.toStringAsFixed(2));
