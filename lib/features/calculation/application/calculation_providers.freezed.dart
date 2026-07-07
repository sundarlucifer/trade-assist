// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calculation_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountMetric {

 String? get size; String? get riskPct; String? get profitPct; double get riskVal; double get profitVal;
/// Create a copy of AccountMetric
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountMetricCopyWith<AccountMetric> get copyWith => _$AccountMetricCopyWithImpl<AccountMetric>(this as AccountMetric, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountMetric&&(identical(other.size, size) || other.size == size)&&(identical(other.riskPct, riskPct) || other.riskPct == riskPct)&&(identical(other.profitPct, profitPct) || other.profitPct == profitPct)&&(identical(other.riskVal, riskVal) || other.riskVal == riskVal)&&(identical(other.profitVal, profitVal) || other.profitVal == profitVal));
}


@override
int get hashCode => Object.hash(runtimeType,size,riskPct,profitPct,riskVal,profitVal);

@override
String toString() {
  return 'AccountMetric(size: $size, riskPct: $riskPct, profitPct: $profitPct, riskVal: $riskVal, profitVal: $profitVal)';
}


}

/// @nodoc
abstract mixin class $AccountMetricCopyWith<$Res>  {
  factory $AccountMetricCopyWith(AccountMetric value, $Res Function(AccountMetric) _then) = _$AccountMetricCopyWithImpl;
@useResult
$Res call({
 String? size, String? riskPct, String? profitPct, double riskVal, double profitVal
});




}
/// @nodoc
class _$AccountMetricCopyWithImpl<$Res>
    implements $AccountMetricCopyWith<$Res> {
  _$AccountMetricCopyWithImpl(this._self, this._then);

  final AccountMetric _self;
  final $Res Function(AccountMetric) _then;

/// Create a copy of AccountMetric
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? size = freezed,Object? riskPct = freezed,Object? profitPct = freezed,Object? riskVal = null,Object? profitVal = null,}) {
  return _then(_self.copyWith(
size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,riskPct: freezed == riskPct ? _self.riskPct : riskPct // ignore: cast_nullable_to_non_nullable
as String?,profitPct: freezed == profitPct ? _self.profitPct : profitPct // ignore: cast_nullable_to_non_nullable
as String?,riskVal: null == riskVal ? _self.riskVal : riskVal // ignore: cast_nullable_to_non_nullable
as double,profitVal: null == profitVal ? _self.profitVal : profitVal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountMetric].
extension AccountMetricPatterns on AccountMetric {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountMetric value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountMetric() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountMetric value)  $default,){
final _that = this;
switch (_that) {
case _AccountMetric():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountMetric value)?  $default,){
final _that = this;
switch (_that) {
case _AccountMetric() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? size,  String? riskPct,  String? profitPct,  double riskVal,  double profitVal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountMetric() when $default != null:
return $default(_that.size,_that.riskPct,_that.profitPct,_that.riskVal,_that.profitVal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? size,  String? riskPct,  String? profitPct,  double riskVal,  double profitVal)  $default,) {final _that = this;
switch (_that) {
case _AccountMetric():
return $default(_that.size,_that.riskPct,_that.profitPct,_that.riskVal,_that.profitVal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? size,  String? riskPct,  String? profitPct,  double riskVal,  double profitVal)?  $default,) {final _that = this;
switch (_that) {
case _AccountMetric() when $default != null:
return $default(_that.size,_that.riskPct,_that.profitPct,_that.riskVal,_that.profitVal);case _:
  return null;

}
}

}

/// @nodoc


class _AccountMetric implements AccountMetric {
  const _AccountMetric({this.size, this.riskPct, this.profitPct, this.riskVal = 0.0, this.profitVal = 0.0});
  

@override final  String? size;
@override final  String? riskPct;
@override final  String? profitPct;
@override@JsonKey() final  double riskVal;
@override@JsonKey() final  double profitVal;

/// Create a copy of AccountMetric
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountMetricCopyWith<_AccountMetric> get copyWith => __$AccountMetricCopyWithImpl<_AccountMetric>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountMetric&&(identical(other.size, size) || other.size == size)&&(identical(other.riskPct, riskPct) || other.riskPct == riskPct)&&(identical(other.profitPct, profitPct) || other.profitPct == profitPct)&&(identical(other.riskVal, riskVal) || other.riskVal == riskVal)&&(identical(other.profitVal, profitVal) || other.profitVal == profitVal));
}


@override
int get hashCode => Object.hash(runtimeType,size,riskPct,profitPct,riskVal,profitVal);

@override
String toString() {
  return 'AccountMetric(size: $size, riskPct: $riskPct, profitPct: $profitPct, riskVal: $riskVal, profitVal: $profitVal)';
}


}

/// @nodoc
abstract mixin class _$AccountMetricCopyWith<$Res> implements $AccountMetricCopyWith<$Res> {
  factory _$AccountMetricCopyWith(_AccountMetric value, $Res Function(_AccountMetric) _then) = __$AccountMetricCopyWithImpl;
@override @useResult
$Res call({
 String? size, String? riskPct, String? profitPct, double riskVal, double profitVal
});




}
/// @nodoc
class __$AccountMetricCopyWithImpl<$Res>
    implements _$AccountMetricCopyWith<$Res> {
  __$AccountMetricCopyWithImpl(this._self, this._then);

  final _AccountMetric _self;
  final $Res Function(_AccountMetric) _then;

/// Create a copy of AccountMetric
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? size = freezed,Object? riskPct = freezed,Object? profitPct = freezed,Object? riskVal = null,Object? profitVal = null,}) {
  return _then(_AccountMetric(
size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,riskPct: freezed == riskPct ? _self.riskPct : riskPct // ignore: cast_nullable_to_non_nullable
as String?,profitPct: freezed == profitPct ? _self.profitPct : profitPct // ignore: cast_nullable_to_non_nullable
as String?,riskVal: null == riskVal ? _self.riskVal : riskVal // ignore: cast_nullable_to_non_nullable
as double,profitVal: null == profitVal ? _self.profitVal : profitVal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$TradeInput {

 String? get entry; TradeType? get type; String? get stopLoss; double get stopGap; double get stopPct;
/// Create a copy of TradeInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TradeInputCopyWith<TradeInput> get copyWith => _$TradeInputCopyWithImpl<TradeInput>(this as TradeInput, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TradeInput&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.type, type) || other.type == type)&&(identical(other.stopLoss, stopLoss) || other.stopLoss == stopLoss)&&(identical(other.stopGap, stopGap) || other.stopGap == stopGap)&&(identical(other.stopPct, stopPct) || other.stopPct == stopPct));
}


@override
int get hashCode => Object.hash(runtimeType,entry,type,stopLoss,stopGap,stopPct);

@override
String toString() {
  return 'TradeInput(entry: $entry, type: $type, stopLoss: $stopLoss, stopGap: $stopGap, stopPct: $stopPct)';
}


}

/// @nodoc
abstract mixin class $TradeInputCopyWith<$Res>  {
  factory $TradeInputCopyWith(TradeInput value, $Res Function(TradeInput) _then) = _$TradeInputCopyWithImpl;
@useResult
$Res call({
 String? entry, TradeType? type, String? stopLoss, double stopGap, double stopPct
});




}
/// @nodoc
class _$TradeInputCopyWithImpl<$Res>
    implements $TradeInputCopyWith<$Res> {
  _$TradeInputCopyWithImpl(this._self, this._then);

  final TradeInput _self;
  final $Res Function(TradeInput) _then;

/// Create a copy of TradeInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entry = freezed,Object? type = freezed,Object? stopLoss = freezed,Object? stopGap = null,Object? stopPct = null,}) {
  return _then(_self.copyWith(
entry: freezed == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TradeType?,stopLoss: freezed == stopLoss ? _self.stopLoss : stopLoss // ignore: cast_nullable_to_non_nullable
as String?,stopGap: null == stopGap ? _self.stopGap : stopGap // ignore: cast_nullable_to_non_nullable
as double,stopPct: null == stopPct ? _self.stopPct : stopPct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TradeInput].
extension TradeInputPatterns on TradeInput {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TradeInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TradeInput() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TradeInput value)  $default,){
final _that = this;
switch (_that) {
case _TradeInput():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TradeInput value)?  $default,){
final _that = this;
switch (_that) {
case _TradeInput() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? entry,  TradeType? type,  String? stopLoss,  double stopGap,  double stopPct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TradeInput() when $default != null:
return $default(_that.entry,_that.type,_that.stopLoss,_that.stopGap,_that.stopPct);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? entry,  TradeType? type,  String? stopLoss,  double stopGap,  double stopPct)  $default,) {final _that = this;
switch (_that) {
case _TradeInput():
return $default(_that.entry,_that.type,_that.stopLoss,_that.stopGap,_that.stopPct);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? entry,  TradeType? type,  String? stopLoss,  double stopGap,  double stopPct)?  $default,) {final _that = this;
switch (_that) {
case _TradeInput() when $default != null:
return $default(_that.entry,_that.type,_that.stopLoss,_that.stopGap,_that.stopPct);case _:
  return null;

}
}

}

/// @nodoc


class _TradeInput implements TradeInput {
  const _TradeInput({this.entry, this.type, this.stopLoss, this.stopGap = 0.0, this.stopPct = 0.0});
  

@override final  String? entry;
@override final  TradeType? type;
@override final  String? stopLoss;
@override@JsonKey() final  double stopGap;
@override@JsonKey() final  double stopPct;

/// Create a copy of TradeInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TradeInputCopyWith<_TradeInput> get copyWith => __$TradeInputCopyWithImpl<_TradeInput>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TradeInput&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.type, type) || other.type == type)&&(identical(other.stopLoss, stopLoss) || other.stopLoss == stopLoss)&&(identical(other.stopGap, stopGap) || other.stopGap == stopGap)&&(identical(other.stopPct, stopPct) || other.stopPct == stopPct));
}


@override
int get hashCode => Object.hash(runtimeType,entry,type,stopLoss,stopGap,stopPct);

@override
String toString() {
  return 'TradeInput(entry: $entry, type: $type, stopLoss: $stopLoss, stopGap: $stopGap, stopPct: $stopPct)';
}


}

/// @nodoc
abstract mixin class _$TradeInputCopyWith<$Res> implements $TradeInputCopyWith<$Res> {
  factory _$TradeInputCopyWith(_TradeInput value, $Res Function(_TradeInput) _then) = __$TradeInputCopyWithImpl;
@override @useResult
$Res call({
 String? entry, TradeType? type, String? stopLoss, double stopGap, double stopPct
});




}
/// @nodoc
class __$TradeInputCopyWithImpl<$Res>
    implements _$TradeInputCopyWith<$Res> {
  __$TradeInputCopyWithImpl(this._self, this._then);

  final _TradeInput _self;
  final $Res Function(_TradeInput) _then;

/// Create a copy of TradeInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entry = freezed,Object? type = freezed,Object? stopLoss = freezed,Object? stopGap = null,Object? stopPct = null,}) {
  return _then(_TradeInput(
entry: freezed == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TradeType?,stopLoss: freezed == stopLoss ? _self.stopLoss : stopLoss // ignore: cast_nullable_to_non_nullable
as String?,stopGap: null == stopGap ? _self.stopGap : stopGap // ignore: cast_nullable_to_non_nullable
as double,stopPct: null == stopPct ? _self.stopPct : stopPct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$TradeCalc {

 int get qty; double get rr; double get target; double get charges; double get breakeven;
/// Create a copy of TradeCalc
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TradeCalcCopyWith<TradeCalc> get copyWith => _$TradeCalcCopyWithImpl<TradeCalc>(this as TradeCalc, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TradeCalc&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.rr, rr) || other.rr == rr)&&(identical(other.target, target) || other.target == target)&&(identical(other.charges, charges) || other.charges == charges)&&(identical(other.breakeven, breakeven) || other.breakeven == breakeven));
}


@override
int get hashCode => Object.hash(runtimeType,qty,rr,target,charges,breakeven);

@override
String toString() {
  return 'TradeCalc(qty: $qty, rr: $rr, target: $target, charges: $charges, breakeven: $breakeven)';
}


}

/// @nodoc
abstract mixin class $TradeCalcCopyWith<$Res>  {
  factory $TradeCalcCopyWith(TradeCalc value, $Res Function(TradeCalc) _then) = _$TradeCalcCopyWithImpl;
@useResult
$Res call({
 int qty, double rr, double target, double charges, double breakeven
});




}
/// @nodoc
class _$TradeCalcCopyWithImpl<$Res>
    implements $TradeCalcCopyWith<$Res> {
  _$TradeCalcCopyWithImpl(this._self, this._then);

  final TradeCalc _self;
  final $Res Function(TradeCalc) _then;

/// Create a copy of TradeCalc
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = null,Object? rr = null,Object? target = null,Object? charges = null,Object? breakeven = null,}) {
  return _then(_self.copyWith(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rr: null == rr ? _self.rr : rr // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as double,breakeven: null == breakeven ? _self.breakeven : breakeven // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TradeCalc].
extension TradeCalcPatterns on TradeCalc {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TradeCalc value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TradeCalc() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TradeCalc value)  $default,){
final _that = this;
switch (_that) {
case _TradeCalc():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TradeCalc value)?  $default,){
final _that = this;
switch (_that) {
case _TradeCalc() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int qty,  double rr,  double target,  double charges,  double breakeven)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TradeCalc() when $default != null:
return $default(_that.qty,_that.rr,_that.target,_that.charges,_that.breakeven);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int qty,  double rr,  double target,  double charges,  double breakeven)  $default,) {final _that = this;
switch (_that) {
case _TradeCalc():
return $default(_that.qty,_that.rr,_that.target,_that.charges,_that.breakeven);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int qty,  double rr,  double target,  double charges,  double breakeven)?  $default,) {final _that = this;
switch (_that) {
case _TradeCalc() when $default != null:
return $default(_that.qty,_that.rr,_that.target,_that.charges,_that.breakeven);case _:
  return null;

}
}

}

/// @nodoc


class _TradeCalc implements TradeCalc {
  const _TradeCalc({this.qty = 0, this.rr = 0.0, this.target = 0.0, this.charges = 0.0, this.breakeven = 0.0});
  

@override@JsonKey() final  int qty;
@override@JsonKey() final  double rr;
@override@JsonKey() final  double target;
@override@JsonKey() final  double charges;
@override@JsonKey() final  double breakeven;

/// Create a copy of TradeCalc
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TradeCalcCopyWith<_TradeCalc> get copyWith => __$TradeCalcCopyWithImpl<_TradeCalc>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TradeCalc&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.rr, rr) || other.rr == rr)&&(identical(other.target, target) || other.target == target)&&(identical(other.charges, charges) || other.charges == charges)&&(identical(other.breakeven, breakeven) || other.breakeven == breakeven));
}


@override
int get hashCode => Object.hash(runtimeType,qty,rr,target,charges,breakeven);

@override
String toString() {
  return 'TradeCalc(qty: $qty, rr: $rr, target: $target, charges: $charges, breakeven: $breakeven)';
}


}

/// @nodoc
abstract mixin class _$TradeCalcCopyWith<$Res> implements $TradeCalcCopyWith<$Res> {
  factory _$TradeCalcCopyWith(_TradeCalc value, $Res Function(_TradeCalc) _then) = __$TradeCalcCopyWithImpl;
@override @useResult
$Res call({
 int qty, double rr, double target, double charges, double breakeven
});




}
/// @nodoc
class __$TradeCalcCopyWithImpl<$Res>
    implements _$TradeCalcCopyWith<$Res> {
  __$TradeCalcCopyWithImpl(this._self, this._then);

  final _TradeCalc _self;
  final $Res Function(_TradeCalc) _then;

/// Create a copy of TradeCalc
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = null,Object? rr = null,Object? target = null,Object? charges = null,Object? breakeven = null,}) {
  return _then(_TradeCalc(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rr: null == rr ? _self.rr : rr // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as double,breakeven: null == breakeven ? _self.breakeven : breakeven // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
