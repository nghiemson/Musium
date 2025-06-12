import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:musium/core/database/local_storage.dart';
import 'package:musium/core/dio/common_model/api_response.dart';
import 'package:musium/core/dio/common_model/login_model.dart';
import 'package:musium/core/dio/exceptions/server_exception.dart';
import 'package:musium/core/services/storage_service.dart';
import 'package:musium/core/utils/constants.dart';


class SavisInterceptors extends InterceptorsWrapper {
  // ignore: unused_field
  final LocalStorageImpl _localStorage;
  final StorageService _secureStorage = StorageService();

  SavisInterceptors(this._localStorage);

  @override
  Future<RequestOptions> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    super.onRequest(options, handler);
    FocusScope.of(Get.context!).requestFocus(FocusNode());
    final RefreshTokenImpl _refreshTokenImpl = RefreshTokenImpl();
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    // final String lang = await _localStorage.get(PrefKeys.LANGUAGE) ?? '';
    final headers = <String, dynamic>{};
    // headers['Content-Language'] = lang;
    /// Check if the token is expired or not

    // if (JwtDecoder.tryDecode(token) != null) {
    //   if (JwtDecoder.isExpired(token)) {
    //     /// Refresh token and information
    //     await _refreshTokenImpl.getRefreshToken();
    //   }
    // }

    /// Check if token is not empty
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
      // if (Constant.apiKey.isNotEmpty) {
      //   headers['apikey'] = Constant.apiKey;
      // }
    }
    options.headers.addAll(headers);

    return options;
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    ServerExceptionError.withError(error: err);
    super.onError(err, handler);
  }
}

/// Check and refresh token
class RefreshTokenImpl {
  final LocalStorageImpl localStorageImpl = LocalStorageImpl();
  final StorageService _secureStorage = StorageService();

  /// Get refresh token from API
  // Future<bool> getRefreshToken() async {
  //   final Dio _dioClient = Dio();
  //   _dioClient.options.baseUrl = Constants.baseUrl;
  //   _dioClient.options.connectTimeout = const Duration(minutes: 3);
  //   _dioClient.options.receiveTimeout = const Duration(minutes: 3);
  //
  //   final String _refreshToken =
  //       await _secureStorage.readData(key: KeysSecure.REFRESH_TOKEN) ?? '';
  //   try {
  //     final res = await _dioClient
  //         .get<dynamic>('/api/v1/auth/$_refreshToken/refreshtoken');
  //
  //     final ApiResponse<LoginModel> _refreshData =
  //     ApiResponse<LoginModel>.fromJson(res.data);
  //
  //     await refreshInfo(_refreshData);
  //
  //     return true;
  //   } on DioException catch (e) {
  //     logger.e(e);
  //
  //     return false;
  //   } catch (e) {
  //     logger.e(e);
  //
  //     return false;
  //   }
  // }

  /// Save this session access token
  // Future<void> saveToken(String token) async {
  //   await _secureStorage.saveData(key: KeysSecure.TOKEN, value: token);
  // }

  /// Save this session refresh token
  // Future<void> saveRefreshToken(String refreshToken) async {
  //   await _secureStorage.saveData(
  //     key: KeysSecure.REFRESH_TOKEN,
  //     value: refreshToken,
  //   );
  // }

  /// refresh token info
  // Future<void> refreshInfo(ApiResponse<LoginModel> refreshUser) async {
  //   await saveToken(refreshUser.data.permissionToken ?? '');
  //   await saveRefreshToken(refreshUser.data.refreshToken ?? '');
  // }
}

const String authorization = 'Authorization';
const String bearer = 'Bearer';
const String apiKey = 'apikey';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final StorageService _secureStorage = StorageService();
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    options.headers[authorization] = '$bearer $token';
    // if (Constant.apiKey.isNotEmpty) {
    //   options.headers[apiKey] = Constant.apiKey;
    // }
    // options.headers['Content-Type'] = 'application/json';

    return super.onRequest(options, handler);
  }
}