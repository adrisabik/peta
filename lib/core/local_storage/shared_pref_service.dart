import 'package:peta_mobile/core/local_storage/shared_pref_key.dart';
import 'package:peta_mobile/core/models/user_data.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SharedPreferenceService {
  Future<void> setSharedPreference(String key, String value);
  Future<String?> getSharedPreference(String key);
  Future<void> clearSharedPreference(String key);
  Future<void> clearAllSecureStorage();
  Future<void> clearSecureStorage(String key);
  Future<UserData> getUserData();
}

class SharedPreferenceServiceImpl implements SharedPreferenceService {
  const SharedPreferenceServiceImpl(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  @override
  Future<void> clearAllSecureStorage() {
    return _secureStorage.deleteAll();
  }

  @override
  Future<void> clearSecureStorage(String key) {
    return _secureStorage.delete(key: key);
  }

  @override
  Future<void> clearSharedPreference(String key) {
    return _secureStorage.delete(key: key);
  }

  @override
  Future<String?> getSharedPreference(String key) {
    return _secureStorage.read(key: key);
  }

  @override
  Future<void> setSharedPreference(String key, String value) {
    return _secureStorage.write(key: key, value: value);
  }

  @override
  Future<UserData> getUserData() async {
    try {
      var userDataJson =
          await _secureStorage.read(key: AppSharedPrefKey.userProfileKey);
      if (userDataJson == null) {
        throw Exception('User data not found');
      }
      return UserData.fromJson(userDataJson);
    } catch (e) {
      throw Exception('User data not found');
    }
  }

  factory SharedPreferenceServiceImpl.create() {
    return const SharedPreferenceServiceImpl(FlutterSecureStorage());
  }
}
