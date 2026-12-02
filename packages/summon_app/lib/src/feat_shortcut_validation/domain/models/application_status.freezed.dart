// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationStatus()';
}


}

/// @nodoc
class $ApplicationStatusCopyWith<$Res>  {
$ApplicationStatusCopyWith(ApplicationStatus _, $Res Function(ApplicationStatus) __);
}


/// Adds pattern-matching-related methods to [ApplicationStatus].
extension ApplicationStatusPatterns on ApplicationStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Missing value)?  missing,TResult Function( _Relocated value)?  relocated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Missing() when missing != null:
return missing(_that);case _Relocated() when relocated != null:
return relocated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Missing value)  missing,required TResult Function( _Relocated value)  relocated,}){
final _that = this;
switch (_that) {
case _Missing():
return missing(_that);case _Relocated():
return relocated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Missing value)?  missing,TResult? Function( _Relocated value)?  relocated,}){
final _that = this;
switch (_that) {
case _Missing() when missing != null:
return missing(_that);case _Relocated() when relocated != null:
return relocated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  missing,TResult Function( ApplicationPath newPath)?  relocated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Missing() when missing != null:
return missing();case _Relocated() when relocated != null:
return relocated(_that.newPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  missing,required TResult Function( ApplicationPath newPath)  relocated,}) {final _that = this;
switch (_that) {
case _Missing():
return missing();case _Relocated():
return relocated(_that.newPath);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  missing,TResult? Function( ApplicationPath newPath)?  relocated,}) {final _that = this;
switch (_that) {
case _Missing() when missing != null:
return missing();case _Relocated() when relocated != null:
return relocated(_that.newPath);case _:
  return null;

}
}

}

/// @nodoc


class _Missing implements ApplicationStatus {
  const _Missing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Missing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationStatus.missing()';
}


}




/// @nodoc


class _Relocated implements ApplicationStatus {
  const _Relocated(this.newPath);
  

 final  ApplicationPath newPath;

/// Create a copy of ApplicationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RelocatedCopyWith<_Relocated> get copyWith => __$RelocatedCopyWithImpl<_Relocated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Relocated&&(identical(other.newPath, newPath) || other.newPath == newPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,newPath);
}

@override
String toString() {
    return 'ApplicationStatus.relocated(newPath: $newPath)';
}


}

/// @nodoc
abstract mixin class _$RelocatedCopyWith<$Res> implements $ApplicationStatusCopyWith<$Res> {
  factory _$RelocatedCopyWith(_Relocated value, $Res Function(_Relocated) _then) = __$RelocatedCopyWithImpl;
@useResult
$Res call({
 ApplicationPath newPath
});




}
/// @nodoc
class __$RelocatedCopyWithImpl<$Res>
    implements _$RelocatedCopyWith<$Res> {
  __$RelocatedCopyWithImpl(this._self, this._then);

  final _Relocated _self;
  final $Res Function(_Relocated) _then;

/// Create a copy of ApplicationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPath = null,}) {
  return _then(_Relocated(
null == newPath ? _self.newPath : newPath // ignore: cast_nullable_to_non_nullable
as ApplicationPath,
  ));
}


}

// dart format on
