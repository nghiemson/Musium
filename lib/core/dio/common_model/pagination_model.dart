import 'package:json_annotation/json_annotation.dart';

part 'pagination_model.g.dart';

@JsonSerializable()
class PaginationModel {
  int? current_page;
  int? total_pages;
  int? total_count;
  int? limit;
  bool? has_next;
  bool? has_prev;



  PaginationModel({
    this.current_page = 1,
    this.total_pages = 1,
    this.total_count = 0,
    this.limit = 10,
    this.has_next = false,
    this.has_prev = false,

  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationModelToJson(this);
}