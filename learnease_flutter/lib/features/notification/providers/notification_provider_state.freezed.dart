// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationProviderState {

 bool get loading; String? get error; NotificationPreference? get preferences; List<NotificationLogEntry> get recent;
/// Create a copy of NotificationProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationProviderStateCopyWith<NotificationProviderState> get copyWith => _$NotificationProviderStateCopyWithImpl<NotificationProviderState>(this as NotificationProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&const DeepCollectionEquality().equals(other.recent, recent));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,preferences,const DeepCollectionEquality().hash(recent));

@override
String toString() {
  return 'NotificationProviderState(loading: $loading, error: $error, preferences: $preferences, recent: $recent)';
}


}

/// @nodoc
abstract mixin class $NotificationProviderStateCopyWith<$Res>  {
  factory $NotificationProviderStateCopyWith(NotificationProviderState value, $Res Function(NotificationProviderState) _then) = _$NotificationProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, NotificationPreference? preferences, List<NotificationLogEntry> recent
});




}
/// @nodoc
class _$NotificationProviderStateCopyWithImpl<$Res>
    implements $NotificationProviderStateCopyWith<$Res> {
  _$NotificationProviderStateCopyWithImpl(this._self, this._then);

  final NotificationProviderState _self;
  final $Res Function(NotificationProviderState) _then;

/// Create a copy of NotificationProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? preferences = freezed,Object? recent = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as NotificationPreference?,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<NotificationLogEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationProviderState].
extension NotificationProviderStatePatterns on NotificationProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationProviderState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  NotificationPreference? preferences,  List<NotificationLogEntry> recent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.preferences,_that.recent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  NotificationPreference? preferences,  List<NotificationLogEntry> recent)  $default,) {final _that = this;
switch (_that) {
case _NotificationProviderState():
return $default(_that.loading,_that.error,_that.preferences,_that.recent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  NotificationPreference? preferences,  List<NotificationLogEntry> recent)?  $default,) {final _that = this;
switch (_that) {
case _NotificationProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.preferences,_that.recent);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationProviderState implements NotificationProviderState {
  const _NotificationProviderState({this.loading = false, this.error, this.preferences, final  List<NotificationLogEntry> recent = const []}): _recent = recent;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  NotificationPreference? preferences;
 final  List<NotificationLogEntry> _recent;
@override@JsonKey() List<NotificationLogEntry> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}


/// Create a copy of NotificationProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationProviderStateCopyWith<_NotificationProviderState> get copyWith => __$NotificationProviderStateCopyWithImpl<_NotificationProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&const DeepCollectionEquality().equals(other._recent, _recent));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,preferences,const DeepCollectionEquality().hash(_recent));

@override
String toString() {
  return 'NotificationProviderState(loading: $loading, error: $error, preferences: $preferences, recent: $recent)';
}


}

/// @nodoc
abstract mixin class _$NotificationProviderStateCopyWith<$Res> implements $NotificationProviderStateCopyWith<$Res> {
  factory _$NotificationProviderStateCopyWith(_NotificationProviderState value, $Res Function(_NotificationProviderState) _then) = __$NotificationProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, NotificationPreference? preferences, List<NotificationLogEntry> recent
});




}
/// @nodoc
class __$NotificationProviderStateCopyWithImpl<$Res>
    implements _$NotificationProviderStateCopyWith<$Res> {
  __$NotificationProviderStateCopyWithImpl(this._self, this._then);

  final _NotificationProviderState _self;
  final $Res Function(_NotificationProviderState) _then;

/// Create a copy of NotificationProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? preferences = freezed,Object? recent = null,}) {
  return _then(_NotificationProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as NotificationPreference?,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<NotificationLogEntry>,
  ));
}


}

// dart format on
