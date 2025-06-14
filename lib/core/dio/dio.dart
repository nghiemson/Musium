import 'package:dio/dio.dart';
import 'package:musium/core/database/local_storage.dart';
import 'package:musium/core/dio/interceptors.dart';
import 'package:musium/core/services/storage_service.dart';
import 'package:musium/core/utils/constants.dart';

class ApiClient {
  final LocalStorageImpl localStorage;
  final StorageService _secureStorage = StorageService();
  final Dio dio;
  late MusiumInterceptors _interceptors;
  final CancelToken cancelToken = CancelToken();

  ApiClient(
      this.dio,
      this.localStorage,
      ) {
    dio.options.baseUrl = Constants.baseUrl;
    dio.options.connectTimeout = const Duration(minutes: 3);
    dio.options.receiveTimeout = const Duration(minutes: 3);
    _interceptors = MusiumInterceptors(localStorage);
    dio.interceptors.add(_interceptors);
  }

  Future<Response<dynamic>> post(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
      }) async {
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    final headers = <String, dynamic>{};
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // if (Constant.apiKey.isNotEmpty) {
    //   headers['apikey'] = Constant.apiKey;
    // }
    dio.options.headers.addAll(headers);

    return dio.post(
      path,
      queryParameters: query,
      data: data,
      cancelToken: cancelToken,
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  Future<Response<dynamic>> put(
      String path, {
        dynamic data,
      }) async {
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    final headers = <String, dynamic>{};
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // if (Constant.apiKey.isNotEmpty) {
    //   headers['apikey'] = Constant.apiKey;
    // }
    dio.options.headers.addAll(headers);

    return dio.put(
      path,
      data: data,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> delete(
      String path, {
        Map<String, dynamic>? param,
      }) async {
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    final headers = <String, dynamic>{};
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // if (Constant.apiKey.isNotEmpty) {
    //   headers['apikey'] = Constant.apiKey;
    // }
    dio.options.headers.addAll(headers);

    return dio.delete(
      path,
      queryParameters: param,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> get(
      String path, {
        Map<String, dynamic>? param,
      }) async {
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    final headers = <String, dynamic>{};
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // if (Constant.apiKey.isNotEmpty) {
    //   headers['apikey'] = Constant.apiKey;
    // }
    dio.options.headers.addAll(headers);

    return dio.get(
      path,
      queryParameters: param,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> download(
      String path,
      String savePath, {
        Map<String, dynamic>? param,
        void Function(int received, int total)? onReceiveProgress,
      }) async {
    final String token =
        await _secureStorage.readData(key: KeysSecure.TOKEN) ?? '';
    final headers = <String, dynamic>{};
    if (token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // if (Constant.apiKey.isNotEmpty) {
    //   headers['apikey'] = Constant.apiKey;
    // }
    dio.options.headers.addAll(headers);

    return dio.download(
      path,
      savePath,
      queryParameters: param,
      onReceiveProgress: onReceiveProgress,
      cancelToken: cancelToken,
    );
  }
}
