# Trade Assist

A Flutter app that helps traders manage risk through disciplined position sizing.

Instead of guessing how much to buy, you set your entry, your stop loss and how much of your account you're willing to risk. Trade Assist then calculates the right position size, so a stopped-out trade never costs more than you planned.

## Features

### ✅ Position Size Calculator
Calculates the entry lot size for a trade from:
- **Trade levels**: your planned entry price and stop loss
- **Account metrics**: account size and risk factor (the share of capital you'll risk per trade)

### 🚧 In Development
- **Order placement**: place orders directly from the app through broker APIs
- **Order management**: track and manage open orders
- **Paper trading**: practise strategies without risking real capital

## Tech Stack

- [Flutter](https://flutter.dev) / Dart
- [Riverpod](https://riverpod.dev) for state management, with code generation
- [Freezed](https://pub.dev/packages/freezed) for immutable state models
- [go_router](https://pub.dev/packages/go_router) for navigation

## License

The source is public for portfolio purposes only and is **not** open source.
All rights reserved. See [LICENSE](LICENSE).
