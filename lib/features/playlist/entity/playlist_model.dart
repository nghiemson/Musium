import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_model.g.dart';

@CopyWith()
@JsonSerializable()
class PlaylistModel {
  String? name;
  String? id;
  String? description;
  List<Image>? images;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isSelected;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isMatched;


  PlaylistModel({
    this.name = '',
    this.id = '',
    this.description = '',
    this.images = const [],
    this.isSelected = false,
    this.isMatched = false
  });

  factory PlaylistModel.fromJson(Map<String, dynamic> json) =>
      _$PlaylistModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistModelToJson(this);
}

@JsonSerializable()
class Image {
  String? url;

  Image({
    this.url = '',
  });

  factory Image.fromJson(Map<String, dynamic> json) =>
      _$ImageFromJson(json);

  Map<String, dynamic> toJson() => _$ImageToJson(this);
}