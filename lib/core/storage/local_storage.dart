import 'dart:convert';
import 'package:azeoo_profile_app/core/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const keyUserId = 'saved_user_id';
  static const keyUserCache = 'user_cache';

  Future<void> saveUserId(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(keyUserId, id);
  }

  Future<int?> readUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(keyUserId);
  }

  Future<void> cacheUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        '$keyUserCache${user.id}', json.encode(user.toMap()));
  }

  Future<UserModel?> readCachedUser(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$keyUserCache$id');
    if (raw == null) return null;
    final map = json.decode(raw) as Map<String, dynamic>;
    return UserModel.fromMap(map);
  }
}
