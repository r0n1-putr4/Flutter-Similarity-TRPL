import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static late SharedPreferences prefs;

  // Inisialisasi SharedPreferences
  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveSession(
    int id,
    String name,
    String email,
    int is_admin,
  ) async {
    await prefs.setBool('is_login', true);
    await prefs.setInt('id', id);
    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setInt('is_admin',is_admin);
  }

  static String? getMail() {
    return prefs.getString('email');
  }

  static String? getFullname() {
    return prefs.getString('name');
  }

  static int? getId() {
    return prefs.getInt('id');
  }

  static int? getIsAdmin(){
    return prefs.getInt('is_admin');
  }

  static bool isLogin() {
    return prefs.getBool('is_login') ?? false;
  }

  static Future<void> logOut() async {
    await prefs.clear();
  }
}
