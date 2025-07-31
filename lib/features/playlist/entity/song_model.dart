import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';
part 'song_model.g.dart';

@JsonSerializable()
@CopyWith()
class SongModel {
  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'id')
  String? id;

  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isSelected;
  @JsonKey(includeToJson: false, includeFromJson: false)
  bool isMatched;

  SongModel({
    this.name = '',
    this.id = '',
    this.isSelected = false,
    this.isMatched = false
  });

  factory SongModel.fromJson(Map<String, dynamic> json) =>
      _$SongModelFromJson(json);

  Map<String, dynamic> toJson() => _$SongModelToJson(this);
}