// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgentHomeState {

 bool get loading; String? get error; String? get search; List<TutorStudent> get tutors;
/// Create a copy of AgentHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentHomeStateCopyWith<AgentHomeState> get copyWith => _$AgentHomeStateCopyWithImpl<AgentHomeState>(this as AgentHomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.tutors, tutors));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,search,const DeepCollectionEquality().hash(tutors));

@override
String toString() {
  return 'AgentHomeState(loading: $loading, error: $error, search: $search, tutors: $tutors)';
}


}

/// @nodoc
abstract mixin class $AgentHomeStateCopyWith<$Res>  {
  factory $AgentHomeStateCopyWith(AgentHomeState value, $Res Function(AgentHomeState) _then) = _$AgentHomeStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, String? search, List<TutorStudent> tutors
});




}
/// @nodoc
class _$AgentHomeStateCopyWithImpl<$Res>
    implements $AgentHomeStateCopyWith<$Res> {
  _$AgentHomeStateCopyWithImpl(this._self, this._then);

  final AgentHomeState _self;
  final $Res Function(AgentHomeState) _then;

/// Create a copy of AgentHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? search = freezed,Object? tutors = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,tutors: null == tutors ? _self.tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<TutorStudent>,
  ));
}

}


/// Adds pattern-matching-related methods to [AgentHomeState].
extension AgentHomeStatePatterns on AgentHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgentHomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgentHomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgentHomeState value)  $default,){
final _that = this;
switch (_that) {
case _AgentHomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgentHomeState value)?  $default,){
final _that = this;
switch (_that) {
case _AgentHomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  String? search,  List<TutorStudent> tutors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.search,_that.tutors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  String? search,  List<TutorStudent> tutors)  $default,) {final _that = this;
switch (_that) {
case _AgentHomeState():
return $default(_that.loading,_that.error,_that.search,_that.tutors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  String? search,  List<TutorStudent> tutors)?  $default,) {final _that = this;
switch (_that) {
case _AgentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.search,_that.tutors);case _:
  return null;

}
}

}

/// @nodoc


class _AgentHomeState implements AgentHomeState {
  const _AgentHomeState({this.loading = false, this.error, this.search, final  List<TutorStudent> tutors = const []}): _tutors = tutors;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  String? search;
 final  List<TutorStudent> _tutors;
@override@JsonKey() List<TutorStudent> get tutors {
  if (_tutors is EqualUnmodifiableListView) return _tutors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tutors);
}


/// Create a copy of AgentHomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentHomeStateCopyWith<_AgentHomeState> get copyWith => __$AgentHomeStateCopyWithImpl<_AgentHomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other._tutors, _tutors));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,search,const DeepCollectionEquality().hash(_tutors));

@override
String toString() {
  return 'AgentHomeState(loading: $loading, error: $error, search: $search, tutors: $tutors)';
}


}

/// @nodoc
abstract mixin class _$AgentHomeStateCopyWith<$Res> implements $AgentHomeStateCopyWith<$Res> {
  factory _$AgentHomeStateCopyWith(_AgentHomeState value, $Res Function(_AgentHomeState) _then) = __$AgentHomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, String? search, List<TutorStudent> tutors
});




}
/// @nodoc
class __$AgentHomeStateCopyWithImpl<$Res>
    implements _$AgentHomeStateCopyWith<$Res> {
  __$AgentHomeStateCopyWithImpl(this._self, this._then);

  final _AgentHomeState _self;
  final $Res Function(_AgentHomeState) _then;

/// Create a copy of AgentHomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? search = freezed,Object? tutors = null,}) {
  return _then(_AgentHomeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,tutors: null == tutors ? _self._tutors : tutors // ignore: cast_nullable_to_non_nullable
as List<TutorStudent>,
  ));
}


}

// dart format on
