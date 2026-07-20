// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BrokerCred {

 String? get apiKey; String? get apiSecret; bool get isSet;
/// Create a copy of BrokerCred
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrokerCredCopyWith<BrokerCred> get copyWith => _$BrokerCredCopyWithImpl<BrokerCred>(this as BrokerCred, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrokerCred&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.apiSecret, apiSecret) || other.apiSecret == apiSecret)&&(identical(other.isSet, isSet) || other.isSet == isSet));
}


@override
int get hashCode => Object.hash(runtimeType,apiKey,apiSecret,isSet);

@override
String toString() {
  return 'BrokerCred(apiKey: $apiKey, apiSecret: $apiSecret, isSet: $isSet)';
}


}

/// @nodoc
abstract mixin class $BrokerCredCopyWith<$Res>  {
  factory $BrokerCredCopyWith(BrokerCred value, $Res Function(BrokerCred) _then) = _$BrokerCredCopyWithImpl;
@useResult
$Res call({
 String? apiKey, String? apiSecret, bool isSet
});




}
/// @nodoc
class _$BrokerCredCopyWithImpl<$Res>
    implements $BrokerCredCopyWith<$Res> {
  _$BrokerCredCopyWithImpl(this._self, this._then);

  final BrokerCred _self;
  final $Res Function(BrokerCred) _then;

/// Create a copy of BrokerCred
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiKey = freezed,Object? apiSecret = freezed,Object? isSet = null,}) {
  return _then(_self.copyWith(
apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,apiSecret: freezed == apiSecret ? _self.apiSecret : apiSecret // ignore: cast_nullable_to_non_nullable
as String?,isSet: null == isSet ? _self.isSet : isSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BrokerCred].
extension BrokerCredPatterns on BrokerCred {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrokerCred value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrokerCred() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrokerCred value)  $default,){
final _that = this;
switch (_that) {
case _BrokerCred():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrokerCred value)?  $default,){
final _that = this;
switch (_that) {
case _BrokerCred() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? apiKey,  String? apiSecret,  bool isSet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrokerCred() when $default != null:
return $default(_that.apiKey,_that.apiSecret,_that.isSet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? apiKey,  String? apiSecret,  bool isSet)  $default,) {final _that = this;
switch (_that) {
case _BrokerCred():
return $default(_that.apiKey,_that.apiSecret,_that.isSet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? apiKey,  String? apiSecret,  bool isSet)?  $default,) {final _that = this;
switch (_that) {
case _BrokerCred() when $default != null:
return $default(_that.apiKey,_that.apiSecret,_that.isSet);case _:
  return null;

}
}

}

/// @nodoc


class _BrokerCred implements BrokerCred {
  const _BrokerCred({this.apiKey, this.apiSecret, this.isSet = false});
  

@override final  String? apiKey;
@override final  String? apiSecret;
@override@JsonKey() final  bool isSet;

/// Create a copy of BrokerCred
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrokerCredCopyWith<_BrokerCred> get copyWith => __$BrokerCredCopyWithImpl<_BrokerCred>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrokerCred&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.apiSecret, apiSecret) || other.apiSecret == apiSecret)&&(identical(other.isSet, isSet) || other.isSet == isSet));
}


@override
int get hashCode => Object.hash(runtimeType,apiKey,apiSecret,isSet);

@override
String toString() {
  return 'BrokerCred(apiKey: $apiKey, apiSecret: $apiSecret, isSet: $isSet)';
}


}

/// @nodoc
abstract mixin class _$BrokerCredCopyWith<$Res> implements $BrokerCredCopyWith<$Res> {
  factory _$BrokerCredCopyWith(_BrokerCred value, $Res Function(_BrokerCred) _then) = __$BrokerCredCopyWithImpl;
@override @useResult
$Res call({
 String? apiKey, String? apiSecret, bool isSet
});




}
/// @nodoc
class __$BrokerCredCopyWithImpl<$Res>
    implements _$BrokerCredCopyWith<$Res> {
  __$BrokerCredCopyWithImpl(this._self, this._then);

  final _BrokerCred _self;
  final $Res Function(_BrokerCred) _then;

/// Create a copy of BrokerCred
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiKey = freezed,Object? apiSecret = freezed,Object? isSet = null,}) {
  return _then(_BrokerCred(
apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,apiSecret: freezed == apiSecret ? _self.apiSecret : apiSecret // ignore: cast_nullable_to_non_nullable
as String?,isSet: null == isSet ? _self.isSet : isSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
