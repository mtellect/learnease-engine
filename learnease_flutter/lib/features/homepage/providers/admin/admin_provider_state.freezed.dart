// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminProviderState {

 bool get loading; String? get error; PlatformSettings? get settings; List<ManagedUser> get users; List<AuditLogEntry> get audit; List<TutorApplication> get queue; List<SubAgentGrant> get grants;
/// Create a copy of AdminProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminProviderStateCopyWith<AdminProviderState> get copyWith => _$AdminProviderStateCopyWithImpl<AdminProviderState>(this as AdminProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.users, users)&&const DeepCollectionEquality().equals(other.audit, audit)&&const DeepCollectionEquality().equals(other.queue, queue)&&const DeepCollectionEquality().equals(other.grants, grants));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,settings,const DeepCollectionEquality().hash(users),const DeepCollectionEquality().hash(audit),const DeepCollectionEquality().hash(queue),const DeepCollectionEquality().hash(grants));

@override
String toString() {
  return 'AdminProviderState(loading: $loading, error: $error, settings: $settings, users: $users, audit: $audit, queue: $queue, grants: $grants)';
}


}

/// @nodoc
abstract mixin class $AdminProviderStateCopyWith<$Res>  {
  factory $AdminProviderStateCopyWith(AdminProviderState value, $Res Function(AdminProviderState) _then) = _$AdminProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, PlatformSettings? settings, List<ManagedUser> users, List<AuditLogEntry> audit, List<TutorApplication> queue, List<SubAgentGrant> grants
});




}
/// @nodoc
class _$AdminProviderStateCopyWithImpl<$Res>
    implements $AdminProviderStateCopyWith<$Res> {
  _$AdminProviderStateCopyWithImpl(this._self, this._then);

  final AdminProviderState _self;
  final $Res Function(AdminProviderState) _then;

/// Create a copy of AdminProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? settings = freezed,Object? users = null,Object? audit = null,Object? queue = null,Object? grants = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as PlatformSettings?,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<ManagedUser>,audit: null == audit ? _self.audit : audit // ignore: cast_nullable_to_non_nullable
as List<AuditLogEntry>,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<TutorApplication>,grants: null == grants ? _self.grants : grants // ignore: cast_nullable_to_non_nullable
as List<SubAgentGrant>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminProviderState].
extension AdminProviderStatePatterns on AdminProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminProviderState value)  $default,){
final _that = this;
switch (_that) {
case _AdminProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  PlatformSettings? settings,  List<ManagedUser> users,  List<AuditLogEntry> audit,  List<TutorApplication> queue,  List<SubAgentGrant> grants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.settings,_that.users,_that.audit,_that.queue,_that.grants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  PlatformSettings? settings,  List<ManagedUser> users,  List<AuditLogEntry> audit,  List<TutorApplication> queue,  List<SubAgentGrant> grants)  $default,) {final _that = this;
switch (_that) {
case _AdminProviderState():
return $default(_that.loading,_that.error,_that.settings,_that.users,_that.audit,_that.queue,_that.grants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  PlatformSettings? settings,  List<ManagedUser> users,  List<AuditLogEntry> audit,  List<TutorApplication> queue,  List<SubAgentGrant> grants)?  $default,) {final _that = this;
switch (_that) {
case _AdminProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.settings,_that.users,_that.audit,_that.queue,_that.grants);case _:
  return null;

}
}

}

/// @nodoc


class _AdminProviderState implements AdminProviderState {
  const _AdminProviderState({this.loading = false, this.error, this.settings, final  List<ManagedUser> users = const [], final  List<AuditLogEntry> audit = const [], final  List<TutorApplication> queue = const [], final  List<SubAgentGrant> grants = const []}): _users = users,_audit = audit,_queue = queue,_grants = grants;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
@override final  PlatformSettings? settings;
 final  List<ManagedUser> _users;
@override@JsonKey() List<ManagedUser> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

 final  List<AuditLogEntry> _audit;
@override@JsonKey() List<AuditLogEntry> get audit {
  if (_audit is EqualUnmodifiableListView) return _audit;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audit);
}

 final  List<TutorApplication> _queue;
@override@JsonKey() List<TutorApplication> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

 final  List<SubAgentGrant> _grants;
@override@JsonKey() List<SubAgentGrant> get grants {
  if (_grants is EqualUnmodifiableListView) return _grants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_grants);
}


/// Create a copy of AdminProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminProviderStateCopyWith<_AdminProviderState> get copyWith => __$AdminProviderStateCopyWithImpl<_AdminProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other._users, _users)&&const DeepCollectionEquality().equals(other._audit, _audit)&&const DeepCollectionEquality().equals(other._queue, _queue)&&const DeepCollectionEquality().equals(other._grants, _grants));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,settings,const DeepCollectionEquality().hash(_users),const DeepCollectionEquality().hash(_audit),const DeepCollectionEquality().hash(_queue),const DeepCollectionEquality().hash(_grants));

@override
String toString() {
  return 'AdminProviderState(loading: $loading, error: $error, settings: $settings, users: $users, audit: $audit, queue: $queue, grants: $grants)';
}


}

/// @nodoc
abstract mixin class _$AdminProviderStateCopyWith<$Res> implements $AdminProviderStateCopyWith<$Res> {
  factory _$AdminProviderStateCopyWith(_AdminProviderState value, $Res Function(_AdminProviderState) _then) = __$AdminProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, PlatformSettings? settings, List<ManagedUser> users, List<AuditLogEntry> audit, List<TutorApplication> queue, List<SubAgentGrant> grants
});




}
/// @nodoc
class __$AdminProviderStateCopyWithImpl<$Res>
    implements _$AdminProviderStateCopyWith<$Res> {
  __$AdminProviderStateCopyWithImpl(this._self, this._then);

  final _AdminProviderState _self;
  final $Res Function(_AdminProviderState) _then;

/// Create a copy of AdminProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? settings = freezed,Object? users = null,Object? audit = null,Object? queue = null,Object? grants = null,}) {
  return _then(_AdminProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as PlatformSettings?,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<ManagedUser>,audit: null == audit ? _self._audit : audit // ignore: cast_nullable_to_non_nullable
as List<AuditLogEntry>,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<TutorApplication>,grants: null == grants ? _self._grants : grants // ignore: cast_nullable_to_non_nullable
as List<SubAgentGrant>,
  ));
}


}

// dart format on
