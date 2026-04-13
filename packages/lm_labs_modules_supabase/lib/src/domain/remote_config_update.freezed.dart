// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remote_config_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoteConfigUpdate {

 List<String> get updatedKeys;
/// Create a copy of RemoteConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoteConfigUpdateCopyWith<RemoteConfigUpdate> get copyWith => _$RemoteConfigUpdateCopyWithImpl<RemoteConfigUpdate>(this as RemoteConfigUpdate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteConfigUpdate&&const DeepCollectionEquality().equals(other.updatedKeys, updatedKeys));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(updatedKeys));

@override
String toString() {
  return 'RemoteConfigUpdate(updatedKeys: $updatedKeys)';
}


}

/// @nodoc
abstract mixin class $RemoteConfigUpdateCopyWith<$Res>  {
  factory $RemoteConfigUpdateCopyWith(RemoteConfigUpdate value, $Res Function(RemoteConfigUpdate) _then) = _$RemoteConfigUpdateCopyWithImpl;
@useResult
$Res call({
 List<String> updatedKeys
});




}
/// @nodoc
class _$RemoteConfigUpdateCopyWithImpl<$Res>
    implements $RemoteConfigUpdateCopyWith<$Res> {
  _$RemoteConfigUpdateCopyWithImpl(this._self, this._then);

  final RemoteConfigUpdate _self;
  final $Res Function(RemoteConfigUpdate) _then;

/// Create a copy of RemoteConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updatedKeys = null,}) {
  return _then(_self.copyWith(
updatedKeys: null == updatedKeys ? _self.updatedKeys : updatedKeys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RemoteConfigUpdate].
extension RemoteConfigUpdatePatterns on RemoteConfigUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemoteConfigUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoteConfigUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemoteConfigUpdate value)  $default,){
final _that = this;
switch (_that) {
case _RemoteConfigUpdate():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemoteConfigUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _RemoteConfigUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> updatedKeys)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoteConfigUpdate() when $default != null:
return $default(_that.updatedKeys);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> updatedKeys)  $default,) {final _that = this;
switch (_that) {
case _RemoteConfigUpdate():
return $default(_that.updatedKeys);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> updatedKeys)?  $default,) {final _that = this;
switch (_that) {
case _RemoteConfigUpdate() when $default != null:
return $default(_that.updatedKeys);case _:
  return null;

}
}

}

/// @nodoc


class _RemoteConfigUpdate implements RemoteConfigUpdate {
  const _RemoteConfigUpdate({required final  List<String> updatedKeys}): _updatedKeys = updatedKeys;
  

 final  List<String> _updatedKeys;
@override List<String> get updatedKeys {
  if (_updatedKeys is EqualUnmodifiableListView) return _updatedKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_updatedKeys);
}


/// Create a copy of RemoteConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteConfigUpdateCopyWith<_RemoteConfigUpdate> get copyWith => __$RemoteConfigUpdateCopyWithImpl<_RemoteConfigUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteConfigUpdate&&const DeepCollectionEquality().equals(other._updatedKeys, _updatedKeys));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_updatedKeys));

@override
String toString() {
  return 'RemoteConfigUpdate(updatedKeys: $updatedKeys)';
}


}

/// @nodoc
abstract mixin class _$RemoteConfigUpdateCopyWith<$Res> implements $RemoteConfigUpdateCopyWith<$Res> {
  factory _$RemoteConfigUpdateCopyWith(_RemoteConfigUpdate value, $Res Function(_RemoteConfigUpdate) _then) = __$RemoteConfigUpdateCopyWithImpl;
@override @useResult
$Res call({
 List<String> updatedKeys
});




}
/// @nodoc
class __$RemoteConfigUpdateCopyWithImpl<$Res>
    implements _$RemoteConfigUpdateCopyWith<$Res> {
  __$RemoteConfigUpdateCopyWithImpl(this._self, this._then);

  final _RemoteConfigUpdate _self;
  final $Res Function(_RemoteConfigUpdate) _then;

/// Create a copy of RemoteConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updatedKeys = null,}) {
  return _then(_RemoteConfigUpdate(
updatedKeys: null == updatedKeys ? _self._updatedKeys : updatedKeys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
