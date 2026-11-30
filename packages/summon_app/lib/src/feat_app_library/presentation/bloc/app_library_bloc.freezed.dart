// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_library_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLibraryEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLibraryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLibraryEvent()';
}


}

/// @nodoc
class $AppLibraryEventCopyWith<$Res>  {
$AppLibraryEventCopyWith(AppLibraryEvent _, $Res Function(AppLibraryEvent) __);
}


/// Adds pattern-matching-related methods to [AppLibraryEvent].
extension AppLibraryEventPatterns on AppLibraryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnRefresh value)?  onRefresh,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnRefresh value)  onRefresh,}){
final _that = this;
switch (_that) {
case _OnRefresh():
return onRefresh(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnRefresh value)?  onRefresh,}){
final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onRefresh,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onRefresh,}) {final _that = this;
switch (_that) {
case _OnRefresh():
return onRefresh();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onRefresh,}) {final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh();case _:
  return null;

}
}

}

/// @nodoc


class _OnRefresh implements AppLibraryEvent {
  const _OnRefresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnRefresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLibraryEvent.onRefresh()';
}


}




/// @nodoc
mixin _$AppLibraryState {


/// Create a copy of AppLibraryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLibraryStateCopyWith<AppLibraryState> get copyWith => _$AppLibraryStateCopyWithImpl<AppLibraryState>(this as AppLibraryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLibraryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLibraryState&&const DeepCollectionEquality().equals(other.installedApps, _this.installedApps));
}


@override
int get hashCode {
  final _this = this as AppLibraryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.installedApps));
}

@override
String toString() {
  final _this = this as AppLibraryState;
  return 'AppLibraryState(installedApps: ${_this.installedApps})';
}


}

/// @nodoc
abstract mixin class $AppLibraryStateCopyWith<$Res>  {
  factory $AppLibraryStateCopyWith(AppLibraryState value, $Res Function(AppLibraryState) _then) = _$AppLibraryStateCopyWithImpl;
@useResult
$Res call({
 List<InstalledApp> installedApps
});




}
/// @nodoc
class _$AppLibraryStateCopyWithImpl<$Res>
    implements $AppLibraryStateCopyWith<$Res> {
  _$AppLibraryStateCopyWithImpl(this._self, this._then);

  final AppLibraryState _self;
  final $Res Function(AppLibraryState) _then;

/// Create a copy of AppLibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? installedApps = null,}) {
  return _then(AppLibraryState(
installedApps: null == installedApps ? _self.installedApps : installedApps // ignore: cast_nullable_to_non_nullable
as List<InstalledApp>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLibraryState].
extension AppLibraryStatePatterns on AppLibraryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

// dart format on
