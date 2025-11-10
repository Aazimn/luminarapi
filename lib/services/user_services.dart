import 'dart:convert';
import 'package:luminarapi/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

// import '../models/User.dart' hide User;


class UserService {
  static const String _userKey = 'user_data';

  /// Save user session to SharedPreferences
  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = userToJson(user);
    await prefs.setString(_userKey, userJson);
  }

  /// Retrieve the current user from SharedPreferences
  Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null && userJson.isNotEmpty) {
      return userFromJson(userJson);
    }
    return null;
  }

  /// Check if a user is currently logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_userKey);
  }

  /// Get only the access token
  Future<String?> getAccessToken() async {
    final user = await getUser();
    return user?.access;
  }

  /// Get only the refresh token
  Future<String?> getRefreshToken() async {
    final user = await getUser();
    return user?.refresh;
  }

  /// Clear all user data and logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}