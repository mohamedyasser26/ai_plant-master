import 'dart:async' show Future;
import 'package:ai/core/componat.dart';
import 'package:ai/modules/login/pages/login_screen.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class PreferenceUtils {
  static late SharedPreferences _prefs;

  // call this method from iniState() function of mainApp().
  static Future<SharedPreferences> init() async {
    _prefs = await SharedPreferences.getInstance();
    return _prefs;
  }

  //sets
  Future<bool> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);

  Future<bool> setDouble(String key, double value) async =>
      await _prefs.setDouble(key, value);

  Future<bool> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);

  Future<bool> setString(String key, String value) async =>
      await _prefs.setString(key, value);

  Future<bool> setStringList(String key, List<String> value) async =>
      await _prefs.setStringList(key, value);

  //gets
  bool? getBool(String key) => _prefs.getBool(key);

  double? getDouble(String key) => _prefs.getDouble(key);

  int? getInt(String key) => _prefs.getInt(key);

  String? getString(String key) => _prefs.getString(key);

  List<String>? getStringList(String key) => _prefs.getStringList(key);

  //deletes..
  Future<bool> remove(String key) async => await _prefs.remove(key);

  Future<bool> clear() async => await _prefs.clear();

  static dynamic getData ({
    required String key,
  })
  {
    return _prefs.get(key);
  }

  static Future<bool> saveData ({
    required String key,
    required dynamic value,
  })async
  {

    if (value is String) return await _prefs.setString(key, value);
    if (value is int) return await _prefs.setInt(key, value);
    if (value is bool) return await _prefs.setBool(key, value);

    // lw 7aga 8er keda htro7ll double
    return await _prefs.setDouble(key, value);
  }

  static Future<bool> removeData ({
    required String key,
  })async
  {
    return await _prefs.remove(key);
  }
}

String? uId ='';
void signOut(context)
{
  PreferenceUtils.removeData(key: 'uId').then((value)
  {
    if (value)
    {
      navigateAndFinish(context, LoginScreen());
    }
  });
}