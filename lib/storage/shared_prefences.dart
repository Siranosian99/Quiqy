import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static final SharedPrefsService  _instance = SharedPrefsService._internal();
  factory SharedPrefsService (){
    _instance.init();
    return _instance;
  }
  SharedPrefsService._internal();
  SharedPreferences? _prefs;

  Future<void> init()async{
    if(_prefs !=null){
    _prefs  = await SharedPreferences.getInstance();
  }}

  Future<void> saveScore(int index) async {
    // wait until _prefs is ready (optional)
    while (_prefs == null) {
      await Future.delayed(Duration(milliseconds: 10));
    }
    await _prefs!.setInt('score', index);
  }

  Future<int?> getScore() async {
    while (_prefs == null) {
      await Future.delayed(Duration(milliseconds: 10));
    }
    return _prefs!.getInt('score');
  }
}

