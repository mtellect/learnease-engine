// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assessment_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AssessmentProviderState {

 bool get loading; String? get error; TakeHomeDetail? get detail; TakeHomeSubmission? get submission; CycleProgress? get progress; String? get selectedTakeHomeId;
/// Create a copy of AssessmentProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessmentProviderStateCopyWith<AssessmentProviderState> get copyWith => _$AssessmentProviderStateCopyWithImpl<AssessmentProviderState>(this as AssessmentProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessmentProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.submission, submission) || other.submission == submission)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.selectedTakeHomeId, selectedTakeHomeId) || other.selectedTakeHomeId == selectedTakeHomeId));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,detail,submission,progress,selectedTakeHomeId);

@override
String toString() {
  return 'AssessmentProviderState(loading: $loading, error: $error, detail: $detail, submission: $submission, progress: $progress, selectedTakeHomeId: $selectedTakeHomeId)';
}


}

/// @nodoc
abstract mixin class $AssessmentProviderStateCopyWith<$Res>  {
  factory $AssessmentProviderStateCopyWith(AssessmentProviderState value, $Res Function(AssessmentProviderState) _then) = _$AssessmentProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, TakeHomeDetail? detail, TakeHomeSubmission? submission, CycleProgress? progress, String? selectedTakeHomeId
});




}
/// @nodoc
class _$AssessmentProviderStateCopyWithImpl<$Res>
    implements $AssessmentProviderStateCopyWith<$Res> {
  _$AssessmentProviderStateCopyWithImpl(this._self, this._then);

  final AssessmentProviderState _self;
  final $Res Function(AssessmentProviderState) _then;

/// Create a copy of AssessmentProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? detail = freezed,Object? submission = freezed,Object? progress = freezed,Object? selectedTakeHomeId = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as TakeHomeDetail?,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as TakeHomeSubmission?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as CycleProgress?,selectedTakeHomeId: freezed == selectedTakeHomeId ? _self.selectedTakeHomeId : selectedTakeHomeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessmentProviderState].
extension AssessmentProviderStatePatterns on AssessmentProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessmentProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessmentProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessmentProviderState value)  $default,){
final _that = this;
switch (_that) {
case _AssessmentProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessmentProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _AssessmentProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  TakeHomeDetail? detail,  TakeHomeSubmission? submission,  CycleProgress? progress,  String? selectedTakeHomeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessmentProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.detail,_that.submission,_that.progress,_that.selectedTakeHomeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  TakeHomeDetail? detail,  TakeHomeSubmission? submission,  CycleProgress? progress,  String? selectedTakeHomeId)  $default,) {final _that = this;
switch (_that) {
case _AssessmentProviderState():
return $default(_that.loading,_that.error,_that.detail,_that.submission,_that.progress,_that.selectedTakeHomeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  TakeHomeDetail? detail,  TakeHomeSubmission? submission,  CycleProgress? progress,  String? selectedTakeHomeId)?  $default,) {final _that = this;
switch (_that) {
case _AssessmentProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.detail,_that.submission,_that.progress,_that.selectedTakeHomeId);case _:
  return null;

}
}

}

/// @nodoc


class _AssessmentProviderState implements AssessmentProviderState {
  const _AssessmentProviderState({this.loading = false, this.error, this.detail, this.submission, this.progress, this.selectedTakeHomeId});
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  TakeHomeDetail? detail;
@override final  TakeHomeSubmission? submission;
@override final  CycleProgress? progress;
@override final  String? selectedTakeHomeId;

/// Create a copy of AssessmentProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessmentProviderStateCopyWith<_AssessmentProviderState> get copyWith => __$AssessmentProviderStateCopyWithImpl<_AssessmentProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessmentProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.submission, submission) || other.submission == submission)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.selectedTakeHomeId, selectedTakeHomeId) || other.selectedTakeHomeId == selectedTakeHomeId));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,detail,submission,progress,selectedTakeHomeId);

@override
String toString() {
  return 'AssessmentProviderState(loading: $loading, error: $error, detail: $detail, submission: $submission, progress: $progress, selectedTakeHomeId: $selectedTakeHomeId)';
}


}

/// @nodoc
abstract mixin class _$AssessmentProviderStateCopyWith<$Res> implements $AssessmentProviderStateCopyWith<$Res> {
  factory _$AssessmentProviderStateCopyWith(_AssessmentProviderState value, $Res Function(_AssessmentProviderState) _then) = __$AssessmentProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, TakeHomeDetail? detail, TakeHomeSubmission? submission, CycleProgress? progress, String? selectedTakeHomeId
});




}
/// @nodoc
class __$AssessmentProviderStateCopyWithImpl<$Res>
    implements _$AssessmentProviderStateCopyWith<$Res> {
  __$AssessmentProviderStateCopyWithImpl(this._self, this._then);

  final _AssessmentProviderState _self;
  final $Res Function(_AssessmentProviderState) _then;

/// Create a copy of AssessmentProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? detail = freezed,Object? submission = freezed,Object? progress = freezed,Object? selectedTakeHomeId = freezed,}) {
  return _then(_AssessmentProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as TakeHomeDetail?,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as TakeHomeSubmission?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as CycleProgress?,selectedTakeHomeId: freezed == selectedTakeHomeId ? _self.selectedTakeHomeId : selectedTakeHomeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
