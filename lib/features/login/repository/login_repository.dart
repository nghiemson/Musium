import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:musium/core/common_layouts/common_dialog.dart';
import 'package:musium/core/dio/common_model/api_response.dart';
import 'package:musium/core/dio/dio.dart';
import 'package:musium/core/dio/endpoints.dart';
import 'package:musium/features/login/entity/login_response_model.dart';

mixin ILoginRepository {
  Future<ApiResponse<LoginResponseModel>?> login({
    required String username,
    required String password,
  });

  Future<bool?> signup({
    required String username,
    required String password,
    required String email,
  });
}

class LoginRepository implements ILoginRepository {
  final ApiClient _apiClient;

  LoginRepository(this._apiClient);

  @override
  Future<ApiResponse<LoginResponseModel>?> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(Endpoints.login, data: {
        'username': username,
        'password': password,
      });
      await EasyLoading.dismiss();
        return ApiResponse<LoginResponseModel>(
          data: LoginResponseModel.fromJson(response.data['data']),
        );
    } on DioException catch (e) {
      await EasyLoading.dismiss();
      CommonDialog.show(json.decode(e.response.toString())['message']);
      return null;
    }
  }

  @override
  Future<bool?> signup({
    required String username,
    required String password,
    required String email,
  }) async {
    try {
      final response = await _apiClient.post(Endpoints.register, data: {
        'username': username,
        'password': password,
        'email': email,
      });
      return response.data['success'] ?? false;
    } on DioException catch (e) {
      await EasyLoading.dismiss();
      CommonDialog.show(json.decode(e.response.toString())['message']);
      return null;
    }
  }
}
