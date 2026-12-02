// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_validation_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationValidationResult {

 Application get application;
/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationValidationResultCopyWith<ApplicationValidationResult> get copyWith => _$ApplicationValidationResultCopyWithImpl<ApplicationValidationResult>(this as ApplicationValidationResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplicationValidationResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationValidationResult&&(identical(other.application, _this.application) || other.application == _this.application));
}


@override
int get hashCode {
  final _this = this as ApplicationValidationResult;
  return Object.hash(runtimeType,_this.application);
}

@override
String toString() {
  final _this = this as ApplicationValidationResult;
  return 'ApplicationValidationResult(application: ${_this.application})';
}


}

/// @nodoc
abstract mixin class $ApplicationValidationResultCopyWith<$Res>  {
  factory $ApplicationValidationResultCopyWith(ApplicationValidationResult value, $Res Function(ApplicationValidationResult) _then) = _$ApplicationValidationResultCopyWithImpl;
@useResult
$Res call({
 Application application
});


$ApplicationCopyWith<$Res> get application;

}
/// @nodoc
class _$ApplicationValidationResultCopyWithImpl<$Res>
    implements $ApplicationValidationResultCopyWith<$Res> {
  _$ApplicationValidationResultCopyWithImpl(this._self, this._then);

  final ApplicationValidationResult _self;
  final $Res Function(ApplicationValidationResult) _then;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,}) {
  return _then(_self.copyWith(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as Application,
  ));
}
/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationCopyWith<$Res> get application {
  
  return $ApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApplicationValidationResult].
extension ApplicationValidationResultPatterns on ApplicationValidationResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Valid value)?  valid,TResult Function( _Moved value)?  moved,TResult Function( _Missing value)?  missing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Valid() when valid != null:
return valid(_that);case _Moved() when moved != null:
return moved(_that);case _Missing() when missing != null:
return missing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Valid value)  valid,required TResult Function( _Moved value)  moved,required TResult Function( _Missing value)  missing,}){
final _that = this;
switch (_that) {
case _Valid():
return valid(_that);case _Moved():
return moved(_that);case _Missing():
return missing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Valid value)?  valid,TResult? Function( _Moved value)?  moved,TResult? Function( _Missing value)?  missing,}){
final _that = this;
switch (_that) {
case _Valid() when valid != null:
return valid(_that);case _Moved() when moved != null:
return moved(_that);case _Missing() when missing != null:
return missing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Application application)?  valid,TResult Function( Application application,  ApplicationPath newPath)?  moved,TResult Function( Application application)?  missing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Valid() when valid != null:
return valid(_that.application);case _Moved() when moved != null:
return moved(_that.application,_that.newPath);case _Missing() when missing != null:
return missing(_that.application);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Application application)  valid,required TResult Function( Application application,  ApplicationPath newPath)  moved,required TResult Function( Application application)  missing,}) {final _that = this;
switch (_that) {
case _Valid():
return valid(_that.application);case _Moved():
return moved(_that.application,_that.newPath);case _Missing():
return missing(_that.application);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Application application)?  valid,TResult? Function( Application application,  ApplicationPath newPath)?  moved,TResult? Function( Application application)?  missing,}) {final _that = this;
switch (_that) {
case _Valid() when valid != null:
return valid(_that.application);case _Moved() when moved != null:
return moved(_that.application,_that.newPath);case _Missing() when missing != null:
return missing(_that.application);case _:
  return null;

}
}

}

/// @nodoc


class _Valid implements ApplicationValidationResult {
  const _Valid(this.application);
  

@override final  Application application;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidCopyWith<_Valid> get copyWith => __$ValidCopyWithImpl<_Valid>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Valid&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application);
}

@override
String toString() {
    return 'ApplicationValidationResult.valid(application: $application)';
}


}

/// @nodoc
abstract mixin class _$ValidCopyWith<$Res> implements $ApplicationValidationResultCopyWith<$Res> {
  factory _$ValidCopyWith(_Valid value, $Res Function(_Valid) _then) = __$ValidCopyWithImpl;
@override @useResult
$Res call({
 Application application
});


@override $ApplicationCopyWith<$Res> get application;

}
/// @nodoc
class __$ValidCopyWithImpl<$Res>
    implements _$ValidCopyWith<$Res> {
  __$ValidCopyWithImpl(this._self, this._then);

  final _Valid _self;
  final $Res Function(_Valid) _then;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,}) {
  return _then(_Valid(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as Application,
  ));
}

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationCopyWith<$Res> get application {
  
  return $ApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}

/// @nodoc


class _Moved implements ApplicationValidationResult {
  const _Moved(this.application, this.newPath);
  

@override final  Application application;
 final  ApplicationPath newPath;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovedCopyWith<_Moved> get copyWith => __$MovedCopyWithImpl<_Moved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Moved&&(identical(other.application, application) || other.application == application)&&(identical(other.newPath, newPath) || other.newPath == newPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application,newPath);
}

@override
String toString() {
    return 'ApplicationValidationResult.moved(application: $application, newPath: $newPath)';
}


}

/// @nodoc
abstract mixin class _$MovedCopyWith<$Res> implements $ApplicationValidationResultCopyWith<$Res> {
  factory _$MovedCopyWith(_Moved value, $Res Function(_Moved) _then) = __$MovedCopyWithImpl;
@override @useResult
$Res call({
 Application application, ApplicationPath newPath
});


@override $ApplicationCopyWith<$Res> get application;

}
/// @nodoc
class __$MovedCopyWithImpl<$Res>
    implements _$MovedCopyWith<$Res> {
  __$MovedCopyWithImpl(this._self, this._then);

  final _Moved _self;
  final $Res Function(_Moved) _then;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? newPath = null,}) {
  return _then(_Moved(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as Application,null == newPath ? _self.newPath : newPath // ignore: cast_nullable_to_non_nullable
as ApplicationPath,
  ));
}

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationCopyWith<$Res> get application {
  
  return $ApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}

/// @nodoc


class _Missing implements ApplicationValidationResult {
  const _Missing(this.application);
  

@override final  Application application;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MissingCopyWith<_Missing> get copyWith => __$MissingCopyWithImpl<_Missing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Missing&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application);
}

@override
String toString() {
    return 'ApplicationValidationResult.missing(application: $application)';
}


}

/// @nodoc
abstract mixin class _$MissingCopyWith<$Res> implements $ApplicationValidationResultCopyWith<$Res> {
  factory _$MissingCopyWith(_Missing value, $Res Function(_Missing) _then) = __$MissingCopyWithImpl;
@override @useResult
$Res call({
 Application application
});


@override $ApplicationCopyWith<$Res> get application;

}
/// @nodoc
class __$MissingCopyWithImpl<$Res>
    implements _$MissingCopyWith<$Res> {
  __$MissingCopyWithImpl(this._self, this._then);

  final _Missing _self;
  final $Res Function(_Missing) _then;

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,}) {
  return _then(_Missing(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as Application,
  ));
}

/// Create a copy of ApplicationValidationResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationCopyWith<$Res> get application {
  
  return $ApplicationCopyWith<$Res>(_self.application, (value) {
    return _then(_self.copyWith(application: value));
  });
}
}

// dart format on
