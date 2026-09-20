// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rating_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RatingProviderState {

 bool get loading; String? get error; RatingSummary? get tutorSummary; RatingSummary? get classSummary;
/// Create a copy of RatingProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingProviderStateCopyWith<RatingProviderState> get copyWith => _$RatingProviderStateCopyWithImpl<RatingProviderState>(this as RatingProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.tutorSummary, tutorSummary) || other.tutorSummary == tutorSummary)&&(identical(other.classSummary, classSummary) || other.classSummary == classSummary));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,tutorSummary,classSummary);

@override
String toString() {
  return 'RatingProviderState(loading: $loading, error: $error, tutorSummary: $tutorSummary, classSummary: $classSummary)';
}


}

/// @nodoc
abstract mixin class $RatingProviderStateCopyWith<$Res>  {
  factory $RatingProviderStateCopyWith(RatingProviderState value, $Res Function(RatingProviderState) _then) = _$RatingProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, RatingSummary? tutorSummary, RatingSummary? classSummary
});




}
/// @nodoc
class _$RatingProviderStateCopyWithImpl<$Res>
    implements $RatingProviderStateCopyWith<$Res> {
  _$RatingProviderStateCopyWithImpl(this._self, this._then);

  final RatingProviderState _self;
  final $Res Function(RatingProviderState) _then;

/// Create a copy of RatingProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? tutorSummary = freezed,Object? classSummary = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,tutorSummary: freezed == tutorSummary ? _self.tutorSummary : tutorSummary // ignore: cast_nullable_to_non_nullable
as RatingSummary?,classSummary: freezed == classSummary ? _self.classSummary : classSummary // ignore: cast_nullable_to_non_nullable
as RatingSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [RatingProviderState].
extension RatingProviderStatePatterns on RatingProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RatingProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RatingProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RatingProviderState value)  $default,){
final _that = this;
switch (_that) {
case _RatingProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RatingProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _RatingProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  RatingSummary? tutorSummary,  RatingSummary? classSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RatingProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.tutorSummary,_that.classSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  RatingSummary? tutorSummary,  RatingSummary? classSummary)  $default,) {final _that = this;
switch (_that) {
case _RatingProviderState():
return $default(_that.loading,_that.error,_that.tutorSummary,_that.classSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  RatingSummary? tutorSummary,  RatingSummary? classSummary)?  $default,) {final _that = this;
switch (_that) {
case _RatingProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.tutorSummary,_that.classSummary);case _:
  return null;

}
}

}

/// @nodoc


class _RatingProviderState implements RatingProviderState {
  const _RatingProviderState({this.loading = false, this.error, this.tutorSummary, this.classSummary});
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  RatingSummary? tutorSummary;
@override final  RatingSummary? classSummary;

/// Create a copy of RatingProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingProviderStateCopyWith<_RatingProviderState> get copyWith => __$RatingProviderStateCopyWithImpl<_RatingProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.tutorSummary, tutorSummary) || other.tutorSummary == tutorSummary)&&(identical(other.classSummary, classSummary) || other.classSummary == classSummary));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,tutorSummary,classSummary);

@override
String toString() {
  return 'RatingProviderState(loading: $loading, error: $error, tutorSummary: $tutorSummary, classSummary: $classSummary)';
}


}

/// @nodoc
abstract mixin class _$RatingProviderStateCopyWith<$Res> implements $RatingProviderStateCopyWith<$Res> {
  factory _$RatingProviderStateCopyWith(_RatingProviderState value, $Res Function(_RatingProviderState) _then) = __$RatingProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, RatingSummary? tutorSummary, RatingSummary? classSummary
});




}
/// @nodoc
class __$RatingProviderStateCopyWithImpl<$Res>
    implements _$RatingProviderStateCopyWith<$Res> {
  __$RatingProviderStateCopyWithImpl(this._self, this._then);

  final _RatingProviderState _self;
  final $Res Function(_RatingProviderState) _then;

/// Create a copy of RatingProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? tutorSummary = freezed,Object? classSummary = freezed,}) {
  return _then(_RatingProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,tutorSummary: freezed == tutorSummary ? _self.tutorSummary : tutorSummary // ignore: cast_nullable_to_non_nullable
as RatingSummary?,classSummary: freezed == classSummary ? _self.classSummary : classSummary // ignore: cast_nullable_to_non_nullable
as RatingSummary?,
  ));
}


}

// dart format on
