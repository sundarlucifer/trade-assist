// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calculation_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AccountMetrics)
final accountMetricsProvider = AccountMetricsProvider._();

final class AccountMetricsProvider
    extends $NotifierProvider<AccountMetrics, AccountMetric> {
  AccountMetricsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountMetricsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountMetricsHash();

  @$internal
  @override
  AccountMetrics create() => AccountMetrics();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountMetric value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountMetric>(value),
    );
  }
}

String _$accountMetricsHash() => r'1fc2be3c674a2e6d2b10b442fbc2b7d33a6a047b';

abstract class _$AccountMetrics extends $Notifier<AccountMetric> {
  AccountMetric build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AccountMetric, AccountMetric>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AccountMetric, AccountMetric>,
              AccountMetric,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(TradeInputs)
final tradeInputsProvider = TradeInputsProvider._();

final class TradeInputsProvider
    extends $NotifierProvider<TradeInputs, TradeInput> {
  TradeInputsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tradeInputsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tradeInputsHash();

  @$internal
  @override
  TradeInputs create() => TradeInputs();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TradeInput value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TradeInput>(value),
    );
  }
}

String _$tradeInputsHash() => r'6ebfac0931274b27e864a39097449bae9f0b0c84';

abstract class _$TradeInputs extends $Notifier<TradeInput> {
  TradeInput build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TradeInput, TradeInput>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TradeInput, TradeInput>,
              TradeInput,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(tradeCalc)
final tradeCalcProvider = TradeCalcProvider._();

final class TradeCalcProvider
    extends $FunctionalProvider<TradeCalc, TradeCalc, TradeCalc>
    with $Provider<TradeCalc> {
  TradeCalcProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tradeCalcProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tradeCalcHash();

  @$internal
  @override
  $ProviderElement<TradeCalc> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TradeCalc create(Ref ref) {
    return tradeCalc(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TradeCalc value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TradeCalc>(value),
    );
  }
}

String _$tradeCalcHash() => r'4ccaf4f1fb931d9e62f478e7487e82e18d008f88';
