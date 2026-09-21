// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LedgerProviderState {

 bool get loading; String? get error; LedgerSummary? get summary;
/// Create a copy of LedgerProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerProviderStateCopyWith<LedgerProviderState> get copyWith => _$LedgerProviderStateCopyWithImpl<LedgerProviderState>(this as LedgerProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,summary);

@override
String toString() {
  return 'LedgerProviderState(loading: $loading, error: $error, summary: $summary)';
}


}

/// @nodoc
abstract mixin class $LedgerProviderStateCopyWith<$Res>  {
  factory $LedgerProviderStateCopyWith(LedgerProviderState value, $Res Function(LedgerProviderState) _then) = _$LedgerProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, LedgerSummary? summary
});




}
/// @nodoc
class _$LedgerProviderStateCopyWithImpl<$Res>
    implements $LedgerProviderStateCopyWith<$Res> {
  _$LedgerProviderStateCopyWithImpl(this._self, this._then);

  final LedgerProviderState _self;
  final $Res Function(LedgerProviderState) _then;

/// Create a copy of LedgerProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? summary = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LedgerSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerProviderState].
extension LedgerProviderStatePatterns on LedgerProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerProviderState value)  $default,){
final _that = this;
switch (_that) {
case _LedgerProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  LedgerSummary? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  LedgerSummary? summary)  $default,) {final _that = this;
switch (_that) {
case _LedgerProviderState():
return $default(_that.loading,_that.error,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  LedgerSummary? summary)?  $default,) {final _that = this;
switch (_that) {
case _LedgerProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class _LedgerProviderState implements LedgerProviderState {
  const _LedgerProviderState({this.loading = false, this.error, this.summary});
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  LedgerSummary? summary;

/// Create a copy of LedgerProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerProviderStateCopyWith<_LedgerProviderState> get copyWith => __$LedgerProviderStateCopyWithImpl<_LedgerProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,summary);

@override
String toString() {
  return 'LedgerProviderState(loading: $loading, error: $error, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$LedgerProviderStateCopyWith<$Res> implements $LedgerProviderStateCopyWith<$Res> {
  factory _$LedgerProviderStateCopyWith(_LedgerProviderState value, $Res Function(_LedgerProviderState) _then) = __$LedgerProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, LedgerSummary? summary
});




}
/// @nodoc
class __$LedgerProviderStateCopyWithImpl<$Res>
    implements _$LedgerProviderStateCopyWith<$Res> {
  __$LedgerProviderStateCopyWithImpl(this._self, this._then);

  final _LedgerProviderState _self;
  final $Res Function(_LedgerProviderState) _then;

/// Create a copy of LedgerProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? summary = freezed,}) {
  return _then(_LedgerProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LedgerSummary?,
  ));
}


}

// dart format on
