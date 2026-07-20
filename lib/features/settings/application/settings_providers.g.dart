// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_BrokerCreds)
final brokerCredsProvider = _BrokerCredsProvider._();

final class _BrokerCredsProvider
    extends $NotifierProvider<_BrokerCreds, BrokerCred> {
  _BrokerCredsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brokerCredsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_brokerCredsHash();

  @$internal
  @override
  _BrokerCreds create() => _BrokerCreds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BrokerCred value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BrokerCred>(value),
    );
  }
}

String _$_brokerCredsHash() => r'ac8792a28f46d884ca06d59919f1d321f7067add';

abstract class _$BrokerCreds extends $Notifier<BrokerCred> {
  BrokerCred build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BrokerCred, BrokerCred>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BrokerCred, BrokerCred>,
              BrokerCred,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(_TradeMode)
final tradeModeProvider = _TradeModeProvider._();

final class _TradeModeProvider
    extends $NotifierProvider<_TradeMode, TradeMode> {
  _TradeModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tradeModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_tradeModeHash();

  @$internal
  @override
  _TradeMode create() => _TradeMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TradeMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TradeMode>(value),
    );
  }
}

String _$_tradeModeHash() => r'df7ed72b75852d6a9a556575e0b114b0cab47522';

abstract class _$TradeMode extends $Notifier<TradeMode> {
  TradeMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TradeMode, TradeMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TradeMode, TradeMode>,
              TradeMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
