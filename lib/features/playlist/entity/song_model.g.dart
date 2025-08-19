// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_model.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SongModelCWProxy {
  SongModel name(String? name);

  SongModel id(String? id);

  SongModel isSelected(bool isSelected);

  SongModel isMatched(bool isMatched);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SongModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SongModel(...).copyWith(id: 12, name: "My name")
  /// ````
  SongModel call({
    String? name,
    String? id,
    bool? isSelected,
    bool? isMatched,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfSongModel.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfSongModel.copyWith.fieldName(...)`
class _$SongModelCWProxyImpl implements _$SongModelCWProxy {
  const _$SongModelCWProxyImpl(this._value);

  final SongModel _value;

  @override
  SongModel name(String? name) => this(name: name);

  @override
  SongModel id(String? id) => this(id: id);

  @override
  SongModel isSelected(bool isSelected) => this(isSelected: isSelected);

  @override
  SongModel isMatched(bool isMatched) => this(isMatched: isMatched);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SongModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SongModel(...).copyWith(id: 12, name: "My name")
  /// ````
  SongModel call({
    Object? name = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isSelected = const $CopyWithPlaceholder(),
    Object? isMatched = const $CopyWithPlaceholder(),
  }) {
    return SongModel(
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      isSelected:
          isSelected == const $CopyWithPlaceholder() || isSelected == null
              ? _value.isSelected
              // ignore: cast_nullable_to_non_nullable
              : isSelected as bool,
      isMatched: isMatched == const $CopyWithPlaceholder() || isMatched == null
          ? _value.isMatched
          // ignore: cast_nullable_to_non_nullable
          : isMatched as bool,
    );
  }
}

extension $SongModelCopyWith on SongModel {
  /// Returns a callable class that can be used as follows: `instanceOfSongModel.copyWith(...)` or like so:`instanceOfSongModel.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SongModelCWProxy get copyWith => _$SongModelCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SongModel _$SongModelFromJson(Map<String, dynamic> json) => SongModel(
      name: json['name'] as String? ?? '',
      id: json['id'] as String? ?? '',
    );

Map<String, dynamic> _$SongModelToJson(SongModel instance) => <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
    };
