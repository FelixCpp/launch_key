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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&const DeepCollectionEquality().equals(other.shortcuts, _this.shortcuts)&&const DeepCollectionEquality().equals(other.filteredShortcuts, _this.filteredShortcuts)&&const DeepCollectionEquality().equals(other.duplicates, _this.duplicates)&&(identical(other.filterText, _this.filterText) || other.filterText == _this.filterText)&&(identical(other.isAppActive, _this.isAppActive) || other.isAppActive == _this.isAppActive)&&const DeepCollectionEquality().equals(other.applicationStatus, _this.applicationStatus)&&(identical(other.conflicts, _this.conflicts) || other.conflicts == _this.conflicts));
}


@override
int get hashCode {
  final _this = this as DashboardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shortcuts),const DeepCollectionEquality().hash(_this.filteredShortcuts),const DeepCollectionEquality().hash(_this.duplicates),_this.filterText,_this.isAppActive,const DeepCollectionEquality().hash(_this.applicationStatus),_this.conflicts);
}

@override
String toString() {
  final _this = this as DashboardState;
  return 'DashboardState(shortcuts: ${_this.shortcuts}, filteredShortcuts: ${_this.filteredShortcuts}, duplicates: ${_this.duplicates}, filterText: ${_this.filterText}, isAppActive: ${_this.isAppActive}, applicationStatus: ${_this.applicationStatus}, conflicts: ${_this.conflicts})';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 List<Shortcut> shortcuts, List<Shortcut> filteredShortcuts, ShortcutDuplicateMap duplicates, String filterText, bool isAppActive, ApplicationStatusMap applicationStatus, ShortcutConflictReport conflicts
});


$ShortcutConflictReportCopyWith<$Res> get conflicts;

}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shortcuts = null,Object? filteredShortcuts = null,Object? duplicates = null,Object? filterText = null,Object? isAppActive = null,Object? applicationStatus = null,Object? conflicts = null,}) {
  return _then(DashboardState(
shortcuts: null == shortcuts ? _self.shortcuts : shortcuts // ignore: cast_nullable_to_non_nullable
as List<Shortcut>,filteredShortcuts: null == filteredShortcuts ? _self.filteredShortcuts : filteredShortcuts // ignore: cast_nullable_to_non_nullable
as List<Shortcut>,duplicates: null == duplicates ? _self.duplicates : duplicates // ignore: cast_nullable_to_non_nullable
as ShortcutDuplicateMap,filterText: null == filterText ? _self.filterText : filterText // ignore: cast_nullable_to_non_nullable
as String,isAppActive: null == isAppActive ? _self.isAppActive : isAppActive // ignore: cast_nullable_to_non_nullable
as bool,applicationStatus: null == applicationStatus ? _self.applicationStatus : applicationStatus // ignore: cast_nullable_to_non_nullable
as ApplicationStatusMap,conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as ShortcutConflictReport,
  ));
}
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutConflictReportCopyWith<$Res> get conflicts {
  
  return $ShortcutConflictReportCopyWith<$Res>(_self.conflicts, (value) {
    return _then(_self.copyWith(conflicts: value));
  });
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnSetup value)?  onSetup,TResult Function( _OnToggle value)?  onToggle,TResult Function( _OnRemove value)?  onRemove,TResult Function( _OnAddShortcut value)?  onAddShortcut,TResult Function( _OnFilterChanged value)?  onFilterChanged,TResult Function( _OnDismissRelocation value)?  onDismissRelocation,TResult Function( _OnScanConflicts value)?  onScanConflicts,TResult Function( _OnRequestAccessibility value)?  onRequestAccessibility,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnToggle() when onToggle != null:
return onToggle(_that);case _OnRemove() when onRemove != null:
return onRemove(_that);case _OnAddShortcut() when onAddShortcut != null:
return onAddShortcut(_that);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that);case _OnDismissRelocation() when onDismissRelocation != null:
return onDismissRelocation(_that);case _OnScanConflicts() when onScanConflicts != null:
return onScanConflicts(_that);case _OnRequestAccessibility() when onRequestAccessibility != null:
return onRequestAccessibility(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnSetup value)  onSetup,required TResult Function( _OnToggle value)  onToggle,required TResult Function( _OnRemove value)  onRemove,required TResult Function( _OnAddShortcut value)  onAddShortcut,required TResult Function( _OnFilterChanged value)  onFilterChanged,required TResult Function( _OnDismissRelocation value)  onDismissRelocation,required TResult Function( _OnScanConflicts value)  onScanConflicts,required TResult Function( _OnRequestAccessibility value)  onRequestAccessibility,}){
final _that = this;
switch (_that) {
case _OnSetup():
return onSetup(_that);case _OnToggle():
return onToggle(_that);case _OnRemove():
return onRemove(_that);case _OnAddShortcut():
return onAddShortcut(_that);case _OnFilterChanged():
return onFilterChanged(_that);case _OnDismissRelocation():
return onDismissRelocation(_that);case _OnScanConflicts():
return onScanConflicts(_that);case _OnRequestAccessibility():
return onRequestAccessibility(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnSetup value)?  onSetup,TResult? Function( _OnToggle value)?  onToggle,TResult? Function( _OnRemove value)?  onRemove,TResult? Function( _OnAddShortcut value)?  onAddShortcut,TResult? Function( _OnFilterChanged value)?  onFilterChanged,TResult? Function( _OnDismissRelocation value)?  onDismissRelocation,TResult? Function( _OnScanConflicts value)?  onScanConflicts,TResult? Function( _OnRequestAccessibility value)?  onRequestAccessibility,}){
final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup(_that);case _OnToggle() when onToggle != null:
return onToggle(_that);case _OnRemove() when onRemove != null:
return onRemove(_that);case _OnAddShortcut() when onAddShortcut != null:
return onAddShortcut(_that);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that);case _OnDismissRelocation() when onDismissRelocation != null:
return onDismissRelocation(_that);case _OnScanConflicts() when onScanConflicts != null:
return onScanConflicts(_that);case _OnRequestAccessibility() when onRequestAccessibility != null:
return onRequestAccessibility(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onSetup,TResult Function()?  onToggle,TResult Function( Shortcut shortcut)?  onRemove,TResult Function()?  onAddShortcut,TResult Function( String filter)?  onFilterChanged,TResult Function( Shortcut shortcut)?  onDismissRelocation,TResult Function()?  onScanConflicts,TResult Function()?  onRequestAccessibility,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnToggle() when onToggle != null:
return onToggle();case _OnRemove() when onRemove != null:
return onRemove(_that.shortcut);case _OnAddShortcut() when onAddShortcut != null:
return onAddShortcut();case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that.filter);case _OnDismissRelocation() when onDismissRelocation != null:
return onDismissRelocation(_that.shortcut);case _OnScanConflicts() when onScanConflicts != null:
return onScanConflicts();case _OnRequestAccessibility() when onRequestAccessibility != null:
return onRequestAccessibility();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onSetup,required TResult Function()  onToggle,required TResult Function( Shortcut shortcut)  onRemove,required TResult Function()  onAddShortcut,required TResult Function( String filter)  onFilterChanged,required TResult Function( Shortcut shortcut)  onDismissRelocation,required TResult Function()  onScanConflicts,required TResult Function()  onRequestAccessibility,}) {final _that = this;
switch (_that) {
case _OnSetup():
return onSetup();case _OnToggle():
return onToggle();case _OnRemove():
return onRemove(_that.shortcut);case _OnAddShortcut():
return onAddShortcut();case _OnFilterChanged():
return onFilterChanged(_that.filter);case _OnDismissRelocation():
return onDismissRelocation(_that.shortcut);case _OnScanConflicts():
return onScanConflicts();case _OnRequestAccessibility():
return onRequestAccessibility();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onSetup,TResult? Function()?  onToggle,TResult? Function( Shortcut shortcut)?  onRemove,TResult? Function()?  onAddShortcut,TResult? Function( String filter)?  onFilterChanged,TResult? Function( Shortcut shortcut)?  onDismissRelocation,TResult? Function()?  onScanConflicts,TResult? Function()?  onRequestAccessibility,}) {final _that = this;
switch (_that) {
case _OnSetup() when onSetup != null:
return onSetup();case _OnToggle() when onToggle != null:
return onToggle();case _OnRemove() when onRemove != null:
return onRemove(_that.shortcut);case _OnAddShortcut() when onAddShortcut != null:
return onAddShortcut();case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that.filter);case _OnDismissRelocation() when onDismissRelocation != null:
return onDismissRelocation(_that.shortcut);case _OnScanConflicts() when onScanConflicts != null:
return onScanConflicts();case _OnRequestAccessibility() when onRequestAccessibility != null:
return onRequestAccessibility();case _:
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
  const _OnToggle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnToggle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onToggle()';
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


class _OnAddShortcut implements DashboardEvent {
  const _OnAddShortcut();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAddShortcut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onAddShortcut()';
}


}




/// @nodoc


class _OnFilterChanged implements DashboardEvent {
  const _OnFilterChanged(this.filter);
  

 final  String filter;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnFilterChangedCopyWith<_OnFilterChanged> get copyWith => __$OnFilterChangedCopyWithImpl<_OnFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'DashboardEvent.onFilterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$OnFilterChangedCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$OnFilterChangedCopyWith(_OnFilterChanged value, $Res Function(_OnFilterChanged) _then) = __$OnFilterChangedCopyWithImpl;
@useResult
$Res call({
 String filter
});




}
/// @nodoc
class __$OnFilterChangedCopyWithImpl<$Res>
    implements _$OnFilterChangedCopyWith<$Res> {
  __$OnFilterChangedCopyWithImpl(this._self, this._then);

  final _OnFilterChanged _self;
  final $Res Function(_OnFilterChanged) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_OnFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnDismissRelocation implements DashboardEvent {
  const _OnDismissRelocation(this.shortcut);
  

 final  Shortcut shortcut;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnDismissRelocationCopyWith<_OnDismissRelocation> get copyWith => __$OnDismissRelocationCopyWithImpl<_OnDismissRelocation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnDismissRelocation&&(identical(other.shortcut, shortcut) || other.shortcut == shortcut));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shortcut);
}

@override
String toString() {
    return 'DashboardEvent.onDismissRelocation(shortcut: $shortcut)';
}


}

/// @nodoc
abstract mixin class _$OnDismissRelocationCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$OnDismissRelocationCopyWith(_OnDismissRelocation value, $Res Function(_OnDismissRelocation) _then) = __$OnDismissRelocationCopyWithImpl;
@useResult
$Res call({
 Shortcut shortcut
});


$ShortcutCopyWith<$Res> get shortcut;

}
/// @nodoc
class __$OnDismissRelocationCopyWithImpl<$Res>
    implements _$OnDismissRelocationCopyWith<$Res> {
  __$OnDismissRelocationCopyWithImpl(this._self, this._then);

  final _OnDismissRelocation _self;
  final $Res Function(_OnDismissRelocation) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shortcut = null,}) {
  return _then(_OnDismissRelocation(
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


class _OnScanConflicts implements DashboardEvent {
  const _OnScanConflicts();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnScanConflicts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onScanConflicts()';
}


}




/// @nodoc


class _OnRequestAccessibility implements DashboardEvent {
  const _OnRequestAccessibility();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnRequestAccessibility);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.onRequestAccessibility()';
}


}




/// @nodoc
mixin _$DashboardUiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardUiEvent()';
}


}

/// @nodoc
class $DashboardUiEventCopyWith<$Res>  {
$DashboardUiEventCopyWith(DashboardUiEvent _, $Res Function(DashboardUiEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardUiEvent].
extension DashboardUiEventPatterns on DashboardUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnNavigateToAppLibrary value)?  onNavigateToAppLibrary,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary() when onNavigateToAppLibrary != null:
return onNavigateToAppLibrary(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnNavigateToAppLibrary value)  onNavigateToAppLibrary,}){
final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary():
return onNavigateToAppLibrary(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnNavigateToAppLibrary value)?  onNavigateToAppLibrary,}){
final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary() when onNavigateToAppLibrary != null:
return onNavigateToAppLibrary(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onNavigateToAppLibrary,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary() when onNavigateToAppLibrary != null:
return onNavigateToAppLibrary();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onNavigateToAppLibrary,}) {final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary():
return onNavigateToAppLibrary();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onNavigateToAppLibrary,}) {final _that = this;
switch (_that) {
case _OnNavigateToAppLibrary() when onNavigateToAppLibrary != null:
return onNavigateToAppLibrary();case _:
  return null;

}
}

}

/// @nodoc


class _OnNavigateToAppLibrary implements DashboardUiEvent {
  const _OnNavigateToAppLibrary();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNavigateToAppLibrary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardUiEvent.onNavigateToAppLibrary()';
}


}




// dart format on
