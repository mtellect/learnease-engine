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

 bool get loading; String? get error; List<ClassSession> get sessions; List<TakeHome> get takeHomes; List<CourseSummary> get courses; TakeHomeCounts? get takeHomeCounts; bool get coursesHasMore; bool get takeHomesHasMore; bool get sessionsHasMore;
/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentHomeStateCopyWith<StudentHomeState> get copyWith => _$StudentHomeStateCopyWithImpl<StudentHomeState>(this as StudentHomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&const DeepCollectionEquality().equals(other.takeHomes, takeHomes)&&const DeepCollectionEquality().equals(other.courses, courses)&&(identical(other.takeHomeCounts, takeHomeCounts) || other.takeHomeCounts == takeHomeCounts)&&(identical(other.coursesHasMore, coursesHasMore) || other.coursesHasMore == coursesHasMore)&&(identical(other.takeHomesHasMore, takeHomesHasMore) || other.takeHomesHasMore == takeHomesHasMore)&&(identical(other.sessionsHasMore, sessionsHasMore) || other.sessionsHasMore == sessionsHasMore));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(sessions),const DeepCollectionEquality().hash(takeHomes),const DeepCollectionEquality().hash(courses),takeHomeCounts,coursesHasMore,takeHomesHasMore,sessionsHasMore);

@override
String toString() {
  return 'StudentHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes, courses: $courses, takeHomeCounts: $takeHomeCounts, coursesHasMore: $coursesHasMore, takeHomesHasMore: $takeHomesHasMore, sessionsHasMore: $sessionsHasMore)';
}


}

/// @nodoc
abstract mixin class $StudentHomeStateCopyWith<$Res>  {
  factory $StudentHomeStateCopyWith(StudentHomeState value, $Res Function(StudentHomeState) _then) = _$StudentHomeStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes, List<CourseSummary> courses, TakeHomeCounts? takeHomeCounts, bool coursesHasMore, bool takeHomesHasMore, bool sessionsHasMore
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
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,Object? courses = null,Object? takeHomeCounts = freezed,Object? coursesHasMore = null,Object? takeHomesHasMore = null,Object? sessionsHasMore = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self.takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,courses: null == courses ? _self.courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseSummary>,takeHomeCounts: freezed == takeHomeCounts ? _self.takeHomeCounts : takeHomeCounts // ignore: cast_nullable_to_non_nullable
as TakeHomeCounts?,coursesHasMore: null == coursesHasMore ? _self.coursesHasMore : coursesHasMore // ignore: cast_nullable_to_non_nullable
as bool,takeHomesHasMore: null == takeHomesHasMore ? _self.takeHomesHasMore : takeHomesHasMore // ignore: cast_nullable_to_non_nullable
as bool,sessionsHasMore: null == sessionsHasMore ? _self.sessionsHasMore : sessionsHasMore // ignore: cast_nullable_to_non_nullable
as bool,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<CourseSummary> courses,  TakeHomeCounts? takeHomeCounts,  bool coursesHasMore,  bool takeHomesHasMore,  bool sessionsHasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.courses,_that.takeHomeCounts,_that.coursesHasMore,_that.takeHomesHasMore,_that.sessionsHasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<CourseSummary> courses,  TakeHomeCounts? takeHomeCounts,  bool coursesHasMore,  bool takeHomesHasMore,  bool sessionsHasMore)  $default,) {final _that = this;
switch (_that) {
case _StudentHomeState():
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.courses,_that.takeHomeCounts,_that.coursesHasMore,_that.takeHomesHasMore,_that.sessionsHasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<ClassSession> sessions,  List<TakeHome> takeHomes,  List<CourseSummary> courses,  TakeHomeCounts? takeHomeCounts,  bool coursesHasMore,  bool takeHomesHasMore,  bool sessionsHasMore)?  $default,) {final _that = this;
switch (_that) {
case _StudentHomeState() when $default != null:
return $default(_that.loading,_that.error,_that.sessions,_that.takeHomes,_that.courses,_that.takeHomeCounts,_that.coursesHasMore,_that.takeHomesHasMore,_that.sessionsHasMore);case _:
  return null;

}
}

}

/// @nodoc


class _StudentHomeState implements StudentHomeState {
  const _StudentHomeState({this.loading = false, this.error, final  List<ClassSession> sessions = const [], final  List<TakeHome> takeHomes = const [], final  List<CourseSummary> courses = const [], this.takeHomeCounts, this.coursesHasMore = false, this.takeHomesHasMore = false, this.sessionsHasMore = false}): _sessions = sessions,_takeHomes = takeHomes,_courses = courses;
  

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

 final  List<CourseSummary> _courses;
@override@JsonKey() List<CourseSummary> get courses {
  if (_courses is EqualUnmodifiableListView) return _courses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_courses);
}

@override final  TakeHomeCounts? takeHomeCounts;
@override@JsonKey() final  bool coursesHasMore;
@override@JsonKey() final  bool takeHomesHasMore;
@override@JsonKey() final  bool sessionsHasMore;

/// Create a copy of StudentHomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentHomeStateCopyWith<_StudentHomeState> get copyWith => __$StudentHomeStateCopyWithImpl<_StudentHomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentHomeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&const DeepCollectionEquality().equals(other._takeHomes, _takeHomes)&&const DeepCollectionEquality().equals(other._courses, _courses)&&(identical(other.takeHomeCounts, takeHomeCounts) || other.takeHomeCounts == takeHomeCounts)&&(identical(other.coursesHasMore, coursesHasMore) || other.coursesHasMore == coursesHasMore)&&(identical(other.takeHomesHasMore, takeHomesHasMore) || other.takeHomesHasMore == takeHomesHasMore)&&(identical(other.sessionsHasMore, sessionsHasMore) || other.sessionsHasMore == sessionsHasMore));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_takeHomes),const DeepCollectionEquality().hash(_courses),takeHomeCounts,coursesHasMore,takeHomesHasMore,sessionsHasMore);

@override
String toString() {
  return 'StudentHomeState(loading: $loading, error: $error, sessions: $sessions, takeHomes: $takeHomes, courses: $courses, takeHomeCounts: $takeHomeCounts, coursesHasMore: $coursesHasMore, takeHomesHasMore: $takeHomesHasMore, sessionsHasMore: $sessionsHasMore)';
}


}

/// @nodoc
abstract mixin class _$StudentHomeStateCopyWith<$Res> implements $StudentHomeStateCopyWith<$Res> {
  factory _$StudentHomeStateCopyWith(_StudentHomeState value, $Res Function(_StudentHomeState) _then) = __$StudentHomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<ClassSession> sessions, List<TakeHome> takeHomes, List<CourseSummary> courses, TakeHomeCounts? takeHomeCounts, bool coursesHasMore, bool takeHomesHasMore, bool sessionsHasMore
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
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? sessions = null,Object? takeHomes = null,Object? courses = null,Object? takeHomeCounts = freezed,Object? coursesHasMore = null,Object? takeHomesHasMore = null,Object? sessionsHasMore = null,}) {
  return _then(_StudentHomeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ClassSession>,takeHomes: null == takeHomes ? _self._takeHomes : takeHomes // ignore: cast_nullable_to_non_nullable
as List<TakeHome>,courses: null == courses ? _self._courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseSummary>,takeHomeCounts: freezed == takeHomeCounts ? _self.takeHomeCounts : takeHomeCounts // ignore: cast_nullable_to_non_nullable
as TakeHomeCounts?,coursesHasMore: null == coursesHasMore ? _self.coursesHasMore : coursesHasMore // ignore: cast_nullable_to_non_nullable
as bool,takeHomesHasMore: null == takeHomesHasMore ? _self.takeHomesHasMore : takeHomesHasMore // ignore: cast_nullable_to_non_nullable
as bool,sessionsHasMore: null == sessionsHasMore ? _self.sessionsHasMore : sessionsHasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
