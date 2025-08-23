import 'package:json_annotation/json_annotation.dart';
import 'package:musium/core/dio/common_model/pagination_model.dart';
import 'package:musium/features/playlist/entity/playlist_model.dart';

part 'playlist_response.g.dart';

@JsonSerializable()
class PlaylistResponse {
  PaginationModel? pagination;
  List<PlaylistModel>? playlists;



  PlaylistResponse({
    this.pagination,
    this.playlists = const [],
  });

  factory PlaylistResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaylistResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistResponseToJson(this);
}