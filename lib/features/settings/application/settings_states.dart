part of 'settings_providers.dart';

@freezed
abstract class BrokerCred with _$BrokerCred {
  const factory BrokerCred({
    String? apiKey,
    String? apiSecret,
    @Default(false) bool isSet,
  }) = _BrokerCred;
}
