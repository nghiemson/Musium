// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginationModel _$PaginationModelFromJson(Map<String, dynamic> json) =>
    PaginationModel(
      current_page: (json['current_page'] as num?)?.toInt() ?? 1,
      total_pages: (json['total_pages'] as num?)?.toInt() ?? 1,
      total_count: (json['total_count'] as num?)?.toInt() ?? 0,
      limit: (json['limit'] as num?)?.toInt() ?? 10,
      has_next: json['has_next'] as bool? ?? false,
      has_prev: json['has_prev'] as bool? ?? false,
    );

Map<String, dynamic> _$PaginationModelToJson(PaginationModel instance) =>
    <String, dynamic>{
      'current_page': instance.current_page,
      'total_pages': instance.total_pages,
      'total_count': instance.total_count,
      'limit': instance.limit,
      'has_next': instance.has_next,
      'has_prev': instance.has_prev,
    };
