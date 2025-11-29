import 'dart:convert';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class HeaderMenu {
  String moduleId;
  String moduleName;
  String? moduleUrl;
  String moduleIcon;
  int moduleSort;
  int moduleIsHeader;

  HeaderMenu({
    required this.moduleId,
    required this.moduleName,
    this.moduleUrl,
    required this.moduleIcon,
    required this.moduleSort,
    required this.moduleIsHeader,
  });

  factory HeaderMenu.fromJson(String str) =>
      HeaderMenu.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory HeaderMenu.fromMap(Map<String, dynamic> json) => HeaderMenu(
        moduleId: AppResponseParser.parseString(json["module_id"]),
        moduleName: AppResponseParser.parseString(json["module_name"]),
        moduleUrl: AppResponseParser.parseNullableString(json["module_url"]),
        moduleIcon: AppResponseParser.parseString(json["module_icon"]),
        moduleSort: AppResponseParser.parseInt(json["module_sort"]),
        moduleIsHeader: AppResponseParser.parseInt(json["module_is_header"]),
      );

  Map<String, dynamic> toMap() => {
        "module_id": moduleId,
        "module_name": moduleName,
        "module_url": moduleUrl,
        "module_icon": moduleIcon,
        "module_sort": moduleSort,
        "module_is_header": moduleIsHeader,
      };
}

class Role {
  String roleId;
  String roleStatus;
  String roleName;
  String roleGetDashboard;
  List<HeaderMenu> headerMenus;
  List<dynamic> moduleNoHeader;

  Role({
    required this.roleId,
    required this.roleStatus,
    required this.roleName,
    required this.roleGetDashboard,
    required this.headerMenus,
    required this.moduleNoHeader,
  });

  factory Role.fromJson(String str) => Role.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Role.fromMap(Map<String, dynamic> json) => Role(
        roleId: AppResponseParser.parseString(json["role_id"]),
        roleStatus: AppResponseParser.parseString(json["role_status"]),
        roleName: AppResponseParser.parseString(json["role_name"]),
        roleGetDashboard:
            AppResponseParser.parseString(json["role_get_dashboard"]),
        headerMenus: json["header_menus"] != null
            ? List<HeaderMenu>.from(
                json["header_menus"].map((x) => HeaderMenu.fromMap(x)))
            : [],
        moduleNoHeader: json["module_no_header"] != null
            ? List<dynamic>.from(json["module_no_header"].map((x) => x))
            : [],
      );

  Map<String, dynamic> toMap() => {
        "role_id": roleId,
        "role_status": roleStatus,
        "role_name": roleName,
        "role_get_dashboard": roleGetDashboard,
        "header_menus": List<dynamic>.from(headerMenus.map((x) => x.toMap())),
        "module_no_header": List<dynamic>.from(moduleNoHeader.map((x) => x)),
      };
}

class LoginResponse {
  String userId;
  int userStatus;
  String userRefParam;
  String roleId;
  String userUniqName;
  String userEmail;
  String userPhoto;
  Role role;
  String accessToken;
  String tokenType;

  LoginResponse({
    required this.userId,
    required this.userStatus,
    required this.userRefParam,
    required this.roleId,
    required this.userUniqName,
    required this.userEmail,
    required this.userPhoto,
    required this.role,
    required this.accessToken,
    required this.tokenType,
  });

  factory LoginResponse.fromJson(String str) =>
      LoginResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LoginResponse.fromMap(Map<String, dynamic> json) => LoginResponse(
        userId: AppResponseParser.parseString(json["user_id"]),
        userStatus: AppResponseParser.parseInt(json["user_status"]),
        userRefParam: AppResponseParser.parseString(json["user_ref_param"]),
        roleId: AppResponseParser.parseString(json["role_id"]),
        userUniqName: AppResponseParser.parseString(json["user_uniq_name"]),
        userEmail: AppResponseParser.parseString(json["user_email"]),
        userPhoto: AppResponseParser.parseString(json["user_photo"]),
        role: json["role"] != null
            ? Role.fromMap(json["role"])
            : Role(
                roleId: "",
                roleStatus: "",
                roleName: "",
                roleGetDashboard: "",
                headerMenus: [],
                moduleNoHeader: [],
              ),
        accessToken: AppResponseParser.parseString(json["access_token"]),
        tokenType: AppResponseParser.parseString(json["token_type"]),
      );

  Map<String, dynamic> toMap() => {
        "user_id": userId,
        "user_status": userStatus,
        "user_ref_param": userRefParam,
        "role_id": roleId,
        "user_uniq_name": userUniqName,
        "user_email": userEmail,
        "user_photo": userPhoto,
        "role": role.toMap(),
        "access_token": accessToken,
        "token_type": tokenType,
      };
}
