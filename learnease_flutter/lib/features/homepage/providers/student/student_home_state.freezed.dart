// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudentHomeState {

 bool get loading; String? get error; List<ClassSession> get sessions; List<TakeHome> get takeHomes;
/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeStateCopyWith<StudentHomeState> get copyWith => _$StudentHomeStateCopyWithImpl<StudentHomeState>(this as StudentHomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&const DeepCollectionEquality().equals(other.takeHomes, takeHomes));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(sessions),const DeepCollectionEquality().hash(takeHomes));

@override
String toString() {
  return 'StudentHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes)';
}


}

/// @nodoc
abstract mixin class $StudentHomeStateCopyWith<$Res>  {
  factory $StudentHomeStateCopyWith(StudentHomeState value, $Res Function(StudentHomeState) _then) = _$StudentHomeStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes
});




}
/// @nodoc
class _$StudentHomeStateCopyWithImpl<$Res>
    implements $StudentHomeStateCopyWith<$Res> {
  _$StudentHomeStateCopyWithImpl(this._self, this._then);

  final StudentHomeState _self;
  final $Res Function(StudentHomeState) _then;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self.takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentHomeState].
extension StudentHomeStatePatterns on StudentHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentHomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentHomeState value)  $default,){
final _that = this;
switch (_that) {
case _StudentHomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentHomeState value)?  $default,){
final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes)  $default,) {final _that = this;
switch (_that) {
case _StudentHomeState():
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes)?  $default,) {final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes);case _:
  return null;

}
}

}

/// @nodoc


class _StudentHomeState implements StudentHomeState {
  const _StudentHomeState({this.loading = false, this.error, final  List<ClassSession> sessions = const [], final  List<TakeHome> takeHomes = const []}): _sessions = sessions,_takeHomes = takeHomes;
  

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


/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentHomeStateCopyWith<_StudentHomeState> get copyWith => __$StudentHomeStateCopyWithImpl<_StudentHomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&const DeepCollectionEquality().equals(other._takeHomes, _takeHomes));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_takeHomes));

@override
String toString() {
  return 'StudentHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes)';
}


}

/// @nodoc
abstract mixin class _$StudentHomeStateCopyWith<$Res> implements $StudentHomeStateCopyWith<$Res> {
  factory _$StudentHomeStateCopyWith(_StudentHomeState value, $Res Function(_StudentHomeState) _then) = __$StudentHomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes
});




}
/// @nodoc
class __$StudentHomeStateCopyWithImpl<$Res>
    implements _$StudentHomeStateCopyWith<$Res> {
  __$StudentHomeStateCopyWithImpl(this._self, this._then);

  final _StudentHomeState _self;
  final $Res Function(_StudentHomeState) _then;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,}) {
  return _then(_StudentHomeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self._takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,
  ));
}


}

// dart format on
