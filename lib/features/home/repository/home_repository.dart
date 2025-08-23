
import 'package:musium/core/dio/common_model/api_response.dart';
import 'package:musium/core/dio/dio.dart';
import 'package:musium/core/dio/endpoints.dart';
import 'package:musium/features/playlist/entity/tracks_response.dart';

mixin IHomeRepository {
  Future<ApiResponse<TracksResponse>?> getTracks(Map<String, dynamic> data);
}

class HomeRepository implements IHomeRepository {
  final ApiClient _apiClient;

  HomeRepository(this._apiClient);

  @override
  Future<ApiResponse<TracksResponse>?> getTracks(
      Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.get(Endpoints.tracks, param: data);
      return ApiResponse<TracksResponse>(
        data: TracksResponse.fromJson(response.data['data']),
      );
    } catch (e) {
      rethrow;
    }
  }
}
