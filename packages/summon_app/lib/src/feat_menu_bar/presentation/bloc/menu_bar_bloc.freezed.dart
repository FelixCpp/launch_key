// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_bar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuBarState {


/// Create a copy of MenuBarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuBarStateCopyWith<MenuBarState> get copyWith => _$MenuBarStateCopyWithImpl<MenuBarState>(this as MenuBarState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MenuBarState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuBarState&&(identical(other.isPanelVisible, _this.isPanelVisible) || other.isPanelVisible == _this.isPanelVisible));
}


@override
int get hashCode {
  final _this = this as MenuBarState;
  return Object.hash(runtimeType,_this.isPanelVisible);
}

@override
String toString() {
  final _this = this as MenuBarState;
  return 'MenuBarState(isPanelVisible: ${_this.isPanelVisible})';
}


}

/// @nodoc
abstract mixin class $MenuBarStateCopyWith<$Res>  {
  factory $MenuBarStateCopyWith(MenuBarState value, $Res Function(MenuBarState) _then) = _$MenuBarStateCopyWithImpl;
@useResult
$Res call({
 bool isPanelVisible
});




}
/// @nodoc
class _$MenuBarStateCopyWithImpl<$Res>
    implements $MenuBarStateCopyWith<$Res> {
  _$MenuBarStateCopyWithImpl(this._self, this._then);

  final MenuBarState _self;
  final $Res Function(MenuBarState) _then;

/// Create a copy of MenuBarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isPanelVisible = null,}) {
  return _then(MenuBarState(
isPanelVisible: null == isPanelVisible ? _self.isPanelVisible : isPanelVisible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuBarState].
extension MenuBarStatePatterns on MenuBarState {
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
mixin _$MenuBarEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuBarEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MenuBarEvent()';
}


}

/// @nodoc
class $MenuBarEventCopyWith<$Res>  {
$MenuBarEventCopyWith(MenuBarEvent _, $Res Function(MenuBarEvent) __);
}


/// Adds pattern-matching-related methods to [MenuBarEvent].
extension MenuBarEventPatterns on MenuBarEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnSetup value)?  onSetup,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnSetup value)  onSetup,}){
final _that = this;
switch (_that) {
case _OnSetup():
return onSetup(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnSetup value)?  onSetup,}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onSetup,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onSetup,}) {final _that = this;
switch (_that) {
case _OnSetup():
return onSetup();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onSetup,}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _:
  return null;

}
}

}

/// @nodoc


class _OnSetup implements MenuBarEvent {
  const _OnSetup();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSetup);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MenuBarEvent.onSetup()';
}


}




/// @nodoc
mixin _$MenuBarUiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuBarUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MenuBarUiEvent()';
}


}

/// @nodoc
class $MenuBarUiEventCopyWith<$Res>  {
$MenuBarUiEventCopyWith(MenuBarUiEvent _, $Res Function(MenuBarUiEvent) __);
}


/// Adds pattern-matching-related methods to [MenuBarUiEvent].
extension MenuBarUiEventPatterns on MenuBarUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnPanelVisible value)?  onPanelVisible,TResult Function( _OnPanelHidden value)?  onPanelHidden,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnPanelVisible() when onPanelVisible != null:
return onPanelVisible(_that);case _OnPanelHidden() when onPanelHidden != null:
return onPanelHidden(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnPanelVisible value)  onPanelVisible,required TResult Function( _OnPanelHidden value)  onPanelHidden,}){
final _that = this;
switch (_that) {
case _OnPanelVisible():
return onPanelVisible(_that);case _OnPanelHidden():
return onPanelHidden(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnPanelVisible value)?  onPanelVisible,TResult? Function( _OnPanelHidden value)?  onPanelHidden,}){
final _that = this;
switch (_that) {
case _OnPanelVisible() when onPanelVisible != null:
return onPanelVisible(_that);case _OnPanelHidden() when onPanelHidden != null:
return onPanelHidden(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onPanelVisible,TResult Function()?  onPanelHidden,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnPanelVisible() when onPanelVisible != null:
return onPanelVisible();case _OnPanelHidden() when onPanelHidden != null:
return onPanelHidden();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onPanelVisible,required TResult Function()  onPanelHidden,}) {final _that = this;
switch (_that) {
case _OnPanelVisible():
return onPanelVisible();case _OnPanelHidden():
return onPanelHidden();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onPanelVisible,TResult? Function()?  onPanelHidden,}) {final _that = this;
switch (_that) {
case _OnPanelVisible() when onPanelVisible != null:
return onPanelVisible();case _OnPanelHidden() when onPanelHidden != null:
return onPanelHidden();case _:
  return null;

}
}

}

/// @nodoc


class _OnPanelVisible implements MenuBarUiEvent {
  const _OnPanelVisible();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnPanelVisible);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MenuBarUiEvent.onPanelVisible()';
}


}




/// @nodoc


class _OnPanelHidden implements MenuBarUiEvent {
  const _OnPanelHidden();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnPanelHidden);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MenuBarUiEvent.onPanelHidden()';
}


}




// dart format on
