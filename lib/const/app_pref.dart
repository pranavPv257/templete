import 'package:shared_preferences/shared_preferences.dart';

class AppPref {
  static const _userToken = "userToken";
  static const String _country = 'country';
  static const _fcmToken = "fcmToken";
  static const _isFirstTime = "isFirstTime";
  static const _latitude = "latitude";
  static const _longitude = "longitude";
  static late SharedPreferences _preference;

  static DateTime now = DateTime.now();

  void reloadPreference() async {
    await _preference.reload();
  }

  static Future<void> init() async {
    _preference = await SharedPreferences.getInstance();
  }

  static Future<void> clear() async {
    await _preference.clear();
    // Get.offAllNamed(RouteGenerate.splashScreen);
  }

  static String get userToken => _preference.getString(_userToken) ?? "";
  static set userToken(String value) => _preference.setString(_userToken, value);

  static String get userName => _preference.getString("userName") ?? "";
  static set userName(String value) => _preference.setString("userName", value);

  static String get userImage => _preference.getString("userImage") ?? "";
  static set userImage(String value) => _preference.setString("userImage", value);

  static String get userRole => _preference.getString("userRole") ?? "";
  static set userRole(String value) => _preference.setString("userRole", value);

  //country
  static String get country => _preference.getString(_country) ?? "";
  static set country(String value) => _preference.setString(_country, value);

  // FCM token
  static String get fcmToken => _preference.getString(_fcmToken) ?? "";
  static set fcmToken(String value) => _preference.setString(_fcmToken, value);
  // Login status
  static bool get isFirstTime => _preference.getBool(_isFirstTime) ?? false;
  static set isFirstTime(bool value) => _preference.setBool(_isFirstTime, value);

  // Latitude
  static double get latitude => _preference.getDouble(_latitude) ?? 0.0;
  static set latitude(double value) => _preference.setDouble(_latitude, value);

  // Longitude
  static double get longitude => _preference.getDouble(_longitude) ?? 0.0;

  static set longitude(double value) => _preference.setDouble(_longitude, value);
}
