// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authentication_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthenticationProviderState {

 bool get loading; String? get error; String? get email; String? get password; LoginResult? get result; UserProfile? get profile;
/// Create a copy of AuthenticationProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthenticationProviderStateCopyWith<AuthenticationProviderState> get copyWith => _$AuthenticationProviderStateCopyWithImpl<AuthenticationProviderState>(this as AuthenticationProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.result, result) || other.result == result)&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,email,password,result,profile);

@override
String toString() {
  return 'AuthenticationProviderState(loading: $loading, error: $error, email: $email, password: $password, result: $result, profile: $profile)';
}


}

/// @nodoc
abstract mixin class $AuthenticationProviderStateCopyWith<$Res>  {
  factory $AuthenticationProviderStateCopyWith(AuthenticationProviderState value, $Res Function(AuthenticationProviderState) _then) = _$AuthenticationProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, String? email, String? password, LoginResult? result, UserProfile? profile
});




}
/// @nodoc
class _$AuthenticationProviderStateCopyWithImpl<$Res>
    implements $AuthenticationProviderStateCopyWith<$Res> {
  _$AuthenticationProviderStateCopyWithImpl(this._self, this._then);

  final AuthenticationProviderState _self;
  final $Res Function(AuthenticationProviderState) _then;

/// Create a copy of AuthenticationProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? email = freezed,Object? password = freezed,Object? result = freezed,Object? profile = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as LoginResult?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthenticationProviderState].
extension AuthenticationProviderStatePatterns on AuthenticationProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthenticationProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthenticationProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthenticationProviderState value)  $default,){
final _that = this;
switch (_that) {
case _AuthenticationProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthenticationProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthenticationProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  String? email,  String? password,  LoginResult? result,  UserProfile? profile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthenticationProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.email,_that.password,_that.result,_that.profile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  String? email,  String? password,  LoginResult? result,  UserProfile? profile)  $default,) {final _that = this;
switch (_that) {
case _AuthenticationProviderState():
return $default(_that.loading,_that.error,_that.email,_that.password,_that.result,_that.profile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  String? email,  String? password,  LoginResult? result,  UserProfile? profile)?  $default,) {final _that = this;
switch (_that) {
case _AuthenticationProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.email,_that.password,_that.result,_that.profile);case _:
  return null;

}
}

}

/// @nodoc


class _AuthenticationProviderState implements AuthenticationProviderState {
  const _AuthenticationProviderState({this.loading = false, this.error, this.email, this.password, this.result, this.profile});
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  String? email;
@override final  String? password;
@override final  LoginResult? result;
@override final  UserProfile? profile;

/// Create a copy of AuthenticationProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticationProviderStateCopyWith<_AuthenticationProviderState> get copyWith => __$AuthenticationProviderStateCopyWithImpl<_AuthenticationProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthenticationProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.result, result) || other.result == result)&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,email,password,result,profile);

@override
String toString() {
  return 'AuthenticationProviderState(loading: $loading, error: $error, email: $email, password: $password, result: $result, profile: $profile)';
}


}

/// @nodoc
abstract mixin class _$AuthenticationProviderStateCopyWith<$Res> implements $AuthenticationProviderStateCopyWith<$Res> {
  factory _$AuthenticationProviderStateCopyWith(_AuthenticationProviderState value, $Res Function(_AuthenticationProviderState) _then) = __$AuthenticationProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, String? email, String? password, LoginResult? result, UserProfile? profile
});




}
/// @nodoc
class __$AuthenticationProviderStateCopyWithImpl<$Res>
    implements _$AuthenticationProviderStateCopyWith<$Res> {
  __$AuthenticationProviderStateCopyWithImpl(this._self, this._then);

  final _AuthenticationProviderState _self;
  final $Res Function(_AuthenticationProviderState) _then;

/// Create a copy of AuthenticationProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? email = freezed,Object? password = freezed,Object? result = freezed,Object? profile = freezed,}) {
  return _then(_AuthenticationProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as LoginResult?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,
  ));
}


}

// dart format on
