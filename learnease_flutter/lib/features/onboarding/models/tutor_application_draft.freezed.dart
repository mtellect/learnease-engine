// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tutor_application_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TutorApplicationDraft {

 String? get fullName; String? get phone; String? get email; List<String> get subjectCodes; List<String> get availableSlots; bool get kycSubmitted;
/// Create a copy of TutorApplicationDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorApplicationDraftCopyWith<TutorApplicationDraft> get copyWith => _$TutorApplicationDraftCopyWithImpl<TutorApplicationDraft>(this as TutorApplicationDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorApplicationDraft&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.subjectCodes, subjectCodes)&&const DeepCollectionEquality().equals(other.availableSlots, availableSlots)&&(identical(other.kycSubmitted, kycSubmitted) || other.kycSubmitted == kycSubmitted));
}


@override
int get hashCode => Object.hash(runtimeType,fullName,phone,email,const DeepCollectionEquality().hash(subjectCodes),const DeepCollectionEquality().hash(availableSlots),kycSubmitted);

@override
String toString() {
  return 'TutorApplicationDraft(fullName: $fullName, phone: $phone, email: $email, subjectCodes: $subjectCodes, availableSlots: $availableSlots, kycSubmitted: $kycSubmitted)';
}


}

/// @nodoc
abstract mixin class $TutorApplicationDraftCopyWith<$Res>  {
  factory $TutorApplicationDraftCopyWith(TutorApplicationDraft value, $Res Function(TutorApplicationDraft) _then) = _$TutorApplicationDraftCopyWithImpl;
@useResult
$Res call({
 String? fullName, String? phone, String? email, List<String> subjectCodes, List<String> availableSlots, bool kycSubmitted
});




}
/// @nodoc
class _$TutorApplicationDraftCopyWithImpl<$Res>
    implements $TutorApplicationDraftCopyWith<$Res> {
  _$TutorApplicationDraftCopyWithImpl(this._self, this._then);

  final TutorApplicationDraft _self;
  final $Res Function(TutorApplicationDraft) _then;

/// Create a copy of TutorApplicationDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = freezed,Object? phone = freezed,Object? email = freezed,Object? subjectCodes = null,Object? availableSlots = null,Object? kycSubmitted = null,}) {
  return _then(_self.copyWith(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,subjectCodes: null == subjectCodes ? _self.subjectCodes : subjectCodes // ignore: cast_nullable_to_non_nullable
as List<String>,availableSlots: null == availableSlots ? _self.availableSlots : availableSlots // ignore: cast_nullable_to_non_nullable
as List<String>,kycSubmitted: null == kycSubmitted ? _self.kycSubmitted : kycSubmitted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TutorApplicationDraft].
extension TutorApplicationDraftPatterns on TutorApplicationDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorApplicationDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorApplicationDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorApplicationDraft value)  $default,){
final _that = this;
switch (_that) {
case _TutorApplicationDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorApplicationDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TutorApplicationDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fullName,  String? phone,  String? email,  List<String> subjectCodes,  List<String> availableSlots,  bool kycSubmitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorApplicationDraft() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.subjectCodes,_that.availableSlots,_that.kycSubmitted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fullName,  String? phone,  String? email,  List<String> subjectCodes,  List<String> availableSlots,  bool kycSubmitted)  $default,) {final _that = this;
switch (_that) {
case _TutorApplicationDraft():
return $default(_that.fullName,_that.phone,_that.email,_that.subjectCodes,_that.availableSlots,_that.kycSubmitted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fullName,  String? phone,  String? email,  List<String> subjectCodes,  List<String> availableSlots,  bool kycSubmitted)?  $default,) {final _that = this;
switch (_that) {
case _TutorApplicationDraft() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.subjectCodes,_that.availableSlots,_that.kycSubmitted);case _:
  return null;

}
}

}

/// @nodoc


class _TutorApplicationDraft implements TutorApplicationDraft {
  const _TutorApplicationDraft({this.fullName, this.phone, this.email, final  List<String> subjectCodes = const [], final  List<String> availableSlots = const [], this.kycSubmitted = false}): _subjectCodes = subjectCodes,_availableSlots = availableSlots;
  

@override final  String? fullName;
@override final  String? phone;
@override final  String? email;
 final  List<String> _subjectCodes;
@override@JsonKey() List<String> get subjectCodes {
  if (_subjectCodes is EqualUnmodifiableListView) return _subjectCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjectCodes);
}

 final  List<String> _availableSlots;
@override@JsonKey() List<String> get availableSlots {
  if (_availableSlots is EqualUnmodifiableListView) return _availableSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableSlots);
}

@override@JsonKey() final  bool kycSubmitted;

/// Create a copy of TutorApplicationDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorApplicationDraftCopyWith<_TutorApplicationDraft> get copyWith => __$TutorApplicationDraftCopyWithImpl<_TutorApplicationDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorApplicationDraft&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other._subjectCodes, _subjectCodes)&&const DeepCollectionEquality().equals(other._availableSlots, _availableSlots)&&(identical(other.kycSubmitted, kycSubmitted) || other.kycSubmitted == kycSubmitted));
}


@override
int get hashCode => Object.hash(runtimeType,fullName,phone,email,const DeepCollectionEquality().hash(_subjectCodes),const DeepCollectionEquality().hash(_availableSlots),kycSubmitted);

@override
String toString() {
  return 'TutorApplicationDraft(fullName: $fullName, phone: $phone, email: $email, subjectCodes: $subjectCodes, availableSlots: $availableSlots, kycSubmitted: $kycSubmitted)';
}


}

/// @nodoc
abstract mixin class _$TutorApplicationDraftCopyWith<$Res> implements $TutorApplicationDraftCopyWith<$Res> {
  factory _$TutorApplicationDraftCopyWith(_TutorApplicationDraft value, $Res Function(_TutorApplicationDraft) _then) = __$TutorApplicationDraftCopyWithImpl;
@override @useResult
$Res call({
 String? fullName, String? phone, String? email, List<String> subjectCodes, List<String> availableSlots, bool kycSubmitted
});




}
/// @nodoc
class __$TutorApplicationDraftCopyWithImpl<$Res>
    implements _$TutorApplicationDraftCopyWith<$Res> {
  __$TutorApplicationDraftCopyWithImpl(this._self, this._then);

  final _TutorApplicationDraft _self;
  final $Res Function(_TutorApplicationDraft) _then;

/// Create a copy of TutorApplicationDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = freezed,Object? phone = freezed,Object? email = freezed,Object? subjectCodes = null,Object? availableSlots = null,Object? kycSubmitted = null,}) {
  return _then(_TutorApplicationDraft(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,subjectCodes: null == subjectCodes ? _self._subjectCodes : subjectCodes // ignore: cast_nullable_to_non_nullable
as List<String>,availableSlots: null == availableSlots ? _self._availableSlots : availableSlots // ignore: cast_nullable_to_non_nullable
as List<String>,kycSubmitted: null == kycSubmitted ? _self.kycSubmitted : kycSubmitted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
