import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String userKey = 'user';
  static const String ageKey = 'age';

  // static String name = "";
  // static String age = "";

                    //SharedPreferences

  static Future<void> saveToSharedPrefs(String name, int age) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString("user", name);
    await sp.setInt(ageKey, age);
    print("StorageService: Saving to SharedPrefs: $name $age");
  }

  static Future<Map<String, dynamic>> getUserFromSharedPrefs() async {
    final sp = await SharedPreferences.getInstance();
    final name = sp.getString("user");
    final age = sp.getInt(ageKey);
    print("StorageService: Read from SharedPrefs: $name $age");
    return {'name': name, 'age': age};
  }

                         //GetStorage

  static final _box = GetStorage();

  static Future<void> saveToGetStorage(String name) async {
    await _box.write(userKey, name);
    print("StorageService: Saving to GetStorage: $name");
  }

  static Future<String?> getFromGetStorage() async {
    final name = _box.read(userKey);
    print("StorageService: Read from GetStorage: $name");
    return name;
  }

                 //FlutterSecureStorage

  static const _secureStorage = FlutterSecureStorage();

  static Future<void> saveToSecureStorage(String name) async {
    print("StorageService: Saving to SecureStorage: $name");
    await _secureStorage.write(key: userKey, value: name);
  }

  static Future<String?> getFromSecureStorage() async {
    final name = await _secureStorage.read(key: userKey);
    print("StorageService: Read from SecureStorage: $name");
    return name;
  }

                       //Hive

  static Future<void> saveToHive(String name) async {
    var box = await Hive.openBox('userBox');
    await box.put(userKey, name);
    print("StorageService: Saving to Hive: $name");
  }

  static Future<String?> getFromHive() async {
    var box = await Hive.openBox('userBox');
    final name = box.get(userKey);
    print("StorageService: Read from Hive: $name");
    return name;
  }

  static Future<void> clearAllStorage() async {
    print("StorageService: Clearing all storages...");
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      await _box.erase();
      await _secureStorage.deleteAll();
      var box = await Hive.openBox('userBox');
      await box.clear();
      print("StorageService: All storages cleared successfully");
    } catch (e) {
      print("StorageService: Error clearing storage: $e");
    }
  }
}
