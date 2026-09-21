// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_reports_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgentReportsProviderState {

 bool get loading; String? get error; AgentReport? get report; String? get exportedFilename;
/// Create a copy of AgentReportsProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentReportsProviderStateCopyWith<AgentReportsProviderState> get copyWith => _$AgentReportsProviderStateCopyWithImpl<AgentReportsProviderState>(this as AgentReportsProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgentReportsProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.report, report) || other.report == report)&&(identical(other.exportedFilename, exportedFilename) || other.exportedFilename == exportedFilename));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,report,exportedFilename);

@override
String toString() {
  return 'AgentReportsProviderState(loading: $loading, error: $error, report: $report, exportedFilename: $exportedFilename)';
}


}

/// @nodoc
abstract mixin class $AgentReportsProviderStateCopyWith<$Res>  {
  factory $AgentReportsProviderStateCopyWith(AgentReportsProviderState value, $Res Function(AgentReportsProviderState) _then) = _$AgentReportsProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, AgentReport? report, String? exportedFilename
});




}
/// @nodoc
class _$AgentReportsProviderStateCopyWithImpl<$Res>
    implements $AgentReportsProviderStateCopyWith<$Res> {
  _$AgentReportsProviderStateCopyWithImpl(this._self, this._then);

  final AgentReportsProviderState _self;
  final $Res Function(AgentReportsProviderState) _then;

/// Create a copy of AgentReportsProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? report = freezed,Object? exportedFilename = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as AgentReport?,exportedFilename: freezed == exportedFilename ? _self.exportedFilename : exportedFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgentReportsProviderState].
extension AgentReportsProviderStatePatterns on AgentReportsProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgentReportsProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgentReportsProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgentReportsProviderState value)  $default,){
final _that = this;
switch (_that) {
case _AgentReportsProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgentReportsProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _AgentReportsProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  AgentReport? report,  String? exportedFilename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgentReportsProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.report,_that.exportedFilename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  AgentReport? report,  String? exportedFilename)  $default,) {final _that = this;
switch (_that) {
case _AgentReportsProviderState():
return $default(_that.loading,_that.error,_that.report,_that.exportedFilename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  AgentReport? report,  String? exportedFilename)?  $default,) {final _that = this;
switch (_that) {
case _AgentReportsProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.report,_that.exportedFilename);case _:
  return null;

}
}

}

/// @nodoc


class _AgentReportsProviderState implements AgentReportsProviderState {
  const _AgentReportsProviderState({this.loading = false, this.error, this.report, this.exportedFilename});
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  AgentReport? report;
@override final  String? exportedFilename;

/// Create a copy of AgentReportsProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentReportsProviderStateCopyWith<_AgentReportsProviderState> get copyWith => __$AgentReportsProviderStateCopyWithImpl<_AgentReportsProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgentReportsProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.report, report) || other.report == report)&&(identical(other.exportedFilename, exportedFilename) || other.exportedFilename == exportedFilename));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,report,exportedFilename);

@override
String toString() {
  return 'AgentReportsProviderState(loading: $loading, error: $error, report: $report, exportedFilename: $exportedFilename)';
}


}

/// @nodoc
abstract mixin class _$AgentReportsProviderStateCopyWith<$Res> implements $AgentReportsProviderStateCopyWith<$Res> {
  factory _$AgentReportsProviderStateCopyWith(_AgentReportsProviderState value, $Res Function(_AgentReportsProviderState) _then) = __$AgentReportsProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, AgentReport? report, String? exportedFilename
});




}
/// @nodoc
class __$AgentReportsProviderStateCopyWithImpl<$Res>
    implements _$AgentReportsProviderStateCopyWith<$Res> {
  __$AgentReportsProviderStateCopyWithImpl(this._self, this._then);

  final _AgentReportsProviderState _self;
  final $Res Function(_AgentReportsProviderState) _then;

/// Create a copy of AgentReportsProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? report = freezed,Object? exportedFilename = freezed,}) {
  return _then(_AgentReportsProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as AgentReport?,exportedFilename: freezed == exportedFilename ? _self.exportedFilename : exportedFilename // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
