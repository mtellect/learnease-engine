// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'demo_wizard_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DemoWizardProviderState {

 bool get loading; String? get error; List<DemoWard> get wards; List<DemoSubject> get subjects; List<DemoTutor> get tutors; List<DemoSlot> get slots; DemoBooking? get booking; DemoAssessmentView? get assessment; DemoDraft get draft;
/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoWizardProviderStateCopyWith<DemoWizardProviderState> get copyWith => _$DemoWizardProviderStateCopyWithImpl<DemoWizardProviderState>(this as DemoWizardProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.wards, wards)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&const DeepCollectionEquality().equals(other.tutors, tutors)&&const DeepCollectionEquality().equals(other.slots, slots)&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.assessment, assessment) || other.assessment == assessment)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(wards),const DeepCollectionEquality().hash(subjects),const DeepCollectionEquality().hash(tutors),const DeepCollectionEquality().hash(slots),booking,assessment,draft);

@override
String toString() {
  return 'DemoWizardProviderState(loading: $loading, error: $error, wards: $wards, subjects: $subjects, tutors: $tutors, slots: $slots, booking: $booking, assessment: $assessment, draft: $draft)';
}


}

/// @nodoc
abstract mixin class $DemoWizardProviderStateCopyWith<$Res>  {
  factory $DemoWizardProviderStateCopyWith(DemoWizardProviderState value, $Res Function(DemoWizardProviderState) _then) = _$DemoWizardProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<DemoWard> wards, List<DemoSubject> subjects, List<DemoTutor> tutors, List<DemoSlot> slots, DemoBooking? booking, DemoAssessmentView? assessment, DemoDraft draft
});


$DemoDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$DemoWizardProviderStateCopyWithImpl<$Res>
    implements $DemoWizardProviderStateCopyWith<$Res> {
  _$DemoWizardProviderStateCopyWithImpl(this._self, this._then);

  final DemoWizardProviderState _self;
  final $Res Function(DemoWizardProviderState) _then;

/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? wards = null,Object? subjects = null,Object? tutors = null,Object? slots = null,Object? booking = freezed,Object? assessment = freezed,Object? draft = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,wards: null == wards ? _self.wards : wards // ignore: cast_nullable_to_non_nullable
as List<DemoWard>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<DemoSubject>,tutors: null == tutors ? _self.tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<DemoTutor>,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<DemoSlot>,booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as DemoBooking?,assessment: freezed == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as DemoAssessmentView?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as DemoDraft,
  ));
}
/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemoDraftCopyWith<$Res> get draft {
  
  return $DemoDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [DemoWizardProviderState].
extension DemoWizardProviderStatePatterns on DemoWizardProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoWizardProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoWizardProviderState value)  $default,){
final _that = this;
switch (_that) {
case _DemoWizardProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoWizardProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _DemoWizardProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<DemoWard> wards,  List<DemoSubject> subjects,  List<DemoTutor> tutors,  List<DemoSlot> slots,  DemoBooking? booking,  DemoAssessmentView? assessment,  DemoDraft draft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.wards,_that.subjects,_that.tutors,_that.slots,_that.booking,_that.assessment,_that.draft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<DemoWard> wards,  List<DemoSubject> subjects,  List<DemoTutor> tutors,  List<DemoSlot> slots,  DemoBooking? booking,  DemoAssessmentView? assessment,  DemoDraft draft)  $default,) {final _that = this;
switch (_that) {
case _DemoWizardProviderState():
return $default(_that.loading,_that.error,_that.wards,_that.subjects,_that.tutors,_that.slots,_that.booking,_that.assessment,_that.draft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<DemoWard> wards,  List<DemoSubject> subjects,  List<DemoTutor> tutors,  List<DemoSlot> slots,  DemoBooking? booking,  DemoAssessmentView? assessment,  DemoDraft draft)?  $default,) {final _that = this;
switch (_that) {
case _DemoWizardProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.wards,_that.subjects,_that.tutors,_that.slots,_that.booking,_that.assessment,_that.draft);case _:
  return null;

}
}

}

/// @nodoc


class _DemoWizardProviderState implements DemoWizardProviderState {
  const _DemoWizardProviderState({this.loading = false, this.error, final  List<DemoWard> wards = const [], final  List<DemoSubject> subjects = const [], final  List<DemoTutor> tutors = const [], final  List<DemoSlot> slots = const [], this.booking, this.assessment, this.draft = const DemoDraft()}): _wards = wards,_subjects = subjects,_tutors = tutors,_slots = slots;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<DemoWard> _wards;
@override@JsonKey() List<DemoWard> get wards {
  if (_wards is EqualUnmodifiableListView) return _wards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wards);
}

 final  List<DemoSubject> _subjects;
@override@JsonKey() List<DemoSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<DemoTutor> _tutors;
@override@JsonKey() List<DemoTutor> get tutors {
  if (_tutors is EqualUnmodifiableListView) return _tutors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tutors);
}

 final  List<DemoSlot> _slots;
@override@JsonKey() List<DemoSlot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

@override final  DemoBooking? booking;
@override final  DemoAssessmentView? assessment;
@override@JsonKey() final  DemoDraft draft;

/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoWizardProviderStateCopyWith<_DemoWizardProviderState> get copyWith => __$DemoWizardProviderStateCopyWithImpl<_DemoWizardProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoWizardProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._wards, _wards)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&const DeepCollectionEquality().equals(other._tutors, _tutors)&&const DeepCollectionEquality().equals(other._slots, _slots)&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.assessment, assessment) || other.assessment == assessment)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_wards),const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_tutors),const DeepCollectionEquality().hash(_slots),booking,assessment,draft);

@override
String toString() {
  return 'DemoWizardProviderState(loading: $loading, error: $error, wards: $wards, subjects: $subjects, tutors: $tutors, slots: $slots, booking: $booking, assessment: $assessment, draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$DemoWizardProviderStateCopyWith<$Res> implements $DemoWizardProviderStateCopyWith<$Res> {
  factory _$DemoWizardProviderStateCopyWith(_DemoWizardProviderState value, $Res Function(_DemoWizardProviderState) _then) = __$DemoWizardProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<DemoWard> wards, List<DemoSubject> subjects, List<DemoTutor> tutors, List<DemoSlot> slots, DemoBooking? booking, DemoAssessmentView? assessment, DemoDraft draft
});


@override $DemoDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$DemoWizardProviderStateCopyWithImpl<$Res>
    implements _$DemoWizardProviderStateCopyWith<$Res> {
  __$DemoWizardProviderStateCopyWithImpl(this._self, this._then);

  final _DemoWizardProviderState _self;
  final $Res Function(_DemoWizardProviderState) _then;

/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? wards = null,Object? subjects = null,Object? tutors = null,Object? slots = null,Object? booking = freezed,Object? assessment = freezed,Object? draft = null,}) {
  return _then(_DemoWizardProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,wards: null == wards ? _self._wards : wards // ignore: cast_nullable_to_non_nullable
as List<DemoWard>,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<DemoSubject>,tutors: null == tutors ? _self._tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<DemoTutor>,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<DemoSlot>,booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as DemoBooking?,assessment: freezed == assessment ? _self.assessment : assessment // ignore: cast_nullable_to_non_nullable
as DemoAssessmentView?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as DemoDraft,
  ));
}

/// Create a copy of DemoWizardProviderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemoDraftCopyWith<$Res> get draft {
  
  return $DemoDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
