import 'package:musium/core/dio/common_model/api_response.dart';
import 'package:musium/core/dio/dio.dart';
import 'package:musium/core/dio/endpoints.dart';
import 'package:musium/features/playlist/entity/tracks_response.dart';

mixin IPlaylistRepository {
  Future<ApiResponse<TracksResponse>?> getTracks(Map<String, dynamic> data, String? path);
}

class PlaylistRepository implements IPlaylistRepository {
  final ApiClient _apiClient;

  PlaylistRepository(this._apiClient);

  @override
  Future<ApiResponse<TracksResponse>?> getTracks(
      Map<String, dynamic> data, String? path) async {
    try {
      final response = await _apiClient.get(path != null ? '${Endpoints.tracks}/$path' : Endpoints.tracks, param: data);
      return ApiResponse<TracksResponse>(
        data: TracksResponse.fromJson(response.data['data']),
      );
    } catch (e) {
      rethrow;
    }
  }
}
