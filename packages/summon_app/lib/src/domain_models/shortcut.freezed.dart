// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shortcut.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Shortcut {


/// Create a copy of Shortcut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutCopyWith<Shortcut> get copyWith => _$ShortcutCopyWithImpl<Shortcut>(this as Shortcut, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Shortcut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shortcut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.applicationId, _this.applicationId) || other.applicationId == _this.applicationId)&&(identical(other.applicationName, _this.applicationName) || other.applicationName == _this.applicationName)&&(identical(other.applicationPath, _this.applicationPath) || other.applicationPath == _this.applicationPath)&&(identical(other.applicationBundleId, _this.applicationBundleId) || other.applicationBundleId == _this.applicationBundleId)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.key, _this.key) || other.key == _this.key));
}


@override
int get hashCode {
  final _this = this as Shortcut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.applicationId,_this.applicationName,_this.applicationPath,_this.applicationBundleId,_this.isActive,_this.key);
}

@override
String toString() {
  final _this = this as Shortcut;
  return 'Shortcut(id: ${_this.id}, name: ${_this.name}, applicationId: ${_this.applicationId}, applicationName: ${_this.applicationName}, applicationPath: ${_this.applicationPath}, applicationBundleId: ${_this.applicationBundleId}, isActive: ${_this.isActive}, key: ${_this.key})';
}


}

/// @nodoc
abstract mixin class $ShortcutCopyWith<$Res>  {
  factory $ShortcutCopyWith(Shortcut value, $Res Function(Shortcut) _then) = _$ShortcutCopyWithImpl;
@useResult
$Res call({
 ShortcutId id, ShortcutName name, ApplicationId applicationId, ApplicationName applicationName, ApplicationPath applicationPath, ApplicationBundleId applicationBundleId, ShortcutIsActive isActive, ShortcutKey key
});


$ShortcutKeyCopyWith<$Res> get key;

}
/// @nodoc
class _$ShortcutCopyWithImpl<$Res>
    implements $ShortcutCopyWith<$Res> {
  _$ShortcutCopyWithImpl(this._self, this._then);

  final Shortcut _self;
  final $Res Function(Shortcut) _then;

/// Create a copy of Shortcut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? applicationId = null,Object? applicationName = null,Object? applicationPath = null,Object? applicationBundleId = null,Object? isActive = null,Object? key = null,}) {
  return _then(Shortcut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ShortcutId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as ShortcutName,applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as ApplicationId,applicationName: null == applicationName ? _self.applicationName : applicationName // ignore: cast_nullable_to_non_nullable
as ApplicationName,applicationPath: null == applicationPath ? _self.applicationPath : applicationPath // ignore: cast_nullable_to_non_nullable
as ApplicationPath,applicationBundleId: null == applicationBundleId ? _self.applicationBundleId : applicationBundleId // ignore: cast_nullable_to_non_nullable
as ApplicationBundleId,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as ShortcutIsActive,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as ShortcutKey,
  ));
}
/// Create a copy of Shortcut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortcutKeyCopyWith<$Res> get key {
  
  return $ShortcutKeyCopyWith<$Res>(_self.key, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}



// dart format on
