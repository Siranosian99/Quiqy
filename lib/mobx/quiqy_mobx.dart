import 'package:mobx/mobx.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuiqyStore = _QuiqyStore with _$QuiqyStore;

abstract class _QuiqyStore with Store {
  @observable
  int index = 0;
  @observable
  int score = 0;

  @action
  void increaseIndex() {
    index++;
    SharedPreferences.getInstance().
  }

  @action
  void resetIndex() {
    index = 0;
  }

  @action
  void increaseScore() {
    score++;
  }

  @action
  void resetScore() {
    score = 0;
  }
}
