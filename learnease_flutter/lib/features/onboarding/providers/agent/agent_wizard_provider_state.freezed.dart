// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_wizard_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgentWizardProviderState {

 bool get loading; String? get error; List<AgentSubjectOption> get subjects; List<AgentSeatTier> get tiers; AgentApplicationResult? get result; AgentApplication get application;
/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentWizardProviderStateCopyWith<AgentWizardProviderState> get copyWith => _$AgentWizardProviderStateCopyWithImpl<AgentWizardProviderState>(this as AgentWizardProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgentWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&const DeepCollectionEquality().equals(other.tiers, tiers)&&(identical(other.result, result) || other.result == result)&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(subjects),const DeepCollectionEquality().hash(tiers),result,application);

@override
String toString() {
  return 'AgentWizardProviderState(loading: $loading, error: $error, subjects: $subjects, tiers: $tiers, result: $result, application: $application)';
}


}

/// @nodoc
abstract mixin class $AgentWizardProviderStateCopyWith<$Res>  {
  factory $AgentWizardProviderStateCopyWith(AgentWizardProviderState value, $Res Function(AgentWizardProviderState) _then) = _$AgentWizardProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<AgentSubjectOption> subjects, List<AgentSeatTier> tiers, AgentApplicationResult? result, AgentApplication application
});


$AgentApplicationCopyWith<$Res> get application;

}
/// @nodoc
class _$AgentWizardProviderStateCopyWithImpl<$Res>
    implements $AgentWizardProviderStateCopyWith<$Res> {
  _$AgentWizardProviderStateCopyWithImpl(this._self, this._then);

  final AgentWizardProviderState _self;
  final $Res Function(AgentWizardProviderState) _then;

/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? subjects = null,Object? tiers = null,Object? result = freezed,Object? application = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AgentSubjectOption>,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<AgentSeatTier>,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as AgentApplicationResult?,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as AgentApplication,
  ));
}
/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgentApplicationCopyWith<$Res> get application {
  
  return $AgentApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}


/// Adds pattern-matching-related methods to [AgentWizardProviderState].
extension AgentWizardProviderStatePatterns on AgentWizardProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgentWizardProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgentWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgentWizardProviderState value)  $default,){
final _that = this;
switch (_that) {
case _AgentWizardProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgentWizardProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _AgentWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<AgentSubjectOption> subjects,  List<AgentSeatTier> tiers,  AgentApplicationResult? result,  AgentApplication application)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgentWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.subjects,_that.tiers,_that.result,_that.application);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<AgentSubjectOption> subjects,  List<AgentSeatTier> tiers,  AgentApplicationResult? result,  AgentApplication application)  $default,) {final _that = this;
switch (_that) {
case _AgentWizardProviderState():
return $default(_that.loading,_that.error,_that.subjects,_that.tiers,_that.result,_that.application);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<AgentSubjectOption> subjects,  List<AgentSeatTier> tiers,  AgentApplicationResult? result,  AgentApplication application)?  $default,) {final _that = this;
switch (_that) {
case _AgentWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.subjects,_that.tiers,_that.result,_that.application);case _:
  return null;

}
}

}

/// @nodoc


class _AgentWizardProviderState implements AgentWizardProviderState {
  const _AgentWizardProviderState({this.loading = false, this.error, final  List<AgentSubjectOption> subjects = const [], final  List<AgentSeatTier> tiers = const [], this.result, this.application = const AgentApplication()}): _subjects = subjects,_tiers = tiers;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<AgentSubjectOption> _subjects;
@override@JsonKey() List<AgentSubjectOption> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<AgentSeatTier> _tiers;
@override@JsonKey() List<AgentSeatTier> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override final  AgentApplicationResult? result;
@override@JsonKey() final  AgentApplication application;

/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentWizardProviderStateCopyWith<_AgentWizardProviderState> get copyWith => __$AgentWizardProviderStateCopyWithImpl<_AgentWizardProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgentWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&const DeepCollectionEquality().equals(other._tiers, _tiers)&&(identical(other.result, result) || other.result == result)&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_tiers),result,application);

@override
String toString() {
  return 'AgentWizardProviderState(loading: $loading, error: $error, subjects: $subjects, tiers: $tiers, result: $result, application: $application)';
}


}

/// @nodoc
abstract mixin class _$AgentWizardProviderStateCopyWith<$Res> implements $AgentWizardProviderStateCopyWith<$Res> {
  factory _$AgentWizardProviderStateCopyWith(_AgentWizardProviderState value, $Res Function(_AgentWizardProviderState) _then) = __$AgentWizardProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<AgentSubjectOption> subjects, List<AgentSeatTier> tiers, AgentApplicationResult? result, AgentApplication application
});


@override $AgentApplicationCopyWith<$Res> get application;

}
/// @nodoc
class __$AgentWizardProviderStateCopyWithImpl<$Res>
    implements _$AgentWizardProviderStateCopyWith<$Res> {
  __$AgentWizardProviderStateCopyWithImpl(this._self, this._then);

  final _AgentWizardProviderState _self;
  final $Res Function(_AgentWizardProviderState) _then;

/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? subjects = null,Object? tiers = null,Object? result = freezed,Object? application = null,}) {
  return _then(_AgentWizardProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<AgentSubjectOption>,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<AgentSeatTier>,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as AgentApplicationResult?,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as AgentApplication,
  ));
}

/// Create a copy of AgentWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgentApplicationCopyWith<$Res> get application {
  
  return $AgentApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}

// dart format on
