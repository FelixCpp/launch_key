// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_shortcut_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordShortcutState {


/// Create a copy of RecordShortcutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordShortcutStateCopyWith<RecordShortcutState> get copyWith => _$RecordShortcutStateCopyWithImpl<RecordShortcutState>(this as RecordShortcutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordShortcutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordShortcutState&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.applicationPath, _this.applicationPath) || other.applicationPath == _this.applicationPath)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&const DeepCollectionEquality().equals(other.duplicateNames, _this.duplicateNames)&&(identical(other.duplicatesCheckedFor, _this.duplicatesCheckedFor) || other.duplicatesCheckedFor == _this.duplicatesCheckedFor)&&(identical(other.foreignConflicts, _this.foreignConflicts) || other.foreignConflicts == _this.foreignConflicts));
}


@override
int get hashCode {
  final _this = this as RecordShortcutState;
  return Object.hash(runtimeType,_this.name,_this.applicationPath,_this.key,_this.isSaving,const DeepCollectionEquality().hash(_this.duplicateNames),_this.duplicatesCheckedFor,_this.foreignConflicts);
}

@override
String toString() {
  final _this = this as RecordShortcutState;
  return 'RecordShortcutState(name: ${_this.name}, applicationPath: ${_this.applicationPath}, key: ${_this.key}, isSaving: ${_this.isSaving}, duplicateNames: ${_this.duplicateNames}, duplicatesCheckedFor: ${_this.duplicatesCheckedFor}, foreignConflicts: ${_this.foreignConflicts})';
}


}

/// @nodoc
abstract mixin class $RecordShortcutStateCopyWith<$Res>  {
  factory $RecordShortcutStateCopyWith(RecordShortcutState value, $Res Function(RecordShortcutState) _then) = _$RecordShortcutStateCopyWithImpl;
@useResult
$Res call({
 String name, String applicationPath, ShortcutKey? key, bool isSaving, List<String> duplicateNames, ShortcutKey? duplicatesCheckedFor, ForeignConflictCheck? foreignConflicts
});


$ShortcutKeyCopyWith<$Res>? get key;$ShortcutKeyCopyWith<$Res>? get duplicatesCheckedFor;$ForeignConflictCheckCopyWith<$Res>? get foreignConflicts;

}
/// @nodoc
class _$RecordShortcutStateCopyWithImpl<$Res>
    implements $RecordShortcutStateCopyWith<$Res> {
  _$RecordShortcutStateCopyWithImpl(this._self, this._then);

  final RecordShortcutState _self;
  final $Res Function(RecordShortcutState) _then;

/// Create a copy of RecordShortcutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? applicationPath = null,Object? key = freezed,Object? isSaving = null,Object? duplicateNames = null,Object? duplicatesCheckedFor = freezed,Object? foreignConflicts = freezed,}) {
  return _then(RecordShortcutState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,applicationPath: null == applicationPath ? _self.applicationPath : applicationPath // ignore: cast_nullable_to_non_nullable
as String,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as ShortcutKey?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,duplicateNames: null == duplicateNames ? _self.duplicateNames : duplicateNames // ignore: cast_nullable_to_non_nullable
as List<String>,duplicatesCheckedFor: freezed == duplicatesCheckedFor ? _self.duplicatesCheckedFor : duplicatesCheckedFor // ignore: cast_nullable_to_non_nullable
as ShortcutKey?,foreignConflicts: freezed == foreignConflicts ? _self.foreignConflicts : foreignConflicts // ignore: cast_nullable_to_non_nullable
as ForeignConflictCheck?,
  ));
}
/// Create a copy of RecordShortcutState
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
}/// Create a copy of RecordShortcutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutKeyCopyWith<$Res>? get duplicatesCheckedFor {
    if (_self.duplicatesCheckedFor == null) {
    return null;
  }

  return $ShortcutKeyCopyWith<$Res>(_self.duplicatesCheckedFor!, (value) {
    return _then(_self.copyWith(duplicatesCheckedFor: value));
  });
}/// Create a copy of RecordShortcutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForeignConflictCheckCopyWith<$Res>? get foreignConflicts {
    if (_self.foreignConflicts == null) {
    return null;
  }

  return $ForeignConflictCheckCopyWith<$Res>(_self.foreignConflicts!, (value) {
    return _then(_self.copyWith(foreignConflicts: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecordShortcutState].
extension RecordShortcutStatePatterns on RecordShortcutState {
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
mixin _$ForeignConflictCheck {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ForeignConflictCheck);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ForeignConflictCheck()';
}


}

/// @nodoc
class $ForeignConflictCheckCopyWith<$Res>  {
$ForeignConflictCheckCopyWith(ForeignConflictCheck _, $Res Function(ForeignConflictCheck) __);
}


/// Adds pattern-matching-related methods to [ForeignConflictCheck].
extension ForeignConflictCheckPatterns on ForeignConflictCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Checking value)?  checking,TResult Function( _Done value)?  done,TResult Function( _Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Checking() when checking != null:
return checking(_that);case _Done() when done != null:
return done(_that);case _Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Checking value)  checking,required TResult Function( _Done value)  done,required TResult Function( _Failed value)  failed,}){
final _that = this;
switch (_that) {
case _Checking():
return checking(_that);case _Done():
return done(_that);case _Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Checking value)?  checking,TResult? Function( _Done value)?  done,TResult? Function( _Failed value)?  failed,}){
final _that = this;
switch (_that) {
case _Checking() when checking != null:
return checking(_that);case _Done() when done != null:
return done(_that);case _Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ShortcutKeyConflicts? previous)?  checking,TResult Function( ShortcutKeyConflicts result)?  done,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Checking() when checking != null:
return checking(_that.previous);case _Done() when done != null:
return done(_that.result);case _Failed() when failed != null:
return failed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ShortcutKeyConflicts? previous)  checking,required TResult Function( ShortcutKeyConflicts result)  done,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case _Checking():
return checking(_that.previous);case _Done():
return done(_that.result);case _Failed():
return failed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ShortcutKeyConflicts? previous)?  checking,TResult? Function( ShortcutKeyConflicts result)?  done,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case _Checking() when checking != null:
return checking(_that.previous);case _Done() when done != null:
return done(_that.result);case _Failed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class _Checking implements ForeignConflictCheck {
  const _Checking({this.previous});
  

 final  ShortcutKeyConflicts? previous;

/// Create a copy of ForeignConflictCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckingCopyWith<_Checking> get copyWith => __$CheckingCopyWithImpl<_Checking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Checking&&(identical(other.previous, previous) || other.previous == previous));
}


@override
int get hashCode {
    return Object.hash(runtimeType,previous);
}

@override
String toString() {
    return 'ForeignConflictCheck.checking(previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$CheckingCopyWith<$Res> implements $ForeignConflictCheckCopyWith<$Res> {
  factory _$CheckingCopyWith(_Checking value, $Res Function(_Checking) _then) = __$CheckingCopyWithImpl;
@useResult
$Res call({
 ShortcutKeyConflicts? previous
});




}
/// @nodoc
class __$CheckingCopyWithImpl<$Res>
    implements _$CheckingCopyWith<$Res> {
  __$CheckingCopyWithImpl(this._self, this._then);

  final _Checking _self;
  final $Res Function(_Checking) _then;

/// Create a copy of ForeignConflictCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previous = freezed,}) {
  return _then(_Checking(
previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as ShortcutKeyConflicts?,
  ));
}


}

/// @nodoc


class _Done implements ForeignConflictCheck {
  const _Done(this.result);
  

 final  ShortcutKeyConflicts result;

/// Create a copy of ForeignConflictCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoneCopyWith<_Done> get copyWith => __$DoneCopyWithImpl<_Done>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Done&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result);
}

@override
String toString() {
    return 'ForeignConflictCheck.done(result: $result)';
}


}

/// @nodoc
abstract mixin class _$DoneCopyWith<$Res> implements $ForeignConflictCheckCopyWith<$Res> {
  factory _$DoneCopyWith(_Done value, $Res Function(_Done) _then) = __$DoneCopyWithImpl;
@useResult
$Res call({
 ShortcutKeyConflicts result
});




}
/// @nodoc
class __$DoneCopyWithImpl<$Res>
    implements _$DoneCopyWith<$Res> {
  __$DoneCopyWithImpl(this._self, this._then);

  final _Done _self;
  final $Res Function(_Done) _then;

/// Create a copy of ForeignConflictCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(_Done(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ShortcutKeyConflicts,
  ));
}


}

/// @nodoc


class _Failed implements ForeignConflictCheck {
  const _Failed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ForeignConflictCheck.failed()';
}


}




/// @nodoc
mixin _$RecordShortcutEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordShortcutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutEvent()';
}


}

/// @nodoc
class $RecordShortcutEventCopyWith<$Res>  {
$RecordShortcutEventCopyWith(RecordShortcutEvent _, $Res Function(RecordShortcutEvent) __);
}


/// Adds pattern-matching-related methods to [RecordShortcutEvent].
extension RecordShortcutEventPatterns on RecordShortcutEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnRecordingStarted value)?  onRecordingStarted,TResult Function( _OnRecordingStopped value)?  onRecordingStopped,TResult Function( _OnNameChanged value)?  onNameChanged,TResult Function( _OnKeyRecorded value)?  onKeyRecorded,TResult Function( _OnSave value)?  onSave,TResult Function( _OnCancel value)?  onCancel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnRecordingStarted() when onRecordingStarted != null:
return onRecordingStarted(_that);case _OnRecordingStopped() when onRecordingStopped != null:
return onRecordingStopped(_that);case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that);case _OnSave() when onSave != null:
return onSave(_that);case _OnCancel() when onCancel != null:
return onCancel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnRecordingStarted value)  onRecordingStarted,required TResult Function( _OnRecordingStopped value)  onRecordingStopped,required TResult Function( _OnNameChanged value)  onNameChanged,required TResult Function( _OnKeyRecorded value)  onKeyRecorded,required TResult Function( _OnSave value)  onSave,required TResult Function( _OnCancel value)  onCancel,}){
final _that = this;
switch (_that) {
case _OnRecordingStarted():
return onRecordingStarted(_that);case _OnRecordingStopped():
return onRecordingStopped(_that);case _OnNameChanged():
return onNameChanged(_that);case _OnKeyRecorded():
return onKeyRecorded(_that);case _OnSave():
return onSave(_that);case _OnCancel():
return onCancel(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnRecordingStarted value)?  onRecordingStarted,TResult? Function( _OnRecordingStopped value)?  onRecordingStopped,TResult? Function( _OnNameChanged value)?  onNameChanged,TResult? Function( _OnKeyRecorded value)?  onKeyRecorded,TResult? Function( _OnSave value)?  onSave,TResult? Function( _OnCancel value)?  onCancel,}){
final _that = this;
switch (_that) {
case _OnRecordingStarted() when onRecordingStarted != null:
return onRecordingStarted(_that);case _OnRecordingStopped() when onRecordingStopped != null:
return onRecordingStopped(_that);case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that);case _OnSave() when onSave != null:
return onSave(_that);case _OnCancel() when onCancel != null:
return onCancel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onRecordingStarted,TResult Function()?  onRecordingStopped,TResult Function( String name)?  onNameChanged,TResult Function( ShortcutKey key)?  onKeyRecorded,TResult Function()?  onSave,TResult Function()?  onCancel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnRecordingStarted() when onRecordingStarted != null:
return onRecordingStarted();case _OnRecordingStopped() when onRecordingStopped != null:
return onRecordingStopped();case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that.name);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that.key);case _OnSave() when onSave != null:
return onSave();case _OnCancel() when onCancel != null:
return onCancel();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onRecordingStarted,required TResult Function()  onRecordingStopped,required TResult Function( String name)  onNameChanged,required TResult Function( ShortcutKey key)  onKeyRecorded,required TResult Function()  onSave,required TResult Function()  onCancel,}) {final _that = this;
switch (_that) {
case _OnRecordingStarted():
return onRecordingStarted();case _OnRecordingStopped():
return onRecordingStopped();case _OnNameChanged():
return onNameChanged(_that.name);case _OnKeyRecorded():
return onKeyRecorded(_that.key);case _OnSave():
return onSave();case _OnCancel():
return onCancel();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onRecordingStarted,TResult? Function()?  onRecordingStopped,TResult? Function( String name)?  onNameChanged,TResult? Function( ShortcutKey key)?  onKeyRecorded,TResult? Function()?  onSave,TResult? Function()?  onCancel,}) {final _that = this;
switch (_that) {
case _OnRecordingStarted() when onRecordingStarted != null:
return onRecordingStarted();case _OnRecordingStopped() when onRecordingStopped != null:
return onRecordingStopped();case _OnNameChanged() when onNameChanged != null:
return onNameChanged(_that.name);case _OnKeyRecorded() when onKeyRecorded != null:
return onKeyRecorded(_that.key);case _OnSave() when onSave != null:
return onSave();case _OnCancel() when onCancel != null:
return onCancel();case _:
  return null;

}
}

}

/// @nodoc


class _OnRecordingStarted implements RecordShortcutEvent {
  const _OnRecordingStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnRecordingStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutEvent.onRecordingStarted()';
}


}




/// @nodoc


class _OnRecordingStopped implements RecordShortcutEvent {
  const _OnRecordingStopped();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnRecordingStopped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutEvent.onRecordingStopped()';
}


}




/// @nodoc


class _OnNameChanged implements RecordShortcutEvent {
  const _OnNameChanged({required this.name});
  

 final  String name;

/// Create a copy of RecordShortcutEvent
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
    return 'RecordShortcutEvent.onNameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class _$OnNameChangedCopyWith<$Res> implements $RecordShortcutEventCopyWith<$Res> {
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

/// Create a copy of RecordShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_OnNameChanged(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnKeyRecorded implements RecordShortcutEvent {
  const _OnKeyRecorded(this.key);
  

 final  ShortcutKey key;

/// Create a copy of RecordShortcutEvent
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
    return 'RecordShortcutEvent.onKeyRecorded(key: $key)';
}


}

/// @nodoc
abstract mixin class _$OnKeyRecordedCopyWith<$Res> implements $RecordShortcutEventCopyWith<$Res> {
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

/// Create a copy of RecordShortcutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(_OnKeyRecorded(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as ShortcutKey,
  ));
}

/// Create a copy of RecordShortcutEvent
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


class _OnSave implements RecordShortcutEvent {
  const _OnSave();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSave);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutEvent.onSave()';
}


}




/// @nodoc


class _OnCancel implements RecordShortcutEvent {
  const _OnCancel();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnCancel);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutEvent.onCancel()';
}


}




/// @nodoc
mixin _$RecordShortcutUiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordShortcutUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutUiEvent()';
}


}

/// @nodoc
class $RecordShortcutUiEventCopyWith<$Res>  {
$RecordShortcutUiEventCopyWith(RecordShortcutUiEvent _, $Res Function(RecordShortcutUiEvent) __);
}


/// Adds pattern-matching-related methods to [RecordShortcutUiEvent].
extension RecordShortcutUiEventPatterns on RecordShortcutUiEvent {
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


class _OnNavigateBack implements RecordShortcutUiEvent {
  const _OnNavigateBack();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNavigateBack);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RecordShortcutUiEvent.onNavigateBack()';
}


}




// dart format on
