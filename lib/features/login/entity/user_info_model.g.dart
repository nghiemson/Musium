// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoModel _$UserInfoModelFromJson(Map<String, dynamic> json) =>
    UserInfoModel()
      ..id = json['id'] as String?
      ..userId = json['userId'] as String?
      ..userName = json['userName'] as String?
      ..name = json['name'] as String?
      ..email = json['email'] as String?
      ..phoneNumber = json['phoneNumber'] as String?
      ..gender = (json['gender'] as num?)?.toInt()
      ..supplyDate = json['supplyDate'] as String?
      ..supplyPlace = json['supplyPlace'] as String?
      ..birthday = json['birthday'] as String?
      ..position = json['position'] as String?
      ..createdDate = json['createdDate'] as String?
      ..identityType = json['identityType'] as String?
      ..identityNumber = json['identityNumber'] as String?;

Map<String, dynamic> _$UserInfoModelToJson(UserInfoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'name': instance.name,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'gender': instance.gender,
      'supplyDate': instance.supplyDate,
      'supplyPlace': instance.supplyPlace,
      'birthday': instance.birthday,
      'position': instance.position,
      'createdDate': instance.createdDate,
      'identityType': instance.identityType,
      'identityNumber': instance.identityNumber,
    };
