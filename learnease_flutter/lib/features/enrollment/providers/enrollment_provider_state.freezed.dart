// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrollment_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EnrollmentProviderState {

 bool get loading; String? get error; List<Enrollment> get enrollments; bool get enrollmentsHasMore; EnrollmentStatus? get statusFilter; List<Cycle> get childCycles; Cycle? get cycle; List<SessionAttendance> get attendance; RescheduleRequest? get rescheduleRequest; EnrollmentOffer? get offer;
/// Create a copy of EnrollmentProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrollmentProviderStateCopyWith<EnrollmentProviderState> get copyWith => _$EnrollmentProviderStateCopyWithImpl<EnrollmentProviderState>(this as EnrollmentProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrollmentProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.enrollments, enrollments)&&(identical(other.enrollmentsHasMore, enrollmentsHasMore) || other.enrollmentsHasMore == enrollmentsHasMore)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other.childCycles, childCycles)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&const DeepCollectionEquality().equals(other.attendance, attendance)&&(identical(other.rescheduleRequest, rescheduleRequest) || other.rescheduleRequest == rescheduleRequest)&&(identical(other.offer, offer) || other.offer == offer));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(enrollments),enrollmentsHasMore,statusFilter,const DeepCollectionEquality().hash(childCycles),cycle,const DeepCollectionEquality().hash(attendance),rescheduleRequest,offer);

@override
String toString() {
  return 'EnrollmentProviderState(loading: $loading, error: $error, enrollments: $enrollments, enrollmentsHasMore: $enrollmentsHasMore, statusFilter: $statusFilter, childCycles: $childCycles, cycle: $cycle, attendance: $attendance, rescheduleRequest: $rescheduleRequest, offer: $offer)';
}


}

/// @nodoc
abstract mixin class $EnrollmentProviderStateCopyWith<$Res>  {
  factory $EnrollmentProviderStateCopyWith(EnrollmentProviderState value, $Res Function(EnrollmentProviderState) _then) = _$EnrollmentProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<Enrollment> enrollments, bool enrollmentsHasMore, EnrollmentStatus? statusFilter, List<Cycle> childCycles, Cycle? cycle, List<SessionAttendance> attendance, RescheduleRequest? rescheduleRequest, EnrollmentOffer? offer
});




}
/// @nodoc
class _$EnrollmentProviderStateCopyWithImpl<$Res>
    implements $EnrollmentProviderStateCopyWith<$Res> {
  _$EnrollmentProviderStateCopyWithImpl(this._self, this._then);

  final EnrollmentProviderState _self;
  final $Res Function(EnrollmentProviderState) _then;

/// Create a copy of EnrollmentProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? enrollments = null,Object? enrollmentsHasMore = null,Object? statusFilter = freezed,Object? childCycles = null,Object? cycle = freezed,Object? attendance = null,Object? rescheduleRequest = freezed,Object? offer = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,enrollments: null == enrollments ? _self.enrollments : enrollments // ignore: cast_nullable_to_non_nullable
as List<Enrollment>,enrollmentsHasMore: null == enrollmentsHasMore ? _self.enrollmentsHasMore : enrollmentsHasMore // ignore: cast_nullable_to_non_nullable
as bool,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as EnrollmentStatus?,childCycles: null == childCycles ? _self.childCycles : childCycles // ignore: cast_nullable_to_non_nullable
as List<Cycle>,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as Cycle?,attendance: null == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as List<SessionAttendance>,rescheduleRequest: freezed == rescheduleRequest ? _self.rescheduleRequest : rescheduleRequest // ignore: cast_nullable_to_non_nullable
as RescheduleRequest?,offer: freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as EnrollmentOffer?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnrollmentProviderState].
extension EnrollmentProviderStatePatterns on EnrollmentProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnrollmentProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnrollmentProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnrollmentProviderState value)  $default,){
final _that = this;
switch (_that) {
case _EnrollmentProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnrollmentProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _EnrollmentProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<Enrollment> enrollments,  bool enrollmentsHasMore,  EnrollmentStatus? statusFilter,  List<Cycle> childCycles,  Cycle? cycle,  List<SessionAttendance> attendance,  RescheduleRequest? rescheduleRequest,  EnrollmentOffer? offer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnrollmentProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.enrollments,_that.enrollmentsHasMore,_that.statusFilter,_that.childCycles,_that.cycle,_that.attendance,_that.rescheduleRequest,_that.offer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<Enrollment> enrollments,  bool enrollmentsHasMore,  EnrollmentStatus? statusFilter,  List<Cycle> childCycles,  Cycle? cycle,  List<SessionAttendance> attendance,  RescheduleRequest? rescheduleRequest,  EnrollmentOffer? offer)  $default,) {final _that = this;
switch (_that) {
case _EnrollmentProviderState():
return $default(_that.loading,_that.error,_that.enrollments,_that.enrollmentsHasMore,_that.statusFilter,_that.childCycles,_that.cycle,_that.attendance,_that.rescheduleRequest,_that.offer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<Enrollment> enrollments,  bool enrollmentsHasMore,  EnrollmentStatus? statusFilter,  List<Cycle> childCycles,  Cycle? cycle,  List<SessionAttendance> attendance,  RescheduleRequest? rescheduleRequest,  EnrollmentOffer? offer)?  $default,) {final _that = this;
switch (_that) {
case _EnrollmentProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.enrollments,_that.enrollmentsHasMore,_that.statusFilter,_that.childCycles,_that.cycle,_that.attendance,_that.rescheduleRequest,_that.offer);case _:
  return null;

}
}

}

/// @nodoc


class _EnrollmentProviderState implements EnrollmentProviderState {
  const _EnrollmentProviderState({this.loading = false, this.error, final  List<Enrollment> enrollments = const [], this.enrollmentsHasMore = false, this.statusFilter, final  List<Cycle> childCycles = const [], this.cycle, final  List<SessionAttendance> attendance = const [], this.rescheduleRequest, this.offer}): _enrollments = enrollments,_childCycles = childCycles,_attendance = attendance;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<Enrollment> _enrollments;
@override@JsonKey() List<Enrollment> get enrollments {
  if (_enrollments is EqualUnmodifiableListView) return _enrollments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enrollments);
}

@override@JsonKey() final  bool enrollmentsHasMore;
@override final  EnrollmentStatus? statusFilter;
 final  List<Cycle> _childCycles;
@override@JsonKey() List<Cycle> get childCycles {
  if (_childCycles is EqualUnmodifiableListView) return _childCycles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_childCycles);
}

@override final  Cycle? cycle;
 final  List<SessionAttendance> _attendance;
@override@JsonKey() List<SessionAttendance> get attendance {
  if (_attendance is EqualUnmodifiableListView) return _attendance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attendance);
}

@override final  RescheduleRequest? rescheduleRequest;
@override final  EnrollmentOffer? offer;

/// Create a copy of EnrollmentProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnrollmentProviderStateCopyWith<_EnrollmentProviderState> get copyWith => __$EnrollmentProviderStateCopyWithImpl<_EnrollmentProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnrollmentProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._enrollments, _enrollments)&&(identical(other.enrollmentsHasMore, enrollmentsHasMore) || other.enrollmentsHasMore == enrollmentsHasMore)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other._childCycles, _childCycles)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&const DeepCollectionEquality().equals(other._attendance, _attendance)&&(identical(other.rescheduleRequest, rescheduleRequest) || other.rescheduleRequest == rescheduleRequest)&&(identical(other.offer, offer) || other.offer == offer));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_enrollments),enrollmentsHasMore,statusFilter,const DeepCollectionEquality().hash(_childCycles),cycle,const DeepCollectionEquality().hash(_attendance),rescheduleRequest,offer);

@override
String toString() {
  return 'EnrollmentProviderState(loading: $loading, error: $error, enrollments: $enrollments, enrollmentsHasMore: $enrollmentsHasMore, statusFilter: $statusFilter, childCycles: $childCycles, cycle: $cycle, attendance: $attendance, rescheduleRequest: $rescheduleRequest, offer: $offer)';
}


}

/// @nodoc
abstract mixin class _$EnrollmentProviderStateCopyWith<$Res> implements $EnrollmentProviderStateCopyWith<$Res> {
  factory _$EnrollmentProviderStateCopyWith(_EnrollmentProviderState value, $Res Function(_EnrollmentProviderState) _then) = __$EnrollmentProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<Enrollment> enrollments, bool enrollmentsHasMore, EnrollmentStatus? statusFilter, List<Cycle> childCycles, Cycle? cycle, List<SessionAttendance> attendance, RescheduleRequest? rescheduleRequest, EnrollmentOffer? offer
});




}
/// @nodoc
class __$EnrollmentProviderStateCopyWithImpl<$Res>
    implements _$EnrollmentProviderStateCopyWith<$Res> {
  __$EnrollmentProviderStateCopyWithImpl(this._self, this._then);

  final _EnrollmentProviderState _self;
  final $Res Function(_EnrollmentProviderState) _then;

/// Create a copy of EnrollmentProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? enrollments = null,Object? enrollmentsHasMore = null,Object? statusFilter = freezed,Object? childCycles = null,Object? cycle = freezed,Object? attendance = null,Object? rescheduleRequest = freezed,Object? offer = freezed,}) {
  return _then(_EnrollmentProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,enrollments: null == enrollments ? _self._enrollments : enrollments // ignore: cast_nullable_to_non_nullable
as List<Enrollment>,enrollmentsHasMore: null == enrollmentsHasMore ? _self.enrollmentsHasMore : enrollmentsHasMore // ignore: cast_nullable_to_non_nullable
as bool,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as EnrollmentStatus?,childCycles: null == childCycles ? _self._childCycles : childCycles // ignore: cast_nullable_to_non_nullable
as List<Cycle>,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as Cycle?,attendance: null == attendance ? _self._attendance : attendance // ignore: cast_nullable_to_non_nullable
as List<SessionAttendance>,rescheduleRequest: freezed == rescheduleRequest ? _self.rescheduleRequest : rescheduleRequest // ignore: cast_nullable_to_non_nullable
as RescheduleRequest?,offer: freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as EnrollmentOffer?,
  ));
}


}

// dart format on
