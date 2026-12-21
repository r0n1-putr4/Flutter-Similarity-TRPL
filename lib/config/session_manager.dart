import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static late SharedPreferences prefs;

  // Inisialisasi SharedPreferences
  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveSession(
    int id,
    String username,
    String fullname,
    String email,
    String gambar,
  ) async {
    await prefs.setBool('is_login', true);
    await prefs.setInt('id', id);
    await prefs.setString('username', username);
    await prefs.setString('fullname', fullname);
    await prefs.setString('email', email);
    await prefs.setString('gambar', gambar);
  }

  static String? getUsername() {
    return prefs.getString('username');
  }

  static String? getFullname() {
    return prefs.getString('fullname');
  }

  static int? getId() {
    return prefs.getInt('id');
  }

  static bool isLogin() {
    return prefs.getBool('is_login') ?? false;
  }

  static Future<void> logOut() async {
    await prefs.clear();
  }
}
