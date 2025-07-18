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

  Future<void> saveScore(int score) async {
    await init();
    await _prefs?.setInt('score', score);
  }

  Future<int?> getScore() async {
    await init();
    return _prefs?.getInt('score');
  }
  Future<void> saveType(String type) async {
    await init();
    await _prefs?.setString('type', type);
  }

  Future<String?> getType() async {
    await init();
    return _prefs?.getString('type');
  }
  Future<void> saveDifficult(String diff) async {
    await init();
    await _prefs?.setString('diff', diff);
  }

  Future<String?> getDifficult() async {
    await init();
    return _prefs?.getString('diff');
  }
}
