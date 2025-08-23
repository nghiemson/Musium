// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_model.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistModelCWProxy {
  PlaylistModel name(String? name);

  PlaylistModel id(String? id);

  PlaylistModel description(String? description);

  PlaylistModel images(List<Image>? images);

  PlaylistModel isSelected(bool isSelected);

  PlaylistModel isMatched(bool isMatched);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PlaylistModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PlaylistModel(...).copyWith(id: 12, name: "My name")
  /// ````
  PlaylistModel call({
    String? name,
    String? id,
    String? description,
    List<Image>? images,
    bool? isSelected,
    bool? isMatched,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfPlaylistModel.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfPlaylistModel.copyWith.fieldName(...)`
class _$PlaylistModelCWProxyImpl implements _$PlaylistModelCWProxy {
  const _$PlaylistModelCWProxyImpl(this._value);

  final PlaylistModel _value;

  @override
  PlaylistModel name(String? name) => this(name: name);

  @override
  PlaylistModel id(String? id) => this(id: id);

  @override
  PlaylistModel description(String? description) =>
      this(description: description);

  @override
  PlaylistModel images(List<Image>? images) => this(images: images);

  @override
  PlaylistModel isSelected(bool isSelected) => this(isSelected: isSelected);

  @override
  PlaylistModel isMatched(bool isMatched) => this(isMatched: isMatched);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PlaylistModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PlaylistModel(...).copyWith(id: 12, name: "My name")
  /// ````
  PlaylistModel call({
    Object? name = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? images = const $CopyWithPlaceholder(),
    Object? isSelected = const $CopyWithPlaceholder(),
    Object? isMatched = const $CopyWithPlaceholder(),
  }) {
    return PlaylistModel(
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String?,
      images: images == const $CopyWithPlaceholder()
          ? _value.images
          // ignore: cast_nullable_to_non_nullable
          : images as List<Image>?,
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

extension $PlaylistModelCopyWith on PlaylistModel {
  /// Returns a callable class that can be used as follows: `instanceOfPlaylistModel.copyWith(...)` or like so:`instanceOfPlaylistModel.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistModelCWProxy get copyWith => _$PlaylistModelCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistModel _$PlaylistModelFromJson(Map<String, dynamic> json) =>
    PlaylistModel(
      name: json['name'] as String? ?? '',
      id: json['id'] as String? ?? '',
      description: json['description'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => Image.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PlaylistModelToJson(PlaylistModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'description': instance.description,
      'images': instance.images,
    };

Image _$ImageFromJson(Map<String, dynamic> json) => Image(
      url: json['url'] as String? ?? '',
    );

Map<String, dynamic> _$ImageToJson(Image instance) => <String, dynamic>{
      'url': instance.url,
    };
