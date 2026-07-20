import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_providers.freezed.dart';
part 'settings_providers.g.dart';
part 'settings_states.dart';

@Riverpod(name: 'brokerCredsProvider', keepAlive: true)
class _BrokerCreds extends _$BrokerCreds {
  @override
  BrokerCred build() => BrokerCred();

  void saveCreds(String apiKey, String apiSecret) {
    // TODO: Update logic
    final isSet = apiKey.isNotEmpty && apiSecret.isNotEmpty;

    state = BrokerCred(apiKey: apiKey, apiSecret: apiSecret, isSet: isSet);
  }

  // TODO: Save to secure storage
}

enum TradeMode { paper, live }

@Riverpod(name: 'tradeModeProvider')
class _TradeMode extends _$TradeMode {
  @override
  TradeMode build() => .paper;

  void toggle() {
    state = state == .paper ? .live : .paper;
  }

  // TODO: save to prefs
}
