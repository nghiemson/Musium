// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    LoginResponseModel()
      ..token = json['token'] as String?
      ..expires_in = (json['expires_in'] as num?)?.toInt()
      ..username = json['username'] as String?
      ..email = json['email'] as String?;

Map<String, dynamic> _$LoginResponseModelToJson(LoginResponseModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expires_in': instance.expires_in,
      'username': instance.username,
      'email': instance.email,
    };
