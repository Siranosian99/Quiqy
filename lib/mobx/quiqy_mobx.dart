import 'package:mobx/mobx.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../storage/shared_prefences.dart';
part 'quiqy_mobx.g.dart';

class QuiqyStore = _QuiqyStore with _$QuiqyStore;

abstract class _QuiqyStore with Store {
  @observable
  int index = 0;
  @observable
  int score = 0;

  @action
  void increaseIndex() {
    index++;
    SharedPrefsService().saveScore(index);
    print("Increase index:$index");
  }

  @action
  void resetIndex() {
    index = 0;
    print("Reset index:$index");
    SharedPrefsService().saveScore(index);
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
