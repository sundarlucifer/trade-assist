// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calculation_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TradeCalcService)
final tradeCalcServiceProvider = TradeCalcServiceProvider._();

final class TradeCalcServiceProvider
    extends $NotifierProvider<TradeCalcService, CalculationService> {
  TradeCalcServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tradeCalcServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tradeCalcServiceHash();

  @$internal
  @override
  TradeCalcService create() => TradeCalcService();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalculationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalculationService>(value),
    );
  }
}

String _$tradeCalcServiceHash() => r'2c8fa2a593ab414489b757c41233634d9e426eb5';

abstract class _$TradeCalcService extends $Notifier<CalculationService> {
  CalculationService build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalculationService, CalculationService>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalculationService, CalculationService>,
              CalculationService,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(_calculationService)
final _calculationServiceProvider = _CalculationServiceProvider._();

final class _CalculationServiceProvider
    extends
        $FunctionalProvider<
          CalculationService,
          CalculationService,
          CalculationService
        >
    with $Provider<CalculationService> {
  _CalculationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_calculationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_calculationServiceHash();

  @$internal
  @override
  $ProviderElement<CalculationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalculationService create(Ref ref) {
    return _calculationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalculationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalculationService>(value),
    );
  }
}

String _$_calculationServiceHash() =>
    r'36280d1d8d8d4e24fa95396b7a851e41e9d0d393';

@ProviderFor(TradeInput)
final tradeInputProvider = TradeInputProvider._();

final class TradeInputProvider
    extends $NotifierProvider<TradeInput, TradeInputs> {
  TradeInputProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tradeInputProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tradeInputHash();

  @$internal
  @override
  TradeInput create() => TradeInput();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TradeInputs value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TradeInputs>(value),
    );
  }
}

String _$tradeInputHash() => r'c01c0ce021dbacdd312b5cd3c675ab46b1e6843e';

abstract class _$TradeInput extends $Notifier<TradeInputs> {
  TradeInputs build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TradeInputs, TradeInputs>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TradeInputs, TradeInputs>,
              TradeInputs,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(calculation)
final calculationProvider = CalculationProvider._();

final class CalculationProvider
    extends $FunctionalProvider<Calculation, Calculation, Calculation>
    with $Provider<Calculation> {
  CalculationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calculationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calculationHash();

  @$internal
  @override
  $ProviderElement<Calculation> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Calculation create(Ref ref) {
    return calculation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Calculation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Calculation>(value),
    );
  }
}

String _$calculationHash() => r'5b4fe85a5ff8c675111bad13cb5683896558c932';
