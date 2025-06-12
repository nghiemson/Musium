import 'package:json_annotation/json_annotation.dart';

part 'user_info_model.g.dart';

@JsonSerializable()
class UserInfoModel {
  @JsonKey(name: 'id')
  String? id;
  @JsonKey(name: 'userId')
  String? userId;
  @JsonKey(name: 'userName')
  String? userName;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'email')
  String? email;
  @JsonKey(name: 'phoneNumber')
  String? phoneNumber;
  @JsonKey(name: 'gender')
  int? gender;
  @JsonKey(name: 'supplyDate')
  String? supplyDate;
  @JsonKey(name: 'supplyPlace')
  String? supplyPlace;
  @JsonKey(name: 'birthday')
  String? birthday;
  @JsonKey(name: 'position')
  String? position;
  @JsonKey(name: 'createdDate')
  String? createdDate;
  @JsonKey(name: 'identityType')
  String? identityType;
  @JsonKey(name: 'identityNumber')
  String? identityNumber;

  UserInfoModel();

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}
