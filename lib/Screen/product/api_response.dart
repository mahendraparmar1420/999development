class ApiResponse<T> {
  List<T>? data;

  ApiResponse({this.data});

  factory ApiResponse.fromJson(List<dynamic> json, T Function(dynamic) fromJson) {
    return ApiResponse(
      data: json.map((item) => fromJson(item)).toList(),
    );
  }
}
