// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tutor_home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TutorHomeState {

 bool get loading; String? get error; List<ClassSession> get sessions; List<TakeHome> get takeHomes; List<TutorStudent> get students; Wallet? get wallet;
/// Create a copy of TutorHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorHomeStateCopyWith<TutorHomeState> get copyWith => _$TutorHomeStateCopyWithImpl<TutorHomeState>(this as TutorHomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&const DeepCollectionEquality().equals(other.takeHomes, takeHomes)&&const DeepCollectionEquality().equals(other.students, students)&&(identical(other.wallet, wallet) || other.wallet == wallet));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(sessions),const DeepCollectionEquality().hash(takeHomes),const DeepCollectionEquality().hash(students),wallet);

@override
String toString() {
  return 'TutorHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes, students: $students, wallet: $wallet)';
}


}

/// @nodoc
abstract mixin class $TutorHomeStateCopyWith<$Res>  {
  factory $TutorHomeStateCopyWith(TutorHomeState value, $Res Function(TutorHomeState) _then) = _$TutorHomeStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes, List<TutorStudent> students, Wallet? wallet
});




}
/// @nodoc
class _$TutorHomeStateCopyWithImpl<$Res>
    implements $TutorHomeStateCopyWith<$Res> {
  _$TutorHomeStateCopyWithImpl(this._self, this._then);

  final TutorHomeState _self;
  final $Res Function(TutorHomeState) _then;

/// Create a copy of TutorHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,Object? students = null,Object? wallet = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self.takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<TutorStudent>,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet?,
  ));
}

}


/// Adds pattern-matching-related methods to [TutorHomeState].
extension TutorHomeStatePatterns on TutorHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorHomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorHomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorHomeState value)  $default,){
final _that = this;
switch (_that) {
case _TutorHomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorHomeState value)?  $default,){
final _that = this;
switch (_that) {
case _TutorHomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<TutorStudent> students,  Wallet? wallet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.students,_that.wallet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<TutorStudent> students,  Wallet? wallet)  $default,) {final _that = this;
switch (_that) {
case _TutorHomeState():
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.students,_that.wallet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<TutorStudent> students,  Wallet? wallet)?  $default,) {final _that = this;
switch (_that) {
case _TutorHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.students,_that.wallet);case _:
  return null;

}
}

}

/// @nodoc


class _TutorHomeState implements TutorHomeState {
  const _TutorHomeState({this.loading = false, this.error, final  List<ClassSession> sessions = const [], final  List<TakeHome> takeHomes = const [], final  List<TutorStudent> students = const [], this.wallet}): _sessions = sessions,_takeHomes = takeHomes,_students = students;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<ClassSession> _sessions;
@override@JsonKey() List<ClassSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

 final  List<TakeHome> _takeHomes;
@override@JsonKey() List<TakeHome> get takeHomes {
  if (_takeHomes is EqualUnmodifiableListView) return _takeHomes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_takeHomes);
}

 final  List<TutorStudent> _students;
@override@JsonKey() List<TutorStudent> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}

@override final  Wallet? wallet;

/// Create a copy of TutorHomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorHomeStateCopyWith<_TutorHomeState> get copyWith => __$TutorHomeStateCopyWithImpl<_TutorHomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&const DeepCollectionEquality().equals(other._takeHomes, _takeHomes)&&const DeepCollectionEquality().equals(other._students, _students)&&(identical(other.wallet, wallet) || other.wallet == wallet));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_takeHomes),const DeepCollectionEquality().hash(_students),wallet);

@override
String toString() {
  return 'TutorHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes, students: $students, wallet: $wallet)';
}


}

/// @nodoc
abstract mixin class _$TutorHomeStateCopyWith<$Res> implements $TutorHomeStateCopyWith<$Res> {
  factory _$TutorHomeStateCopyWith(_TutorHomeState value, $Res Function(_TutorHomeState) _then) = __$TutorHomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes, List<TutorStudent> students, Wallet? wallet
});




}
/// @nodoc
class __$TutorHomeStateCopyWithImpl<$Res>
    implements _$TutorHomeStateCopyWith<$Res> {
  __$TutorHomeStateCopyWithImpl(this._self, this._then);

  final _TutorHomeState _self;
  final $Res Function(_TutorHomeState) _then;

/// Create a copy of TutorHomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,Object? students = null,Object? wallet = freezed,}) {
  return _then(_TutorHomeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self._takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<TutorStudent>,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet?,
  ));
}


}

// dart format on
