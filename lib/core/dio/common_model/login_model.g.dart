// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map<String, dynamic> json) => LoginModel()
  ..token = json['token'] as String?
  ..expiredTime = json['expiredTime'] as String?
  ..userName = json['userName'] as String?
  ..idNumber = json['identityNumber'] as String?
  ..idType = json['identityType'] as String?;

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expiredTime': instance.expiredTime,
      'userName': instance.userName,
      'identityNumber': instance.idNumber,
      'identityType': instance.idType,
    };
