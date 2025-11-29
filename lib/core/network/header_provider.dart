import 'package:peta_mobile/core/local_storage/shared_pref_key.dart';
import 'package:peta_mobile/core/local_storage/shared_pref_service.dart';

abstract class HeaderProvider {
  Future<Map<String, String>> get headers;
  Future<Map<String, String>> get emptyHeaders;
}

class AppHeaderProvider implements HeaderProvider {
  final SharedPreferenceService _sharedPreferenceService;

  const AppHeaderProvider(this._sharedPreferenceService);

  @override
  Future<Map<String, String>> get headers async {
    final accessToken = await _sharedPreferenceService.getSharedPreference(
      AppSharedPrefKey.tokenKey,
    );

    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Connection': 'keep-alive',
      'Authorization': 'Bearer $accessToken',
    };
    return headers;
  }

  @override
  Future<Map<String, String>> get emptyHeaders async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Connection': 'keep-alive',
    };
    return headers;
  }

  factory AppHeaderProvider.create() {
    return AppHeaderProvider(SharedPreferenceServiceImpl.create());
  }
}

// class UserAgentProvider {
//   const UserAgentProvider();

//   Future<String> get userAgent async {
//     final packageInfo = await PackageInfo.fromPlatform();
//     final appName = packageInfo.appName;
//     final version = packageInfo.version;

//     final deviceInfo = DeviceInfoPlugin();
//     final String deviceInformation;
//     final String operatingSystemVersion;
//     if (Platform.isAndroid) {
//       final androidInfo = await deviceInfo.androidInfo;
//       deviceInformation = androidInfo.model;
//       operatingSystemVersion = androidInfo.version.release;
//     } else if (Platform.isIOS) {
//       final iOSInfo = await deviceInfo.iosInfo;
//       deviceInformation = iOSInfo.utsname.machine ?? "Unknown";
//       operatingSystemVersion = iOSInfo.systemVersion ?? "Unknown OS Version";
//     } else {
//       deviceInformation = "Unknown";
//       operatingSystemVersion = "Unknown OS Version";
//     }
//     final operatingSystem = Platform.operatingSystem;

//     return "$appName/$version $deviceInformation $operatingSystem/$operatingSystemVersion";
//   }
// }
