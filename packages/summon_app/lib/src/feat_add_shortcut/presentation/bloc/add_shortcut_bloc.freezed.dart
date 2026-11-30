// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_shortcut_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddShortcutState {


/// Create a copy of AddShortcutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddShortcutStateCopyWith<AddShortcutState> get copyWith => _$AddShortcutStateCopyWithImpl<AddShortcutState>(this as AddShortcutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddShortcutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddShortcutState&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.applicationPath, _this.applicationPath) || other.applicationPath == _this.applicationPath)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving));
}


@override
int get hashCode {
  final _this = this as AddShortcutState;
  return Object.hash(runtimeType,_this.name,_this.applicationPath,_this.key,_this.isSaving);
}

@override
String toString() {
  final _this = this as AddShortcutState;
  return 'AddShortcutState(name: ${_this.name}, applicationPath: ${_this.applicationPath}, key: ${_this.key}, isSaving: ${_this.isSaving})';
}


}

/// @nodoc
abstract mixin class $AddShortcutStateCopyWith<$Res>  {
  factory $AddShortcutStateCopyWith(AddShortcutState value, $Res Function(AddShortcutState) _then) = _$AddShortcutStateCopyWithImpl;
@useResult
$Res call({
 String name, String applicationPath, ShortcutKey? key, bool isSaving
});


$ShortcutKeyCopyWith<$Res>? get key;

}
/// @nodoc
class _$AddShortcutStateCopyWithImpl<$Res>
    implements $AddShortcutStateCopyWith<$Res> {
  _$AddShortcutStateCopyWithImpl(this._self, this._then);

  final AddShortcutState _self;
  final $Res Function(AddShortcutState) _then;

/// Create a copy of AddShortcutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? applicationPath = null,Object? key = freezed,Object? isSaving = null,}) {
  return _then(AddShortcutState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,applicationPath: null == applicationPath ? _self.applicationPath : applicationPath // ignore: cast_nullable_to_non_nullable
as String,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as ShortcutKey?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AddShortcutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutKeyCopyWith<$Res>? get key {
    if (_self.key == null) {
    return null;
  }

  return $ShortcutKeyCopyWith<$Res>(_self.key!, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddShortcutState].
extension AddShortcutStatePatterns on AddShortcutState {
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
mixin _$AddShortcutEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddShortcutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddShortcutEvent()';
}


}

/// @nodoc
class $AddShortcutEventCopyWith<$Res>  {
$AddShortcutEventCopyWith(AddShortcutEvent _, $Res Function(AddShortcutEvent) __);
}


/// Adds pattern-matching-related methods to [AddShortcutEvent].
extension AddShortcutEventPatterns on AddShortcutEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnSetup value)?  onSetup,TResult Function( _OnNameChanged value)?  onNameChanged,TResult Function( _OnApplicationPathChanged value)?  onApplicationPathChanged,TResult Function( _OnKeyRecorded value)?  onKeyRecorded,TResult Function( _OnSave value)?  onSave,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that);case _OnApplicationPathChanged() when onApplicationPathChanged != null:
return onApplicationPathChanged(_that);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that);case _OnSave() when onSave != null:
return onSave(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnSetup value)  onSetup,required TResult Function( _OnNameChanged value)  onNameChanged,required TResult Function( _OnApplicationPathChanged value)  onApplicationPathChanged,required TResult Function( _OnKeyRecorded value)  onKeyRecorded,required TResult Function( _OnSave value)  onSave,}){
final _that = this;
switch (_that) {
case _OnSetup():
return onSetup(_that);case _OnNameChanged():
return onNameChanged(_that);case _OnApplicationPathChanged():
return onApplicationPathChanged(_that);case _OnKeyRecorded():
return onKeyRecorded(_that);case _OnSave():
return onSave(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnSetup value)?  onSetup,TResult? Function( _OnNameChanged value)?  onNameChanged,TResult? Function( _OnApplicationPathChanged value)?  onApplicationPathChanged,TResult? Function( _OnKeyRecorded value)?  onKeyRecorded,TResult? Function( _OnSave value)?  onSave,}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that);case _OnApplicationPathChanged() when onApplicationPathChanged != null:
return onApplicationPathChanged(_that);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that);case _OnSave() when onSave != null:
return onSave(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onSetup,TResult Function( String name)?  onNameChanged,TResult Function( String applicationPath)?  onApplicationPathChanged,TResult Function( ShortcutKey key)?  onKeyRecorded,TResult Function()?  onSave,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that.name);case _OnApplicationPathChanged() when onApplicationPathChanged != null:
return onApplicationPathChanged(_that.applicationPath);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that.key);case _OnSave() when onSave != null:
return onSave();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onSetup,required TResult Function( String name)  onNameChanged,required TResult Function( String applicationPath)  onApplicationPathChanged,required TResult Function( ShortcutKey key)  onKeyRecorded,required TResult Function()  onSave,}) {final _that = this;
switch (_that) {
case _OnSetup():
return onSetup();case _OnNameChanged():
return onNameChanged(_that.name);case _OnApplicationPathChanged():
return onApplicationPathChanged(_that.applicationPath);case _OnKeyRecorded():
return onKeyRecorded(_that.key);case _OnSave():
return onSave();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onSetup,TResult? Function( String name)?  onNameChanged,TResult? Function( String applicationPath)?  onApplicationPathChanged,TResult? Function( ShortcutKey key)?  onKeyRecorded,TResult? Function()?  onSave,}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that.name);case _OnApplicationPathChanged() when onApplicationPathChanged != null:
return onApplicationPathChanged(_that.applicationPath);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that.key);case _OnSave() when onSave != null:
return onSave();case _:
  return null;

}
}

}

/// @nodoc


class _OnSetup implements AddShortcutEvent {
  const _OnSetup();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSetup);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddShortcutEvent.onSetup()';
}


}




/// @nodoc


class _OnNameChanged implements AddShortcutEvent {
  const _OnNameChanged({required this.name});
  

 final  String name;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnNameChangedCopyWith<_OnNameChanged> get copyWith => __$OnNameChangedCopyWithImpl<_OnNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNameChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'AddShortcutEvent.onNameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class _$OnNameChangedCopyWith<$Res> implements $AddShortcutEventCopyWith<$Res> {
  factory _$OnNameChangedCopyWith(_OnNameChanged value, $Res Function(_OnNameChanged) _then) = __$OnNameChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$OnNameChangedCopyWithImpl<$Res>
    implements _$OnNameChangedCopyWith<$Res> {
  __$OnNameChangedCopyWithImpl(this._self, this._then);

  final _OnNameChanged _self;
  final $Res Function(_OnNameChanged) _then;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_OnNameChanged(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnApplicationPathChanged implements AddShortcutEvent {
  const _OnApplicationPathChanged(this.applicationPath);
  

 final  String applicationPath;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnApplicationPathChangedCopyWith<_OnApplicationPathChanged> get copyWith => __$OnApplicationPathChangedCopyWithImpl<_OnApplicationPathChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnApplicationPathChanged&&(identical(other.applicationPath, applicationPath) || other.applicationPath == applicationPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,applicationPath);
}

@override
String toString() {
    return 'AddShortcutEvent.onApplicationPathChanged(applicationPath: $applicationPath)';
}


}

/// @nodoc
abstract mixin class _$OnApplicationPathChangedCopyWith<$Res> implements $AddShortcutEventCopyWith<$Res> {
  factory _$OnApplicationPathChangedCopyWith(_OnApplicationPathChanged value, $Res Function(_OnApplicationPathChanged) _then) = __$OnApplicationPathChangedCopyWithImpl;
@useResult
$Res call({
 String applicationPath
});




}
/// @nodoc
class __$OnApplicationPathChangedCopyWithImpl<$Res>
    implements _$OnApplicationPathChangedCopyWith<$Res> {
  __$OnApplicationPathChangedCopyWithImpl(this._self, this._then);

  final _OnApplicationPathChanged _self;
  final $Res Function(_OnApplicationPathChanged) _then;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? applicationPath = null,}) {
  return _then(_OnApplicationPathChanged(
null == applicationPath ? _self.applicationPath : applicationPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnKeyRecorded implements AddShortcutEvent {
  const _OnKeyRecorded(this.key);
  

 final  ShortcutKey key;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnKeyRecordedCopyWith<_OnKeyRecorded> get copyWith => __$OnKeyRecordedCopyWithImpl<_OnKeyRecorded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnKeyRecorded&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'AddShortcutEvent.onKeyRecorded(key: $key)';
}


}

/// @nodoc
abstract mixin class _$OnKeyRecordedCopyWith<$Res> implements $AddShortcutEventCopyWith<$Res> {
  factory _$OnKeyRecordedCopyWith(_OnKeyRecorded value, $Res Function(_OnKeyRecorded) _then) = __$OnKeyRecordedCopyWithImpl;
@useResult
$Res call({
 ShortcutKey key
});


$ShortcutKeyCopyWith<$Res> get key;

}
/// @nodoc
class __$OnKeyRecordedCopyWithImpl<$Res>
    implements _$OnKeyRecordedCopyWith<$Res> {
  __$OnKeyRecordedCopyWithImpl(this._self, this._then);

  final _OnKeyRecorded _self;
  final $Res Function(_OnKeyRecorded) _then;

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(_OnKeyRecorded(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as ShortcutKey,
  ));
}

/// Create a copy of AddShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutKeyCopyWith<$Res> get key {
  
  return $ShortcutKeyCopyWith<$Res>(_self.key, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}

/// @nodoc


class _OnSave implements AddShortcutEvent {
  const _OnSave();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSave);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddShortcutEvent.onSave()';
}


}




/// @nodoc
mixin _$AddShortcutUiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddShortcutUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddShortcutUiEvent()';
}


}

/// @nodoc
class $AddShortcutUiEventCopyWith<$Res>  {
$AddShortcutUiEventCopyWith(AddShortcutUiEvent _, $Res Function(AddShortcutUiEvent) __);
}


/// Adds pattern-matching-related methods to [AddShortcutUiEvent].
extension AddShortcutUiEventPatterns on AddShortcutUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnNavigateBack value)?  onNavigateBack,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnNavigateBack() when onNavigateBack != null:
return onNavigateBack(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnNavigateBack value)  onNavigateBack,}){
final _that = this;
switch (_that) {
case _OnNavigateBack():
return onNavigateBack(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnNavigateBack value)?  onNavigateBack,}){
final _that = this;
switch (_that) {
case _OnNavigateBack() when onNavigateBack != null:
return onNavigateBack(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onNavigateBack,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnNavigateBack() when onNavigateBack != null:
return onNavigateBack();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onNavigateBack,}) {final _that = this;
switch (_that) {
case _OnNavigateBack():
return onNavigateBack();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onNavigateBack,}) {final _that = this;
switch (_that) {
case _OnNavigateBack() when onNavigateBack != null:
return onNavigateBack();case _:
  return null;

}
}

}

/// @nodoc


class _OnNavigateBack implements AddShortcutUiEvent {
  const _OnNavigateBack();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNavigateBack);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddShortcutUiEvent.onNavigateBack()';
}


}




// dart format on
