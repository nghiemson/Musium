import 'package:musium/core/dio/common_model/api_response.dart';
import 'package:musium/core/dio/dio.dart';
import 'package:musium/core/dio/endpoints.dart';
import 'package:musium/features/playlist/entity/playlist_response.dart';

mixin ILibraryRepository {
  Future<ApiResponse<PlaylistResponse>?> getPlaylist(Map<String, dynamic> data);
}

class LibraryRepository implements ILibraryRepository {
  final ApiClient _apiClient;

  LibraryRepository(this._apiClient);

  @override
  Future<ApiResponse<PlaylistResponse>?> getPlaylist(
      Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.get(Endpoints.playlists, param: data);
      return ApiResponse<PlaylistResponse>(
        data: PlaylistResponse.fromJson(response.data['data']),
      );
    } catch (e) {
      rethrow;
    }
  }
}