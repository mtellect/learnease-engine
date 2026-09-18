// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'demo_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DemoDraft {

 String? get wardId; String? get wardName; String? get subjectCode; String? get subjectName; String? get tutorId; String? get tutorName; String? get slotId; String? get slotLabel;
/// Create a copy of DemoDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoDraftCopyWith<DemoDraft> get copyWith => _$DemoDraftCopyWithImpl<DemoDraft>(this as DemoDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoDraft&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.wardName, wardName) || other.wardName == wardName)&&(identical(other.subjectCode, subjectCode) || other.subjectCode == subjectCode)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.tutorId, tutorId) || other.tutorId == tutorId)&&(identical(other.tutorName, tutorName) || other.tutorName == tutorName)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.slotLabel, slotLabel) || other.slotLabel == slotLabel));
}


@override
int get hashCode => Object.hash(runtimeType,wardId,wardName,subjectCode,subjectName,tutorId,tutorName,slotId,slotLabel);

@override
String toString() {
  return 'DemoDraft(wardId: $wardId, wardName: $wardName, subjectCode: $subjectCode, subjectName: $subjectName, tutorId: $tutorId, tutorName: $tutorName, slotId: $slotId, slotLabel: $slotLabel)';
}


}

/// @nodoc
abstract mixin class $DemoDraftCopyWith<$Res>  {
  factory $DemoDraftCopyWith(DemoDraft value, $Res Function(DemoDraft) _then) = _$DemoDraftCopyWithImpl;
@useResult
$Res call({
 String? wardId, String? wardName, String? subjectCode, String? subjectName, String? tutorId, String? tutorName, String? slotId, String? slotLabel
});




}
/// @nodoc
class _$DemoDraftCopyWithImpl<$Res>
    implements $DemoDraftCopyWith<$Res> {
  _$DemoDraftCopyWithImpl(this._self, this._then);

  final DemoDraft _self;
  final $Res Function(DemoDraft) _then;

/// Create a copy of DemoDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wardId = freezed,Object? wardName = freezed,Object? subjectCode = freezed,Object? subjectName = freezed,Object? tutorId = freezed,Object? tutorName = freezed,Object? slotId = freezed,Object? slotLabel = freezed,}) {
  return _then(_self.copyWith(
wardId: freezed == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as String?,wardName: freezed == wardName ? _self.wardName : wardName // ignore: cast_nullable_to_non_nullable
as String?,subjectCode: freezed == subjectCode ? _self.subjectCode : subjectCode // ignore: cast_nullable_to_non_nullable
as String?,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,tutorId: freezed == tutorId ? _self.tutorId : tutorId // ignore: cast_nullable_to_non_nullable
as String?,tutorName: freezed == tutorName ? _self.tutorName : tutorName // ignore: cast_nullable_to_non_nullable
as String?,slotId: freezed == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String?,slotLabel: freezed == slotLabel ? _self.slotLabel : slotLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DemoDraft].
extension DemoDraftPatterns on DemoDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoDraft value)  $default,){
final _that = this;
switch (_that) {
case _DemoDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoDraft value)?  $default,){
final _that = this;
switch (_that) {
case _DemoDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? wardId,  String? wardName,  String? subjectCode,  String? subjectName,  String? tutorId,  String? tutorName,  String? slotId,  String? slotLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoDraft() when $default != null:
return $default(_that.wardId,_that.wardName,_that.subjectCode,_that.subjectName,_that.tutorId,_that.tutorName,_that.slotId,_that.slotLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? wardId,  String? wardName,  String? subjectCode,  String? subjectName,  String? tutorId,  String? tutorName,  String? slotId,  String? slotLabel)  $default,) {final _that = this;
switch (_that) {
case _DemoDraft():
return $default(_that.wardId,_that.wardName,_that.subjectCode,_that.subjectName,_that.tutorId,_that.tutorName,_that.slotId,_that.slotLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? wardId,  String? wardName,  String? subjectCode,  String? subjectName,  String? tutorId,  String? tutorName,  String? slotId,  String? slotLabel)?  $default,) {final _that = this;
switch (_that) {
case _DemoDraft() when $default != null:
return $default(_that.wardId,_that.wardName,_that.subjectCode,_that.subjectName,_that.tutorId,_that.tutorName,_that.slotId,_that.slotLabel);case _:
  return null;

}
}

}

/// @nodoc


class _DemoDraft implements DemoDraft {
  const _DemoDraft({this.wardId, this.wardName, this.subjectCode, this.subjectName, this.tutorId, this.tutorName, this.slotId, this.slotLabel});
  

@override final  String? wardId;
@override final  String? wardName;
@override final  String? subjectCode;
@override final  String? subjectName;
@override final  String? tutorId;
@override final  String? tutorName;
@override final  String? slotId;
@override final  String? slotLabel;

/// Create a copy of DemoDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoDraftCopyWith<_DemoDraft> get copyWith => __$DemoDraftCopyWithImpl<_DemoDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoDraft&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.wardName, wardName) || other.wardName == wardName)&&(identical(other.subjectCode, subjectCode) || other.subjectCode == subjectCode)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.tutorId, tutorId) || other.tutorId == tutorId)&&(identical(other.tutorName, tutorName) || other.tutorName == tutorName)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.slotLabel, slotLabel) || other.slotLabel == slotLabel));
}


@override
int get hashCode => Object.hash(runtimeType,wardId,wardName,subjectCode,subjectName,tutorId,tutorName,slotId,slotLabel);

@override
String toString() {
  return 'DemoDraft(wardId: $wardId, wardName: $wardName, subjectCode: $subjectCode, subjectName: $subjectName, tutorId: $tutorId, tutorName: $tutorName, slotId: $slotId, slotLabel: $slotLabel)';
}


}

/// @nodoc
abstract mixin class _$DemoDraftCopyWith<$Res> implements $DemoDraftCopyWith<$Res> {
  factory _$DemoDraftCopyWith(_DemoDraft value, $Res Function(_DemoDraft) _then) = __$DemoDraftCopyWithImpl;
@override @useResult
$Res call({
 String? wardId, String? wardName, String? subjectCode, String? subjectName, String? tutorId, String? tutorName, String? slotId, String? slotLabel
});




}
/// @nodoc
class __$DemoDraftCopyWithImpl<$Res>
    implements _$DemoDraftCopyWith<$Res> {
  __$DemoDraftCopyWithImpl(this._self, this._then);

  final _DemoDraft _self;
  final $Res Function(_DemoDraft) _then;

/// Create a copy of DemoDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wardId = freezed,Object? wardName = freezed,Object? subjectCode = freezed,Object? subjectName = freezed,Object? tutorId = freezed,Object? tutorName = freezed,Object? slotId = freezed,Object? slotLabel = freezed,}) {
  return _then(_DemoDraft(
wardId: freezed == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as String?,wardName: freezed == wardName ? _self.wardName : wardName // ignore: cast_nullable_to_non_nullable
as String?,subjectCode: freezed == subjectCode ? _self.subjectCode : subjectCode // ignore: cast_nullable_to_non_nullable
as String?,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,tutorId: freezed == tutorId ? _self.tutorId : tutorId // ignore: cast_nullable_to_non_nullable
as String?,tutorName: freezed == tutorName ? _self.tutorName : tutorName // ignore: cast_nullable_to_non_nullable
as String?,slotId: freezed == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String?,slotLabel: freezed == slotLabel ? _self.slotLabel : slotLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
