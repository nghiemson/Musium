import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:musium/core/dio/common_model/pagination_model.dart';
import 'package:musium/features/playlist/entity/playlist_model.dart';

part 'tracks_response.g.dart';

@JsonSerializable()
class TracksResponse {
  PaginationModel? pagination;
  List<TrackItem>? tracks;

  TracksResponse({
    this.pagination,
    this.tracks = const [],
  });

  factory TracksResponse.fromJson(Map<String, dynamic> json) =>
      _$TracksResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TracksResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class TrackItem {
  final Track track;
  @JsonKey(name: 'playlist_id')
  final String playlistId;

  TrackItem({
    required this.track,
    required this.playlistId,
  });

  factory TrackItem.fromJson(Map<String, dynamic> json) =>
      _$TrackItemFromJson(json);

  Map<String, dynamic> toJson() => _$TrackItemToJson(this);
}

@CopyWith()
@JsonSerializable(explicitToJson: true)
class Track {
  final String? id;
  final String? name;
  @JsonKey(name: 'duration_ms')
  final int? durationMs;
  @JsonKey(name: 'is_playable')
  final bool? isPlayable;
  final bool? explicit;
  final int? popularity;
  final Album? album;
  final List<Artist?> artists;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isSelected;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isMatched;

  Track({
    this.id,
    this.name,
    this.durationMs,
    this.isPlayable,
    this.explicit,
    this.popularity,
    this.album,
    this.artists = const [],
    this.isSelected = false,
    this.isMatched = false,
  });

  factory Track.fromJson(Map<String, dynamic> json) => _$TrackFromJson(json);

  Map<String, dynamic> toJson() => _$TrackToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Album {
  final String? id;
  final String? name;
  final List<Image> images;

  Album({
    this.id = '',
    this.name = '',
    this.images = const [],
  });

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumToJson(this);
}

@JsonSerializable()
class Artist {
  final String id;
  final String name;

  Artist({
    required this.id,
    required this.name,
  });

  factory Artist.fromJson(Map<String, dynamic> json) => _$ArtistFromJson(json);

  Map<String, dynamic> toJson() => _$ArtistToJson(this);
}
