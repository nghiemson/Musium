// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracks_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TrackCWProxy {
  Track id(String? id);

  Track name(String? name);

  Track durationMs(int? durationMs);

  Track isPlayable(bool? isPlayable);

  Track explicit(bool? explicit);

  Track popularity(int? popularity);

  Track album(Album? album);

  Track artists(List<Artist?> artists);

  Track isSelected(bool isSelected);

  Track isMatched(bool isMatched);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Track(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Track(...).copyWith(id: 12, name: "My name")
  /// ````
  Track call({
    String? id,
    String? name,
    int? durationMs,
    bool? isPlayable,
    bool? explicit,
    int? popularity,
    Album? album,
    List<Artist?>? artists,
    bool? isSelected,
    bool? isMatched,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTrack.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTrack.copyWith.fieldName(...)`
class _$TrackCWProxyImpl implements _$TrackCWProxy {
  const _$TrackCWProxyImpl(this._value);

  final Track _value;

  @override
  Track id(String? id) => this(id: id);

  @override
  Track name(String? name) => this(name: name);

  @override
  Track durationMs(int? durationMs) => this(durationMs: durationMs);

  @override
  Track isPlayable(bool? isPlayable) => this(isPlayable: isPlayable);

  @override
  Track explicit(bool? explicit) => this(explicit: explicit);

  @override
  Track popularity(int? popularity) => this(popularity: popularity);

  @override
  Track album(Album? album) => this(album: album);

  @override
  Track artists(List<Artist?> artists) => this(artists: artists);

  @override
  Track isSelected(bool isSelected) => this(isSelected: isSelected);

  @override
  Track isMatched(bool isMatched) => this(isMatched: isMatched);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Track(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Track(...).copyWith(id: 12, name: "My name")
  /// ````
  Track call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? durationMs = const $CopyWithPlaceholder(),
    Object? isPlayable = const $CopyWithPlaceholder(),
    Object? explicit = const $CopyWithPlaceholder(),
    Object? popularity = const $CopyWithPlaceholder(),
    Object? album = const $CopyWithPlaceholder(),
    Object? artists = const $CopyWithPlaceholder(),
    Object? isSelected = const $CopyWithPlaceholder(),
    Object? isMatched = const $CopyWithPlaceholder(),
  }) {
    return Track(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      durationMs: durationMs == const $CopyWithPlaceholder()
          ? _value.durationMs
          // ignore: cast_nullable_to_non_nullable
          : durationMs as int?,
      isPlayable: isPlayable == const $CopyWithPlaceholder()
          ? _value.isPlayable
          // ignore: cast_nullable_to_non_nullable
          : isPlayable as bool?,
      explicit: explicit == const $CopyWithPlaceholder()
          ? _value.explicit
          // ignore: cast_nullable_to_non_nullable
          : explicit as bool?,
      popularity: popularity == const $CopyWithPlaceholder()
          ? _value.popularity
          // ignore: cast_nullable_to_non_nullable
          : popularity as int?,
      album: album == const $CopyWithPlaceholder()
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as Album?,
      artists: artists == const $CopyWithPlaceholder() || artists == null
          ? _value.artists
          // ignore: cast_nullable_to_non_nullable
          : artists as List<Artist?>,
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

extension $TrackCopyWith on Track {
  /// Returns a callable class that can be used as follows: `instanceOfTrack.copyWith(...)` or like so:`instanceOfTrack.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TrackCWProxy get copyWith => _$TrackCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TracksResponse _$TracksResponseFromJson(Map<String, dynamic> json) =>
    TracksResponse(
      pagination: json['pagination'] == null
          ? null
          : PaginationModel.fromJson(
              json['pagination'] as Map<String, dynamic>),
      tracks: (json['tracks'] as List<dynamic>?)
              ?.map((e) => TrackItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TracksResponseToJson(TracksResponse instance) =>
    <String, dynamic>{
      'pagination': instance.pagination,
      'tracks': instance.tracks,
    };

TrackItem _$TrackItemFromJson(Map<String, dynamic> json) => TrackItem(
      track: Track.fromJson(json['track'] as Map<String, dynamic>),
      playlistId: json['playlist_id'] as String,
    );

Map<String, dynamic> _$TrackItemToJson(TrackItem instance) => <String, dynamic>{
      'track': instance.track.toJson(),
      'playlist_id': instance.playlistId,
    };

Track _$TrackFromJson(Map<String, dynamic> json) => Track(
      id: json['id'] as String?,
      name: json['name'] as String?,
      durationMs: (json['duration_ms'] as num?)?.toInt(),
      isPlayable: json['is_playable'] as bool?,
      explicit: json['explicit'] as bool?,
      popularity: (json['popularity'] as num?)?.toInt(),
      album: json['album'] == null
          ? null
          : Album.fromJson(json['album'] as Map<String, dynamic>),
      artists: (json['artists'] as List<dynamic>?)
              ?.map((e) =>
                  e == null ? null : Artist.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TrackToJson(Track instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'duration_ms': instance.durationMs,
      'is_playable': instance.isPlayable,
      'explicit': instance.explicit,
      'popularity': instance.popularity,
      'album': instance.album?.toJson(),
      'artists': instance.artists.map((e) => e?.toJson()).toList(),
    };

Album _$AlbumFromJson(Map<String, dynamic> json) => Album(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => Image.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AlbumToJson(Album instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'images': instance.images.map((e) => e.toJson()).toList(),
    };

Artist _$ArtistFromJson(Map<String, dynamic> json) => Artist(
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$ArtistToJson(Artist instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
