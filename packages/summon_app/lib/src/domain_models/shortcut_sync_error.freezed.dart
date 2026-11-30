// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shortcut_sync_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortcutSyncError {

 int get shortcutId;
/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutSyncErrorCopyWith<ShortcutSyncError> get copyWith => _$ShortcutSyncErrorCopyWithImpl<ShortcutSyncError>(this as ShortcutSyncError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortcutSyncError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutSyncError&&(identical(other.shortcutId, _this.shortcutId) || other.shortcutId == _this.shortcutId));
}


@override
int get hashCode {
  final _this = this as ShortcutSyncError;
  return Object.hash(runtimeType,_this.shortcutId);
}

@override
String toString() {
  final _this = this as ShortcutSyncError;
  return 'ShortcutSyncError(shortcutId: ${_this.shortcutId})';
}


}

/// @nodoc
abstract mixin class $ShortcutSyncErrorCopyWith<$Res>  {
  factory $ShortcutSyncErrorCopyWith(ShortcutSyncError value, $Res Function(ShortcutSyncError) _then) = _$ShortcutSyncErrorCopyWithImpl;
@useResult
$Res call({
 int shortcutId
});




}
/// @nodoc
class _$ShortcutSyncErrorCopyWithImpl<$Res>
    implements $ShortcutSyncErrorCopyWith<$Res> {
  _$ShortcutSyncErrorCopyWithImpl(this._self, this._then);

  final ShortcutSyncError _self;
  final $Res Function(ShortcutSyncError) _then;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shortcutId = null,}) {
  return _then(_self.copyWith(
shortcutId: null == shortcutId ? _self.shortcutId : shortcutId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortcutSyncError].
extension ShortcutSyncErrorPatterns on ShortcutSyncError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UnknownKey value)?  unknownKey,TResult Function( _AlreadyTaken value)?  alreadyTaken,TResult Function( _System value)?  system,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnknownKey() when unknownKey != null:
return unknownKey(_that);case _AlreadyTaken() when alreadyTaken != null:
return alreadyTaken(_that);case _System() when system != null:
return system(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UnknownKey value)  unknownKey,required TResult Function( _AlreadyTaken value)  alreadyTaken,required TResult Function( _System value)  system,}){
final _that = this;
switch (_that) {
case _UnknownKey():
return unknownKey(_that);case _AlreadyTaken():
return alreadyTaken(_that);case _System():
return system(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UnknownKey value)?  unknownKey,TResult? Function( _AlreadyTaken value)?  alreadyTaken,TResult? Function( _System value)?  system,}){
final _that = this;
switch (_that) {
case _UnknownKey() when unknownKey != null:
return unknownKey(_that);case _AlreadyTaken() when alreadyTaken != null:
return alreadyTaken(_that);case _System() when system != null:
return system(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int shortcutId)?  unknownKey,TResult Function( int shortcutId)?  alreadyTaken,TResult Function( int shortcutId,  int? osStatus)?  system,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnknownKey() when unknownKey != null:
return unknownKey(_that.shortcutId);case _AlreadyTaken() when alreadyTaken != null:
return alreadyTaken(_that.shortcutId);case _System() when system != null:
return system(_that.shortcutId,_that.osStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int shortcutId)  unknownKey,required TResult Function( int shortcutId)  alreadyTaken,required TResult Function( int shortcutId,  int? osStatus)  system,}) {final _that = this;
switch (_that) {
case _UnknownKey():
return unknownKey(_that.shortcutId);case _AlreadyTaken():
return alreadyTaken(_that.shortcutId);case _System():
return system(_that.shortcutId,_that.osStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int shortcutId)?  unknownKey,TResult? Function( int shortcutId)?  alreadyTaken,TResult? Function( int shortcutId,  int? osStatus)?  system,}) {final _that = this;
switch (_that) {
case _UnknownKey() when unknownKey != null:
return unknownKey(_that.shortcutId);case _AlreadyTaken() when alreadyTaken != null:
return alreadyTaken(_that.shortcutId);case _System() when system != null:
return system(_that.shortcutId,_that.osStatus);case _:
  return null;

}
}

}

/// @nodoc


class _UnknownKey implements ShortcutSyncError {
  const _UnknownKey({required this.shortcutId});
  

@override final  int shortcutId;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnknownKeyCopyWith<_UnknownKey> get copyWith => __$UnknownKeyCopyWithImpl<_UnknownKey>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnknownKey&&(identical(other.shortcutId, shortcutId) || other.shortcutId == shortcutId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcutId);
}

@override
String toString() {
    return 'ShortcutSyncError.unknownKey(shortcutId: $shortcutId)';
}


}

/// @nodoc
abstract mixin class _$UnknownKeyCopyWith<$Res> implements $ShortcutSyncErrorCopyWith<$Res> {
  factory _$UnknownKeyCopyWith(_UnknownKey value, $Res Function(_UnknownKey) _then) = __$UnknownKeyCopyWithImpl;
@override @useResult
$Res call({
 int shortcutId
});




}
/// @nodoc
class __$UnknownKeyCopyWithImpl<$Res>
    implements _$UnknownKeyCopyWith<$Res> {
  __$UnknownKeyCopyWithImpl(this._self, this._then);

  final _UnknownKey _self;
  final $Res Function(_UnknownKey) _then;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shortcutId = null,}) {
  return _then(_UnknownKey(
shortcutId: null == shortcutId ? _self.shortcutId : shortcutId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _AlreadyTaken implements ShortcutSyncError {
  const _AlreadyTaken({required this.shortcutId});
  

@override final  int shortcutId;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlreadyTakenCopyWith<_AlreadyTaken> get copyWith => __$AlreadyTakenCopyWithImpl<_AlreadyTaken>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlreadyTaken&&(identical(other.shortcutId, shortcutId) || other.shortcutId == shortcutId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcutId);
}

@override
String toString() {
    return 'ShortcutSyncError.alreadyTaken(shortcutId: $shortcutId)';
}


}

/// @nodoc
abstract mixin class _$AlreadyTakenCopyWith<$Res> implements $ShortcutSyncErrorCopyWith<$Res> {
  factory _$AlreadyTakenCopyWith(_AlreadyTaken value, $Res Function(_AlreadyTaken) _then) = __$AlreadyTakenCopyWithImpl;
@override @useResult
$Res call({
 int shortcutId
});




}
/// @nodoc
class __$AlreadyTakenCopyWithImpl<$Res>
    implements _$AlreadyTakenCopyWith<$Res> {
  __$AlreadyTakenCopyWithImpl(this._self, this._then);

  final _AlreadyTaken _self;
  final $Res Function(_AlreadyTaken) _then;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shortcutId = null,}) {
  return _then(_AlreadyTaken(
shortcutId: null == shortcutId ? _self.shortcutId : shortcutId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _System implements ShortcutSyncError {
  const _System({required this.shortcutId, this.osStatus});
  

@override final  int shortcutId;
 final  int? osStatus;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SystemCopyWith<_System> get copyWith => __$SystemCopyWithImpl<_System>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _System&&(identical(other.shortcutId, shortcutId) || other.shortcutId == shortcutId)&&(identical(other.osStatus, osStatus) || other.osStatus == osStatus));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcutId,osStatus);
}

@override
String toString() {
    return 'ShortcutSyncError.system(shortcutId: $shortcutId, osStatus: $osStatus)';
}


}

/// @nodoc
abstract mixin class _$SystemCopyWith<$Res> implements $ShortcutSyncErrorCopyWith<$Res> {
  factory _$SystemCopyWith(_System value, $Res Function(_System) _then) = __$SystemCopyWithImpl;
@override @useResult
$Res call({
 int shortcutId, int? osStatus
});




}
/// @nodoc
class __$SystemCopyWithImpl<$Res>
    implements _$SystemCopyWith<$Res> {
  __$SystemCopyWithImpl(this._self, this._then);

  final _System _self;
  final $Res Function(_System) _then;

/// Create a copy of ShortcutSyncError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shortcutId = null,Object? osStatus = freezed,}) {
  return _then(_System(
shortcutId: null == shortcutId ? _self.shortcutId : shortcutId // ignore: cast_nullable_to_non_nullable
as int,osStatus: freezed == osStatus ? _self.osStatus : osStatus // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
