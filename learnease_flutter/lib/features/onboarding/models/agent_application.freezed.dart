// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_application.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgentApplication {

 String? get academyName; String? get description; String? get phone; String? get email; List<String> get subjectCodes; String? get seatTier;
/// Create a copy of AgentApplication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentApplicationCopyWith<AgentApplication> get copyWith => _$AgentApplicationCopyWithImpl<AgentApplication>(this as AgentApplication, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgentApplication&&(identical(other.academyName, academyName) || other.academyName == academyName)&&(identical(other.description, description) || other.description == description)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.subjectCodes, subjectCodes)&&(identical(other.seatTier, seatTier) || other.seatTier == seatTier));
}


@override
int get hashCode => Object.hash(runtimeType,academyName,description,phone,email,const DeepCollectionEquality().hash(subjectCodes),seatTier);

@override
String toString() {
  return 'AgentApplication(academyName: $academyName, description: $description, phone: $phone, email: $email, subjectCodes: $subjectCodes, seatTier: $seatTier)';
}


}

/// @nodoc
abstract mixin class $AgentApplicationCopyWith<$Res>  {
  factory $AgentApplicationCopyWith(AgentApplication value, $Res Function(AgentApplication) _then) = _$AgentApplicationCopyWithImpl;
@useResult
$Res call({
 String? academyName, String? description, String? phone, String? email, List<String> subjectCodes, String? seatTier
});




}
/// @nodoc
class _$AgentApplicationCopyWithImpl<$Res>
    implements $AgentApplicationCopyWith<$Res> {
  _$AgentApplicationCopyWithImpl(this._self, this._then);

  final AgentApplication _self;
  final $Res Function(AgentApplication) _then;

/// Create a copy of AgentApplication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? academyName = freezed,Object? description = freezed,Object? phone = freezed,Object? email = freezed,Object? subjectCodes = null,Object? seatTier = freezed,}) {
  return _then(_self.copyWith(
academyName: freezed == academyName ? _self.academyName : academyName // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,subjectCodes: null == subjectCodes ? _self.subjectCodes : subjectCodes // ignore: cast_nullable_to_non_nullable
as List<String>,seatTier: freezed == seatTier ? _self.seatTier : seatTier // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgentApplication].
extension AgentApplicationPatterns on AgentApplication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgentApplication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgentApplication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgentApplication value)  $default,){
final _that = this;
switch (_that) {
case _AgentApplication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgentApplication value)?  $default,){
final _that = this;
switch (_that) {
case _AgentApplication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? academyName,  String? description,  String? phone,  String? email,  List<String> subjectCodes,  String? seatTier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgentApplication() when $default != null:
return $default(_that.academyName,_that.description,_that.phone,_that.email,_that.subjectCodes,_that.seatTier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? academyName,  String? description,  String? phone,  String? email,  List<String> subjectCodes,  String? seatTier)  $default,) {final _that = this;
switch (_that) {
case _AgentApplication():
return $default(_that.academyName,_that.description,_that.phone,_that.email,_that.subjectCodes,_that.seatTier);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? academyName,  String? description,  String? phone,  String? email,  List<String> subjectCodes,  String? seatTier)?  $default,) {final _that = this;
switch (_that) {
case _AgentApplication() when $default != null:
return $default(_that.academyName,_that.description,_that.phone,_that.email,_that.subjectCodes,_that.seatTier);case _:
  return null;

}
}

}

/// @nodoc


class _AgentApplication implements AgentApplication {
  const _AgentApplication({this.academyName, this.description, this.phone, this.email, final  List<String> subjectCodes = const [], this.seatTier}): _subjectCodes = subjectCodes;
  

@override final  String? academyName;
@override final  String? description;
@override final  String? phone;
@override final  String? email;
 final  List<String> _subjectCodes;
@override@JsonKey() List<String> get subjectCodes {
  if (_subjectCodes is EqualUnmodifiableListView) return _subjectCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjectCodes);
}

@override final  String? seatTier;

/// Create a copy of AgentApplication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentApplicationCopyWith<_AgentApplication> get copyWith => __$AgentApplicationCopyWithImpl<_AgentApplication>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgentApplication&&(identical(other.academyName, academyName) || other.academyName == academyName)&&(identical(other.description, description) || other.description == description)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other._subjectCodes, _subjectCodes)&&(identical(other.seatTier, seatTier) || other.seatTier == seatTier));
}


@override
int get hashCode => Object.hash(runtimeType,academyName,description,phone,email,const DeepCollectionEquality().hash(_subjectCodes),seatTier);

@override
String toString() {
  return 'AgentApplication(academyName: $academyName, description: $description, phone: $phone, email: $email, subjectCodes: $subjectCodes, seatTier: $seatTier)';
}


}

/// @nodoc
abstract mixin class _$AgentApplicationCopyWith<$Res> implements $AgentApplicationCopyWith<$Res> {
  factory _$AgentApplicationCopyWith(_AgentApplication value, $Res Function(_AgentApplication) _then) = __$AgentApplicationCopyWithImpl;
@override @useResult
$Res call({
 String? academyName, String? description, String? phone, String? email, List<String> subjectCodes, String? seatTier
});




}
/// @nodoc
class __$AgentApplicationCopyWithImpl<$Res>
    implements _$AgentApplicationCopyWith<$Res> {
  __$AgentApplicationCopyWithImpl(this._self, this._then);

  final _AgentApplication _self;
  final $Res Function(_AgentApplication) _then;

/// Create a copy of AgentApplication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? academyName = freezed,Object? description = freezed,Object? phone = freezed,Object? email = freezed,Object? subjectCodes = null,Object? seatTier = freezed,}) {
  return _then(_AgentApplication(
academyName: freezed == academyName ? _self.academyName : academyName // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,subjectCodes: null == subjectCodes ? _self._subjectCodes : subjectCodes // ignore: cast_nullable_to_non_nullable
as List<String>,seatTier: freezed == seatTier ? _self.seatTier : seatTier // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
