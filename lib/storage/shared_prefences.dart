import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static final SharedPrefsService _instance = SharedPrefsService._internal();

  factory SharedPrefsService() {
    return _instance;
  }

  SharedPrefsService._internal();

  SharedPreferences? _prefs;

  Future<SharedPreferences> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<void> saveScore(int index) async {
    await _prefs?.setInt('score', index);
  }

  Future<int?> getScore() async {

    return _prefs?.getInt('score');
  }
}
