import 'package:mobx/mobx.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../storage/shared_prefences.dart';

part 'quiqy_mobx.g.dart';

class QuiqyStore = _QuiqyStore with _$QuiqyStore;

abstract class _QuiqyStore with Store {
  @observable
  int index = 0;
  @observable
  int score = 0;
  @observable
  ObservableList<QuizModel> quizs = ObservableList<QuizModel>();
  @observable
  ObservableList<String> allAnswers = ObservableList<String>();
  @observable
  String correctAnswer = '';
  @observable
  List<String> incorrectAnswers = [];
  @observable
  bool isFinished=false;

  @action
  void increaseIndex() {
    index++;
    // SharedPrefsService().saveScore(index);
  }

  @action
  void nextQuestion() {
    if (index < quizs.length - 1) {
      index++;
      setAnswers(
        quizs[index].correctAnswer ?? '',
        quizs[index].incorrectAnswers ?? [],
      );
    }
  }
@action
void finishedQuiz(){
  isFinished=true;
}
  @action
  void setQuizList(List<QuizModel> data) {
    quizs = ObservableList.of(data);
  }

  @action
  void setAnswers(String correct, List<String> incorrect) {
    correctAnswer = correct;
    incorrectAnswers = incorrect.cast<String>();

    final combined = [...incorrectAnswers, correctAnswer];
    combined.shuffle();
    allAnswers = ObservableList<String>.of(combined);
    print(allAnswers);
  }

  @action
  void resetIndex() {
    index = 0;
    print("Reset index:$index");
    // SharedPrefsService().saveScore(index);
  }

  @action
  void increaseScore() {
    score++;
    SharedPrefsService().saveScore(score);
  }

  @action
  void resetScore() {
    score = 0;
    SharedPrefsService().saveScore(score);
  }

  @action
  void decreaseScore(){
    score--;
    SharedPrefsService().saveScore(score);
  }
}
