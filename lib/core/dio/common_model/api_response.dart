class ApiResponse<T> {
  bool? success;
  String? message;
  T? data;

  ApiResponse({this.success, this.message, this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json) => ApiResponse(
        success: json['success'] as bool?,
        message: json['message'] as String?,
        data: json['data'] as T?,
      );

  factory ApiResponse.error({required T data, String message = 'Có lỗi xảy ra'}) => ApiResponse(
    success: false,
    message: message,
    data: data,
  );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data,
      };
}
