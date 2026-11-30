// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shortcut_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortcutKey {


/// Create a copy of ShortcutKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutKeyCopyWith<ShortcutKey> get copyWith => _$ShortcutKeyCopyWithImpl<ShortcutKey>(this as ShortcutKey, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortcutKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutKey&&(identical(other.letter, _this.letter) || other.letter == _this.letter)&&(identical(other.isCmd, _this.isCmd) || other.isCmd == _this.isCmd)&&(identical(other.isShift, _this.isShift) || other.isShift == _this.isShift)&&(identical(other.isCtrl, _this.isCtrl) || other.isCtrl == _this.isCtrl)&&(identical(other.isOption, _this.isOption) || other.isOption == _this.isOption));
}


@override
int get hashCode {
  final _this = this as ShortcutKey;
  return Object.hash(runtimeType,_this.letter,_this.isCmd,_this.isShift,_this.isCtrl,_this.isOption);
}

@override
String toString() {
  final _this = this as ShortcutKey;
  return 'ShortcutKey(letter: ${_this.letter}, isCmd: ${_this.isCmd}, isShift: ${_this.isShift}, isCtrl: ${_this.isCtrl}, isOption: ${_this.isOption})';
}


}

/// @nodoc
abstract mixin class $ShortcutKeyCopyWith<$Res>  {
  factory $ShortcutKeyCopyWith(ShortcutKey value, $Res Function(ShortcutKey) _then) = _$ShortcutKeyCopyWithImpl;
@useResult
$Res call({
 String letter, bool isCmd, bool isShift, bool isCtrl, bool isOption
});




}
/// @nodoc
class _$ShortcutKeyCopyWithImpl<$Res>
    implements $ShortcutKeyCopyWith<$Res> {
  _$ShortcutKeyCopyWithImpl(this._self, this._then);

  final ShortcutKey _self;
  final $Res Function(ShortcutKey) _then;

/// Create a copy of ShortcutKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? letter = null,Object? isCmd = null,Object? isShift = null,Object? isCtrl = null,Object? isOption = null,}) {
  return _then(ShortcutKey(
letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String,isCmd: null == isCmd ? _self.isCmd : isCmd // ignore: cast_nullable_to_non_nullable
as bool,isShift: null == isShift ? _self.isShift : isShift // ignore: cast_nullable_to_non_nullable
as bool,isCtrl: null == isCtrl ? _self.isCtrl : isCtrl // ignore: cast_nullable_to_non_nullable
as bool,isOption: null == isOption ? _self.isOption : isOption // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



// dart format on
