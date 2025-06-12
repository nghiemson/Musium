import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/snackbar_component.dart';
import 'package:musium/core/services/storage_service.dart';
import 'package:musium/core/utils/constants.dart';

class ServerExceptionError implements Exception {
  String _errorMessage = '';
  final StorageService _secureStorage = StorageService();

  // final EventBus eventBus;

  ServerExceptionError.withError({
    required DioException error,
    // required this.eventBus,
  }) {
    _handleError(error);
  }

  Future<dynamic> _handleError(DioException error) async {
    switch (error.type) {
      case DioExceptionType.cancel:
        _errorMessage = 'Request was cancelled';
        break;
      case DioExceptionType.connectionTimeout:
        _errorMessage = 'Connection timeout';
        break;
      case DioExceptionType.unknown:
        _errorMessage = 'Connection failed due to internet connection';
        break;
      case DioExceptionType.receiveTimeout:
        _errorMessage = 'Receive timeout in connection';
        break;
      case DioExceptionType.badResponse:
        final int statusCode = error.response?.statusCode ?? 0;
        if (statusCode == ErrorCode.SERVER_ERROR) {
          await SnackBarComponent.showError('Server error');

          return;
        }
        // if (statusCode == ErrorCode.TOKEN_EXPIRE) {
        //   final bool _refreshResult =
        //   await RefreshTokenImpl().getRefreshToken();
        //
        //   if (!_refreshResult) {
        //     await _secureStorage.deleteData(key: KeysSecure.TOKEN);
        //     await _secureStorage.deleteData(key: LocalStorageKey.EXPIRED_TIME);
        //     await _secureStorage.deleteData(key: KeysSecure.REFRESH_TOKEN);
        //     await Get.offAllNamed<dynamic>(AppRoutes.splash_screen);
        //   }
        //
        //   return;
        // }
        _errorMessage =
        "Received invalid status code: ${error.response?.statusCode ?? ""}";
        break;
      case DioExceptionType.sendTimeout:
        _errorMessage = 'Receive timeout in send request';
        break;
      default:
        break;
    }

    return _errorMessage;
  }
}
