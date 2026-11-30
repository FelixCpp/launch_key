// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'installed_app.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InstalledApp {


/// Create a copy of InstalledApp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstalledAppCopyWith<InstalledApp> get copyWith => _$InstalledAppCopyWithImpl<InstalledApp>(this as InstalledApp, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InstalledApp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstalledApp&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bundleId, _this.bundleId) || other.bundleId == _this.bundleId)&&(identical(other.path, _this.path) || other.path == _this.path));
}


@override
int get hashCode {
  final _this = this as InstalledApp;
  return Object.hash(runtimeType,_this.name,_this.bundleId,_this.path);
}

@override
String toString() {
  final _this = this as InstalledApp;
  return 'InstalledApp(name: ${_this.name}, bundleId: ${_this.bundleId}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $InstalledAppCopyWith<$Res>  {
  factory $InstalledAppCopyWith(InstalledApp value, $Res Function(InstalledApp) _then) = _$InstalledAppCopyWithImpl;
@useResult
$Res call({
 String name, String bundleId, String path
});




}
/// @nodoc
class _$InstalledAppCopyWithImpl<$Res>
    implements $InstalledAppCopyWith<$Res> {
  _$InstalledAppCopyWithImpl(this._self, this._then);

  final InstalledApp _self;
  final $Res Function(InstalledApp) _then;

/// Create a copy of InstalledApp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? bundleId = null,Object? path = null,}) {
  return _then(InstalledApp(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bundleId: null == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



// dart format on
