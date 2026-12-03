// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shortcut_conflict.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortcutConflictSource {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutConflictSource);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShortcutConflictSource()';
}


}

/// @nodoc
class $ShortcutConflictSourceCopyWith<$Res>  {
$ShortcutConflictSourceCopyWith(ShortcutConflictSource _, $Res Function(ShortcutConflictSource) __);
}


/// Adds pattern-matching-related methods to [ShortcutConflictSource].
extension ShortcutConflictSourcePatterns on ShortcutConflictSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Application value)?  application,TResult Function( _System value)?  system,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Application() when application != null:
return application(_that);case _System() when system != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Application value)  application,required TResult Function( _System value)  system,}){
final _that = this;
switch (_that) {
case _Application():
return application(_that);case _System():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Application value)?  application,TResult? Function( _System value)?  system,}){
final _that = this;
switch (_that) {
case _Application() when application != null:
return application(_that);case _System() when system != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  String? bundleId)?  application,TResult Function()?  system,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Application() when application != null:
return application(_that.name,_that.bundleId);case _System() when system != null:
return system();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  String? bundleId)  application,required TResult Function()  system,}) {final _that = this;
switch (_that) {
case _Application():
return application(_that.name,_that.bundleId);case _System():
return system();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  String? bundleId)?  application,TResult? Function()?  system,}) {final _that = this;
switch (_that) {
case _Application() when application != null:
return application(_that.name,_that.bundleId);case _System() when system != null:
return system();case _:
  return null;

}
}

}

/// @nodoc


class _Application implements ShortcutConflictSource {
  const _Application({required this.name, this.bundleId});
  

 final  String name;
 final  String? bundleId;

/// Create a copy of ShortcutConflictSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationCopyWith<_Application> get copyWith => __$ApplicationCopyWithImpl<_Application>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Application&&(identical(other.name, name) || other.name == name)&&(identical(other.bundleId, bundleId) || other.bundleId == bundleId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,bundleId);
}

@override
String toString() {
    return 'ShortcutConflictSource.application(name: $name, bundleId: $bundleId)';
}


}

/// @nodoc
abstract mixin class _$ApplicationCopyWith<$Res> implements $ShortcutConflictSourceCopyWith<$Res> {
  factory _$ApplicationCopyWith(_Application value, $Res Function(_Application) _then) = __$ApplicationCopyWithImpl;
@useResult
$Res call({
 String name, String? bundleId
});




}
/// @nodoc
class __$ApplicationCopyWithImpl<$Res>
    implements _$ApplicationCopyWith<$Res> {
  __$ApplicationCopyWithImpl(this._self, this._then);

  final _Application _self;
  final $Res Function(_Application) _then;

/// Create a copy of ShortcutConflictSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? bundleId = freezed,}) {
  return _then(_Application(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bundleId: freezed == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _System implements ShortcutConflictSource {
  const _System();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _System);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShortcutConflictSource.system()';
}


}




/// @nodoc
mixin _$ShortcutConflict {


/// Create a copy of ShortcutConflict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutConflictCopyWith<ShortcutConflict> get copyWith => _$ShortcutConflictCopyWithImpl<ShortcutConflict>(this as ShortcutConflict, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortcutConflict;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutConflict&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.action, _this.action) || other.action == _this.action));
}


@override
int get hashCode {
  final _this = this as ShortcutConflict;
  return Object.hash(runtimeType,_this.source,_this.action);
}

@override
String toString() {
  final _this = this as ShortcutConflict;
  return 'ShortcutConflict(source: ${_this.source}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $ShortcutConflictCopyWith<$Res>  {
  factory $ShortcutConflictCopyWith(ShortcutConflict value, $Res Function(ShortcutConflict) _then) = _$ShortcutConflictCopyWithImpl;
@useResult
$Res call({
 ShortcutConflictSource source, String action
});


$ShortcutConflictSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$ShortcutConflictCopyWithImpl<$Res>
    implements $ShortcutConflictCopyWith<$Res> {
  _$ShortcutConflictCopyWithImpl(this._self, this._then);

  final ShortcutConflict _self;
  final $Res Function(ShortcutConflict) _then;

/// Create a copy of ShortcutConflict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? action = null,}) {
  return _then(ShortcutConflict(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ShortcutConflictSource,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ShortcutConflict
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutConflictSourceCopyWith<$Res> get source {
  
  return $ShortcutConflictSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}



/// @nodoc
mixin _$ShortcutConflictReport {


/// Create a copy of ShortcutConflictReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutConflictReportCopyWith<ShortcutConflictReport> get copyWith => _$ShortcutConflictReportCopyWithImpl<ShortcutConflictReport>(this as ShortcutConflictReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortcutConflictReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutConflictReport&&const DeepCollectionEquality().equals(other.conflicts, _this.conflicts)&&(identical(other.isAccessibilityTrusted, _this.isAccessibilityTrusted) || other.isAccessibilityTrusted == _this.isAccessibilityTrusted));
}


@override
int get hashCode {
  final _this = this as ShortcutConflictReport;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.conflicts),_this.isAccessibilityTrusted);
}

@override
String toString() {
  final _this = this as ShortcutConflictReport;
  return 'ShortcutConflictReport(conflicts: ${_this.conflicts}, isAccessibilityTrusted: ${_this.isAccessibilityTrusted})';
}


}

/// @nodoc
abstract mixin class $ShortcutConflictReportCopyWith<$Res>  {
  factory $ShortcutConflictReportCopyWith(ShortcutConflictReport value, $Res Function(ShortcutConflictReport) _then) = _$ShortcutConflictReportCopyWithImpl;
@useResult
$Res call({
 ShortcutConflictMap conflicts, bool isAccessibilityTrusted
});




}
/// @nodoc
class _$ShortcutConflictReportCopyWithImpl<$Res>
    implements $ShortcutConflictReportCopyWith<$Res> {
  _$ShortcutConflictReportCopyWithImpl(this._self, this._then);

  final ShortcutConflictReport _self;
  final $Res Function(ShortcutConflictReport) _then;

/// Create a copy of ShortcutConflictReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conflicts = null,Object? isAccessibilityTrusted = null,}) {
  return _then(ShortcutConflictReport(
conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as ShortcutConflictMap,isAccessibilityTrusted: null == isAccessibilityTrusted ? _self.isAccessibilityTrusted : isAccessibilityTrusted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortcutConflictReport].
extension ShortcutConflictReportPatterns on ShortcutConflictReport {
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
