class BasicResponse<T> {
  final int code;
  final String message;
  final T? data;

  BasicResponse({required this.code, required this.message, this.data});

  factory BasicResponse.fromJson(
    Map<String, dynamic> json, {
    T Function(Object? json)? fromJson,
  }) {
    return BasicResponse<T>(
      code: json['code'] as int,
      message: json['message'] as String,
      data:
          json["data"] != null && fromJson != null
              ? fromJson(json["data"])
              : null,
    );
  }

  Map<String, dynamic> toMap() => {
    "code": code,
    "message": message,
    "data": data,
  };
}
