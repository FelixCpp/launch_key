// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardState {


/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&const DeepCollectionEquality().equals(other.shortcuts, _this.shortcuts));
}


@override
int get hashCode {
  final _this = this as DashboardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shortcuts));
}

@override
String toString() {
  final _this = this as DashboardState;
  return 'DashboardState(shortcuts: ${_this.shortcuts})';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 List<Shortcut> shortcuts
});




}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shortcuts = null,}) {
  return _then(DashboardState(
shortcuts: null == shortcuts ? _self.shortcuts : shortcuts // ignore: cast_nullable_to_non_nullable
as List<Shortcut>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

/// @nodoc
mixin _$DashboardEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent()';
}


}

/// @nodoc
class $DashboardEventCopyWith<$Res>  {
$DashboardEventCopyWith(DashboardEvent _, $Res Function(DashboardEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardEvent].
extension DashboardEventPatterns on DashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnSetup value)?  onSetup,TResult Function( _OnToggle value)?  onToggle,TResult Function( _OnRemove value)?  onRemove,TResult Function( _OnClose value)?  onClose,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnToggle() when onToggle != null:
return onToggle(_that);case _OnRemove() when onRemove != null:
return onRemove(_that);case _OnClose() when onClose != null:
return onClose(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnSetup value)  onSetup,required TResult Function( _OnToggle value)  onToggle,required TResult Function( _OnRemove value)  onRemove,required TResult Function( _OnClose value)  onClose,}){
final _that = this;
switch (_that) {
case _OnSetup():
return onSetup(_that);case _OnToggle():
return onToggle(_that);case _OnRemove():
return onRemove(_that);case _OnClose():
return onClose(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnSetup value)?  onSetup,TResult? Function( _OnToggle value)?  onToggle,TResult? Function( _OnRemove value)?  onRemove,TResult? Function( _OnClose value)?  onClose,}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnToggle() when onToggle != null:
return onToggle(_that);case _OnRemove() when onRemove != null:
return onRemove(_that);case _OnClose() when onClose != null:
return onClose(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onSetup,TResult Function( Shortcut shortcut)?  onToggle,TResult Function( Shortcut shortcut)?  onRemove,TResult Function()?  onClose,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnToggle() when onToggle != null:
return onToggle(_that.shortcut);case _OnRemove() when onRemove != null:
return onRemove(_that.shortcut);case _OnClose() when onClose != null:
return onClose();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onSetup,required TResult Function( Shortcut shortcut)  onToggle,required TResult Function( Shortcut shortcut)  onRemove,required TResult Function()  onClose,}) {final _that = this;
switch (_that) {
case _OnSetup():
return onSetup();case _OnToggle():
return onToggle(_that.shortcut);case _OnRemove():
return onRemove(_that.shortcut);case _OnClose():
return onClose();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onSetup,TResult? Function( Shortcut shortcut)?  onToggle,TResult? Function( Shortcut shortcut)?  onRemove,TResult? Function()?  onClose,}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnToggle() when onToggle != null:
return onToggle(_that.shortcut);case _OnRemove() when onRemove != null:
return onRemove(_that.shortcut);case _OnClose() when onClose != null:
return onClose();case _:
  return null;

}
}

}

/// @nodoc


class _OnSetup implements DashboardEvent {
  const _OnSetup();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSetup);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onSetup()';
}


}




/// @nodoc


class _OnToggle implements DashboardEvent {
  const _OnToggle(this.shortcut);
  

 final  Shortcut shortcut;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnToggleCopyWith<_OnToggle> get copyWith => __$OnToggleCopyWithImpl<_OnToggle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnToggle&&(identical(other.shortcut, shortcut) || other.shortcut == shortcut));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcut);
}

@override
String toString() {
    return 'DashboardEvent.onToggle(shortcut: $shortcut)';
}


}

/// @nodoc
abstract mixin class _$OnToggleCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$OnToggleCopyWith(_OnToggle value, $Res Function(_OnToggle) _then) = __$OnToggleCopyWithImpl;
@useResult
$Res call({
 Shortcut shortcut
});


$ShortcutCopyWith<$Res> get shortcut;

}
/// @nodoc
class __$OnToggleCopyWithImpl<$Res>
    implements _$OnToggleCopyWith<$Res> {
  __$OnToggleCopyWithImpl(this._self, this._then);

  final _OnToggle _self;
  final $Res Function(_OnToggle) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shortcut = null,}) {
  return _then(_OnToggle(
null == shortcut ? _self.shortcut : shortcut // ignore: cast_nullable_to_non_nullable
as Shortcut,
  ));
}

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutCopyWith<$Res> get shortcut {
  
  return $ShortcutCopyWith<$Res>(_self.shortcut, (value) {
    return _then(_self.copyWith(shortcut: value));
  });
}
}

/// @nodoc


class _OnRemove implements DashboardEvent {
  const _OnRemove(this.shortcut);
  

 final  Shortcut shortcut;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnRemoveCopyWith<_OnRemove> get copyWith => __$OnRemoveCopyWithImpl<_OnRemove>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnRemove&&(identical(other.shortcut, shortcut) || other.shortcut == shortcut));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcut);
}

@override
String toString() {
    return 'DashboardEvent.onRemove(shortcut: $shortcut)';
}


}

/// @nodoc
abstract mixin class _$OnRemoveCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$OnRemoveCopyWith(_OnRemove value, $Res Function(_OnRemove) _then) = __$OnRemoveCopyWithImpl;
@useResult
$Res call({
 Shortcut shortcut
});


$ShortcutCopyWith<$Res> get shortcut;

}
/// @nodoc
class __$OnRemoveCopyWithImpl<$Res>
    implements _$OnRemoveCopyWith<$Res> {
  __$OnRemoveCopyWithImpl(this._self, this._then);

  final _OnRemove _self;
  final $Res Function(_OnRemove) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shortcut = null,}) {
  return _then(_OnRemove(
null == shortcut ? _self.shortcut : shortcut // ignore: cast_nullable_to_non_nullable
as Shortcut,
  ));
}

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutCopyWith<$Res> get shortcut {
  
  return $ShortcutCopyWith<$Res>(_self.shortcut, (value) {
    return _then(_self.copyWith(shortcut: value));
  });
}
}

/// @nodoc


class _OnClose implements DashboardEvent {
  const _OnClose();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnClose);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onClose()';
}


}




// dart format on
