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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnRefresh value)?  onRefresh,TResult Function( _OnAppClicked value)?  onAppClicked,TResult Function( _OnFilterChanged value)?  onFilterChanged,TResult Function( _OnPickFromFiles value)?  onPickFromFiles,TResult Function( _OnConfirm value)?  onConfirm,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh(_that);case _OnAppClicked() when onAppClicked != null:
return onAppClicked(_that);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that);case _OnPickFromFiles() when onPickFromFiles != null:
return onPickFromFiles(_that);case _OnConfirm() when onConfirm != null:
return onConfirm(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnRefresh value)  onRefresh,required TResult Function( _OnAppClicked value)  onAppClicked,required TResult Function( _OnFilterChanged value)  onFilterChanged,required TResult Function( _OnPickFromFiles value)  onPickFromFiles,required TResult Function( _OnConfirm value)  onConfirm,}){
final _that = this;
switch (_that) {
case _OnRefresh():
return onRefresh(_that);case _OnAppClicked():
return onAppClicked(_that);case _OnFilterChanged():
return onFilterChanged(_that);case _OnPickFromFiles():
return onPickFromFiles(_that);case _OnConfirm():
return onConfirm(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnRefresh value)?  onRefresh,TResult? Function( _OnAppClicked value)?  onAppClicked,TResult? Function( _OnFilterChanged value)?  onFilterChanged,TResult? Function( _OnPickFromFiles value)?  onPickFromFiles,TResult? Function( _OnConfirm value)?  onConfirm,}){
final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh(_that);case _OnAppClicked() when onAppClicked != null:
return onAppClicked(_that);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that);case _OnPickFromFiles() when onPickFromFiles != null:
return onPickFromFiles(_that);case _OnConfirm() when onConfirm != null:
return onConfirm(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onRefresh,TResult Function( InstalledApp app)?  onAppClicked,TResult Function( String filter)?  onFilterChanged,TResult Function()?  onPickFromFiles,TResult Function()?  onConfirm,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh();case _OnAppClicked() when onAppClicked != null:
return onAppClicked(_that.app);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that.filter);case _OnPickFromFiles() when onPickFromFiles != null:
return onPickFromFiles();case _OnConfirm() when onConfirm != null:
return onConfirm();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onRefresh,required TResult Function( InstalledApp app)  onAppClicked,required TResult Function( String filter)  onFilterChanged,required TResult Function()  onPickFromFiles,required TResult Function()  onConfirm,}) {final _that = this;
switch (_that) {
case _OnRefresh():
return onRefresh();case _OnAppClicked():
return onAppClicked(_that.app);case _OnFilterChanged():
return onFilterChanged(_that.filter);case _OnPickFromFiles():
return onPickFromFiles();case _OnConfirm():
return onConfirm();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onRefresh,TResult? Function( InstalledApp app)?  onAppClicked,TResult? Function( String filter)?  onFilterChanged,TResult? Function()?  onPickFromFiles,TResult? Function()?  onConfirm,}) {final _that = this;
switch (_that) {
case _OnRefresh() when onRefresh != null:
return onRefresh();case _OnAppClicked() when onAppClicked != null:
return onAppClicked(_that.app);case _OnFilterChanged() when onFilterChanged != null:
return onFilterChanged(_that.filter);case _OnPickFromFiles() when onPickFromFiles != null:
return onPickFromFiles();case _OnConfirm() when onConfirm != null:
return onConfirm();case _:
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


class _OnAppClicked implements AppLibraryEvent {
  const _OnAppClicked(this.app);
  

 final  InstalledApp app;

/// Create a copy of AppLibraryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnAppClickedCopyWith<_OnAppClicked> get copyWith => __$OnAppClickedCopyWithImpl<_OnAppClicked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAppClicked&&(identical(other.app, app) || other.app == app));
}


@override
int get hashCode {
    return Object.hash(runtimeType,app);
}

@override
String toString() {
    return 'AppLibraryEvent.onAppClicked(app: $app)';
}


}

/// @nodoc
abstract mixin class _$OnAppClickedCopyWith<$Res> implements $AppLibraryEventCopyWith<$Res> {
  factory _$OnAppClickedCopyWith(_OnAppClicked value, $Res Function(_OnAppClicked) _then) = __$OnAppClickedCopyWithImpl;
@useResult
$Res call({
 InstalledApp app
});


$InstalledAppCopyWith<$Res> get app;

}
/// @nodoc
class __$OnAppClickedCopyWithImpl<$Res>
    implements _$OnAppClickedCopyWith<$Res> {
  __$OnAppClickedCopyWithImpl(this._self, this._then);

  final _OnAppClicked _self;
  final $Res Function(_OnAppClicked) _then;

/// Create a copy of AppLibraryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? app = null,}) {
  return _then(_OnAppClicked(
null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as InstalledApp,
  ));
}

/// Create a copy of AppLibraryEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstalledAppCopyWith<$Res> get app {
  
  return $InstalledAppCopyWith<$Res>(_self.app, (value) {
    return _then(_self.copyWith(app: value));
  });
}
}

/// @nodoc


class _OnFilterChanged implements AppLibraryEvent {
  const _OnFilterChanged(this.filter);
  

 final  String filter;

/// Create a copy of AppLibraryEvent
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
    return 'AppLibraryEvent.onFilterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$OnFilterChangedCopyWith<$Res> implements $AppLibraryEventCopyWith<$Res> {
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

/// Create a copy of AppLibraryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_OnFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnPickFromFiles implements AppLibraryEvent {
  const _OnPickFromFiles();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnPickFromFiles);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLibraryEvent.onPickFromFiles()';
}


}




/// @nodoc


class _OnConfirm implements AppLibraryEvent {
  const _OnConfirm();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnConfirm);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLibraryEvent.onConfirm()';
}


}




/// @nodoc
mixin _$AppLibraryUiEvent {

 InstalledApp get app;
/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLibraryUiEventCopyWith<AppLibraryUiEvent> get copyWith => _$AppLibraryUiEventCopyWithImpl<AppLibraryUiEvent>(this as AppLibraryUiEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLibraryUiEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLibraryUiEvent&&(identical(other.app, _this.app) || other.app == _this.app));
}


@override
int get hashCode {
  final _this = this as AppLibraryUiEvent;
  return Object.hash(runtimeType,_this.app);
}

@override
String toString() {
  final _this = this as AppLibraryUiEvent;
  return 'AppLibraryUiEvent(app: ${_this.app})';
}


}

/// @nodoc
abstract mixin class $AppLibraryUiEventCopyWith<$Res>  {
  factory $AppLibraryUiEventCopyWith(AppLibraryUiEvent value, $Res Function(AppLibraryUiEvent) _then) = _$AppLibraryUiEventCopyWithImpl;
@useResult
$Res call({
 InstalledApp app
});


$InstalledAppCopyWith<$Res> get app;

}
/// @nodoc
class _$AppLibraryUiEventCopyWithImpl<$Res>
    implements $AppLibraryUiEventCopyWith<$Res> {
  _$AppLibraryUiEventCopyWithImpl(this._self, this._then);

  final AppLibraryUiEvent _self;
  final $Res Function(AppLibraryUiEvent) _then;

/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = null,}) {
  return _then(AppLibraryUiEvent.onNavigateForward(
null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as InstalledApp,
  ));
}
/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstalledAppCopyWith<$Res> get app {
  
  return $InstalledAppCopyWith<$Res>(_self.app, (value) {
    return _then(_self.copyWith(app: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppLibraryUiEvent].
extension AppLibraryUiEventPatterns on AppLibraryUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnNavigateForward value)?  onNavigateForward,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnNavigateForward() when onNavigateForward != null:
return onNavigateForward(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnNavigateForward value)  onNavigateForward,}){
final _that = this;
switch (_that) {
case _OnNavigateForward():
return onNavigateForward(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnNavigateForward value)?  onNavigateForward,}){
final _that = this;
switch (_that) {
case _OnNavigateForward() when onNavigateForward != null:
return onNavigateForward(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( InstalledApp app)?  onNavigateForward,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnNavigateForward() when onNavigateForward != null:
return onNavigateForward(_that.app);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( InstalledApp app)  onNavigateForward,}) {final _that = this;
switch (_that) {
case _OnNavigateForward():
return onNavigateForward(_that.app);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( InstalledApp app)?  onNavigateForward,}) {final _that = this;
switch (_that) {
case _OnNavigateForward() when onNavigateForward != null:
return onNavigateForward(_that.app);case _:
  return null;

}
}

}

/// @nodoc


class _OnNavigateForward implements AppLibraryUiEvent {
  const _OnNavigateForward(this.app);
  

@override final  InstalledApp app;

/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnNavigateForwardCopyWith<_OnNavigateForward> get copyWith => __$OnNavigateForwardCopyWithImpl<_OnNavigateForward>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNavigateForward&&(identical(other.app, app) || other.app == app));
}


@override
int get hashCode {
    return Object.hash(runtimeType,app);
}

@override
String toString() {
    return 'AppLibraryUiEvent.onNavigateForward(app: $app)';
}


}

/// @nodoc
abstract mixin class _$OnNavigateForwardCopyWith<$Res> implements $AppLibraryUiEventCopyWith<$Res> {
  factory _$OnNavigateForwardCopyWith(_OnNavigateForward value, $Res Function(_OnNavigateForward) _then) = __$OnNavigateForwardCopyWithImpl;
@override @useResult
$Res call({
 InstalledApp app
});


@override $InstalledAppCopyWith<$Res> get app;

}
/// @nodoc
class __$OnNavigateForwardCopyWithImpl<$Res>
    implements _$OnNavigateForwardCopyWith<$Res> {
  __$OnNavigateForwardCopyWithImpl(this._self, this._then);

  final _OnNavigateForward _self;
  final $Res Function(_OnNavigateForward) _then;

/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = null,}) {
  return _then(_OnNavigateForward(
null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as InstalledApp,
  ));
}

/// Create a copy of AppLibraryUiEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstalledAppCopyWith<$Res> get app {
  
  return $InstalledAppCopyWith<$Res>(_self.app, (value) {
    return _then(_self.copyWith(app: value));
  });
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLibraryState&&const DeepCollectionEquality().equals(other.installedApps, _this.installedApps)&&const DeepCollectionEquality().equals(other.filteredApps, _this.filteredApps)&&(identical(other.filterText, _this.filterText) || other.filterText == _this.filterText)&&(identical(other.selectedApp, _this.selectedApp) || other.selectedApp == _this.selectedApp));
}


@override
int get hashCode {
  final _this = this as AppLibraryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.installedApps),const DeepCollectionEquality().hash(_this.filteredApps),_this.filterText,_this.selectedApp);
}

@override
String toString() {
  final _this = this as AppLibraryState;
  return 'AppLibraryState(installedApps: ${_this.installedApps}, filteredApps: ${_this.filteredApps}, filterText: ${_this.filterText}, selectedApp: ${_this.selectedApp})';
}


}

/// @nodoc
abstract mixin class $AppLibraryStateCopyWith<$Res>  {
  factory $AppLibraryStateCopyWith(AppLibraryState value, $Res Function(AppLibraryState) _then) = _$AppLibraryStateCopyWithImpl;
@useResult
$Res call({
 List<InstalledApp> installedApps, List<InstalledApp> filteredApps, String filterText, InstalledApp? selectedApp
});


$InstalledAppCopyWith<$Res>? get selectedApp;

}
/// @nodoc
class _$AppLibraryStateCopyWithImpl<$Res>
    implements $AppLibraryStateCopyWith<$Res> {
  _$AppLibraryStateCopyWithImpl(this._self, this._then);

  final AppLibraryState _self;
  final $Res Function(AppLibraryState) _then;

/// Create a copy of AppLibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? installedApps = null,Object? filteredApps = null,Object? filterText = null,Object? selectedApp = freezed,}) {
  return _then(AppLibraryState(
installedApps: null == installedApps ? _self.installedApps : installedApps // ignore: cast_nullable_to_non_nullable
as List<InstalledApp>,filteredApps: null == filteredApps ? _self.filteredApps : filteredApps // ignore: cast_nullable_to_non_nullable
as List<InstalledApp>,filterText: null == filterText ? _self.filterText : filterText // ignore: cast_nullable_to_non_nullable
as String,selectedApp: freezed == selectedApp ? _self.selectedApp : selectedApp // ignore: cast_nullable_to_non_nullable
as InstalledApp?,
  ));
}
/// Create a copy of AppLibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstalledAppCopyWith<$Res>? get selectedApp {
    if (_self.selectedApp == null) {
    return null;
  }

  return $InstalledAppCopyWith<$Res>(_self.selectedApp!, (value) {
    return _then(_self.copyWith(selectedApp: value));
  });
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
