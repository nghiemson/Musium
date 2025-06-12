import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginModel {
  @JsonKey(name: 'token')
  String? token;

  @JsonKey(name: 'expiredTime')
  String? expiredTime;

  @JsonKey(name: 'userName')
  String? userName;

  @JsonKey(name: 'identityNumber')
  String? idNumber;

  @JsonKey(name: 'identityType')
  String? idType;

  LoginModel();

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

