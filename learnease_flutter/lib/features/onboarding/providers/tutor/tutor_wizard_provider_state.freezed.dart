// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tutor_wizard_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TutorWizardProviderState {

 bool get loading; String? get error; List<TutorSubjectOption> get subjects; List<TutorSlotOption> get slots; TutorApplicationResult? get result; TutorApplicationDraft get application;
/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorWizardProviderStateCopyWith<TutorWizardProviderState> get copyWith => _$TutorWizardProviderStateCopyWithImpl<TutorWizardProviderState>(this as TutorWizardProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&const DeepCollectionEquality().equals(other.slots, slots)&&(identical(other.result, result) || other.result == result)&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(subjects),const DeepCollectionEquality().hash(slots),result,application);

@override
String toString() {
  return 'TutorWizardProviderState(loading: $loading, error: $error, subjects: $subjects, slots: $slots, result: $result, application: $application)';
}


}

/// @nodoc
abstract mixin class $TutorWizardProviderStateCopyWith<$Res>  {
  factory $TutorWizardProviderStateCopyWith(TutorWizardProviderState value, $Res Function(TutorWizardProviderState) _then) = _$TutorWizardProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<TutorSubjectOption> subjects, List<TutorSlotOption> slots, TutorApplicationResult? result, TutorApplicationDraft application
});


$TutorApplicationDraftCopyWith<$Res> get application;

}
/// @nodoc
class _$TutorWizardProviderStateCopyWithImpl<$Res>
    implements $TutorWizardProviderStateCopyWith<$Res> {
  _$TutorWizardProviderStateCopyWithImpl(this._self, this._then);

  final TutorWizardProviderState _self;
  final $Res Function(TutorWizardProviderState) _then;

/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? subjects = null,Object? slots = null,Object? result = freezed,Object? application = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<TutorSubjectOption>,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<TutorSlotOption>,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TutorApplicationResult?,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as TutorApplicationDraft,
  ));
}
/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TutorApplicationDraftCopyWith<$Res> get application {
  
  return $TutorApplicationDraftCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}


/// Adds pattern-matching-related methods to [TutorWizardProviderState].
extension TutorWizardProviderStatePatterns on TutorWizardProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorWizardProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorWizardProviderState value)  $default,){
final _that = this;
switch (_that) {
case _TutorWizardProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorWizardProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _TutorWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<TutorSubjectOption> subjects,  List<TutorSlotOption> slots,  TutorApplicationResult? result,  TutorApplicationDraft application)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.subjects,_that.slots,_that.result,_that.application);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<TutorSubjectOption> subjects,  List<TutorSlotOption> slots,  TutorApplicationResult? result,  TutorApplicationDraft application)  $default,) {final _that = this;
switch (_that) {
case _TutorWizardProviderState():
return $default(_that.loading,_that.error,_that.subjects,_that.slots,_that.result,_that.application);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<TutorSubjectOption> subjects,  List<TutorSlotOption> slots,  TutorApplicationResult? result,  TutorApplicationDraft application)?  $default,) {final _that = this;
switch (_that) {
case _TutorWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.subjects,_that.slots,_that.result,_that.application);case _:
  return null;

}
}

}

/// @nodoc


class _TutorWizardProviderState implements TutorWizardProviderState {
  const _TutorWizardProviderState({this.loading = false, this.error, final  List<TutorSubjectOption> subjects = const [], final  List<TutorSlotOption> slots = const [], this.result, this.application = const TutorApplicationDraft()}): _subjects = subjects,_slots = slots;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<TutorSubjectOption> _subjects;
@override@JsonKey() List<TutorSubjectOption> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<TutorSlotOption> _slots;
@override@JsonKey() List<TutorSlotOption> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

@override final  TutorApplicationResult? result;
@override@JsonKey() final  TutorApplicationDraft application;

/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorWizardProviderStateCopyWith<_TutorWizardProviderState> get copyWith => __$TutorWizardProviderStateCopyWithImpl<_TutorWizardProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&const DeepCollectionEquality().equals(other._slots, _slots)&&(identical(other.result, result) || other.result == result)&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_slots),result,application);

@override
String toString() {
  return 'TutorWizardProviderState(loading: $loading, error: $error, subjects: $subjects, slots: $slots, result: $result, application: $application)';
}


}

/// @nodoc
abstract mixin class _$TutorWizardProviderStateCopyWith<$Res> implements $TutorWizardProviderStateCopyWith<$Res> {
  factory _$TutorWizardProviderStateCopyWith(_TutorWizardProviderState value, $Res Function(_TutorWizardProviderState) _then) = __$TutorWizardProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<TutorSubjectOption> subjects, List<TutorSlotOption> slots, TutorApplicationResult? result, TutorApplicationDraft application
});


@override $TutorApplicationDraftCopyWith<$Res> get application;

}
/// @nodoc
class __$TutorWizardProviderStateCopyWithImpl<$Res>
    implements _$TutorWizardProviderStateCopyWith<$Res> {
  __$TutorWizardProviderStateCopyWithImpl(this._self, this._then);

  final _TutorWizardProviderState _self;
  final $Res Function(_TutorWizardProviderState) _then;

/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? subjects = null,Object? slots = null,Object? result = freezed,Object? application = null,}) {
  return _then(_TutorWizardProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<TutorSubjectOption>,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<TutorSlotOption>,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TutorApplicationResult?,application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as TutorApplicationDraft,
  ));
}

/// Create a copy of TutorWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TutorApplicationDraftCopyWith<$Res> get application {
  
  return $TutorApplicationDraftCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}

// dart format on
