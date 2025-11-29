import 'dart:convert';

class UserDataResponse {
  UserData data;

  UserDataResponse({
    required this.data,
  });

  factory UserDataResponse.fromJson(String str) =>
      UserDataResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserDataResponse.fromMap(Map<String, dynamic> json) =>
      UserDataResponse(
        data: UserData.fromMap(json["data"]),
      );

  Map<String, dynamic> toMap() => {
        "data": data.toMap(),
      };
}

class UserData {
  String id;
  String name;
  String email;

  UserData({
    required this.id,
    required this.name,
    required this.email,
  });

  factory UserData.fromJson(String str) => UserData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserData.fromMap(Map<String, dynamic> json) => UserData(
        id: json["id"],
        name: json["name"],
        email: json["email"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "email": email,
      };
}
