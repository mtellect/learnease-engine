// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tutor_management_provider_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TutorManagementProviderState {

 bool get loading; String? get error; List<TutorApplication> get applications; List<TutorOffer> get offers; TutorEarningsSummary? get earnings; WithdrawalResult? get withdrawal;
/// Create a copy of TutorManagementProviderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorManagementProviderStateCopyWith<TutorManagementProviderState> get copyWith => _$TutorManagementProviderStateCopyWithImpl<TutorManagementProviderState>(this as TutorManagementProviderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorManagementProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.applications, applications)&&const DeepCollectionEquality().equals(other.offers, offers)&&(identical(other.earnings, earnings) || other.earnings == earnings)&&(identical(other.withdrawal, withdrawal) || other.withdrawal == withdrawal));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(applications),const DeepCollectionEquality().hash(offers),earnings,withdrawal);

@override
String toString() {
  return 'TutorManagementProviderState(loading: $loading, error: $error, applications: $applications, offers: $offers, earnings: $earnings, withdrawal: $withdrawal)';
}


}

/// @nodoc
abstract mixin class $TutorManagementProviderStateCopyWith<$Res>  {
  factory $TutorManagementProviderStateCopyWith(TutorManagementProviderState value, $Res Function(TutorManagementProviderState) _then) = _$TutorManagementProviderStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? error, List<TutorApplication> applications, List<TutorOffer> offers, TutorEarningsSummary? earnings, WithdrawalResult? withdrawal
});




}
/// @nodoc
class _$TutorManagementProviderStateCopyWithImpl<$Res>
    implements $TutorManagementProviderStateCopyWith<$Res> {
  _$TutorManagementProviderStateCopyWithImpl(this._self, this._then);

  final TutorManagementProviderState _self;
  final $Res Function(TutorManagementProviderState) _then;

/// Create a copy of TutorManagementProviderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? error = freezed,Object? applications = null,Object? offers = null,Object? earnings = freezed,Object? withdrawal = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,applications: null == applications ? _self.applications : applications // ignore: cast_nullable_to_non_nullable
as List<TutorApplication>,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<TutorOffer>,earnings: freezed == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as TutorEarningsSummary?,withdrawal: freezed == withdrawal ? _self.withdrawal : withdrawal // ignore: cast_nullable_to_non_nullable
as WithdrawalResult?,
  ));
}

}


/// Adds pattern-matching-related methods to [TutorManagementProviderState].
extension TutorManagementProviderStatePatterns on TutorManagementProviderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorManagementProviderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorManagementProviderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorManagementProviderState value)  $default,){
final _that = this;
switch (_that) {
case _TutorManagementProviderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorManagementProviderState value)?  $default,){
final _that = this;
switch (_that) {
case _TutorManagementProviderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<TutorApplication> applications,  List<TutorOffer> offers,  TutorEarningsSummary? earnings,  WithdrawalResult? withdrawal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorManagementProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.applications,_that.offers,_that.earnings,_that.withdrawal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? error,  List<TutorApplication> applications,  List<TutorOffer> offers,  TutorEarningsSummary? earnings,  WithdrawalResult? withdrawal)  $default,) {final _that = this;
switch (_that) {
case _TutorManagementProviderState():
return $default(_that.loading,_that.error,_that.applications,_that.offers,_that.earnings,_that.withdrawal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? error,  List<TutorApplication> applications,  List<TutorOffer> offers,  TutorEarningsSummary? earnings,  WithdrawalResult? withdrawal)?  $default,) {final _that = this;
switch (_that) {
case _TutorManagementProviderState() when $default != null:
return $default(_that.loading,_that.error,_that.applications,_that.offers,_that.earnings,_that.withdrawal);case _:
  return null;

}
}

}

/// @nodoc


class _TutorManagementProviderState implements TutorManagementProviderState {
  const _TutorManagementProviderState({this.loading = false, this.error, final  List<TutorApplication> applications = const [], final  List<TutorOffer> offers = const [], this.earnings, this.withdrawal}): _applications = applications,_offers = offers;
  

@override@JsonKey() final  bool loading;
@override final  String? error;
 final  List<TutorApplication> _applications;
@override@JsonKey() List<TutorApplication> get applications {
  if (_applications is EqualUnmodifiableListView) return _applications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_applications);
}

 final  List<TutorOffer> _offers;
@override@JsonKey() List<TutorOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}

@override final  TutorEarningsSummary? earnings;
@override final  WithdrawalResult? withdrawal;

/// Create a copy of TutorManagementProviderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorManagementProviderStateCopyWith<_TutorManagementProviderState> get copyWith => __$TutorManagementProviderStateCopyWithImpl<_TutorManagementProviderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorManagementProviderState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._applications, _applications)&&const DeepCollectionEquality().equals(other._offers, _offers)&&(identical(other.earnings, earnings) || other.earnings == earnings)&&(identical(other.withdrawal, withdrawal) || other.withdrawal == withdrawal));
}


@override
int get hashCode => Object.hash(runtimeType,loading,error,const DeepCollectionEquality().hash(_applications),const DeepCollectionEquality().hash(_offers),earnings,withdrawal);

@override
String toString() {
  return 'TutorManagementProviderState(loading: $loading, error: $error, applications: $applications, offers: $offers, earnings: $earnings, withdrawal: $withdrawal)';
}


}

/// @nodoc
abstract mixin class _$TutorManagementProviderStateCopyWith<$Res> implements $TutorManagementProviderStateCopyWith<$Res> {
  factory _$TutorManagementProviderStateCopyWith(_TutorManagementProviderState value, $Res Function(_TutorManagementProviderState) _then) = __$TutorManagementProviderStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? error, List<TutorApplication> applications, List<TutorOffer> offers, TutorEarningsSummary? earnings, WithdrawalResult? withdrawal
});




}
/// @nodoc
class __$TutorManagementProviderStateCopyWithImpl<$Res>
    implements _$TutorManagementProviderStateCopyWith<$Res> {
  __$TutorManagementProviderStateCopyWithImpl(this._self, this._then);

  final _TutorManagementProviderState _self;
  final $Res Function(_TutorManagementProviderState) _then;

/// Create a copy of TutorManagementProviderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? error = freezed,Object? applications = null,Object? offers = null,Object? earnings = freezed,Object? withdrawal = freezed,}) {
  return _then(_TutorManagementProviderState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,applications: null == applications ? _self._applications : applications // ignore: cast_nullable_to_non_nullable
as List<TutorApplication>,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<TutorOffer>,earnings: freezed == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as TutorEarningsSummary?,withdrawal: freezed == withdrawal ? _self.withdrawal : withdrawal // ignore: cast_nullable_to_non_nullable
as WithdrawalResult?,
  ));
}


}

// dart format on
