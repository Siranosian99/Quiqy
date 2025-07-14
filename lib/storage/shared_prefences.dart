import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static final SharedPrefsService  _instance = SharedPrefsService._internal();
  factory SharedPrefsService (){
    return _instance;
  }
  SharedPrefsService._internal();
  SharedPreferences? _prefs;

  Future<void> init()async{
    _prefs  = await SharedPreferences.getInstance();
  }

  Future<int> saveScore ()async{
    return 0;
  }
  Future<int> getScore()async{
    return 0;
  }

}