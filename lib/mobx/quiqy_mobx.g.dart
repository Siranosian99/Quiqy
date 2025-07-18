// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiqy_mobx.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$QuiqyStore on _QuiqyStore, Store {
  late final _$indexAtom = Atom(name: '_QuiqyStore.index', context: context);

  @override
  int get index {
    _$indexAtom.reportRead();
    return super.index;
  }

  @override
  set index(int value) {
    _$indexAtom.reportWrite(value, super.index, () {
      super.index = value;
    });
  }

  late final _$scoreAtom = Atom(name: '_QuiqyStore.score', context: context);

  @override
  int get score {
    _$scoreAtom.reportRead();
    return super.score;
  }

  @override
  set score(int value) {
    _$scoreAtom.reportWrite(value, super.score, () {
      super.score = value;
    });
  }

  late final _$quizsAtom = Atom(name: '_QuiqyStore.quizs', context: context);

  @override
  ObservableList<QuizModel> get quizs {
    _$quizsAtom.reportRead();
    return super.quizs;
  }

  @override
  set quizs(ObservableList<QuizModel> value) {
    _$quizsAtom.reportWrite(value, super.quizs, () {
      super.quizs = value;
    });
  }

  late final _$allAnswersAtom = Atom(
    name: '_QuiqyStore.allAnswers',
    context: context,
  );

  @override
  ObservableList<String> get allAnswers {
    _$allAnswersAtom.reportRead();
    return super.allAnswers;
  }

  @override
  set allAnswers(ObservableList<String> value) {
    _$allAnswersAtom.reportWrite(value, super.allAnswers, () {
      super.allAnswers = value;
    });
  }

  late final _$correctAnswerAtom = Atom(
    name: '_QuiqyStore.correctAnswer',
    context: context,
  );

  @override
  String get correctAnswer {
    _$correctAnswerAtom.reportRead();
    return super.correctAnswer;
  }

  @override
  set correctAnswer(String value) {
    _$correctAnswerAtom.reportWrite(value, super.correctAnswer, () {
      super.correctAnswer = value;
    });
  }

  late final _$incorrectAnswersAtom = Atom(
    name: '_QuiqyStore.incorrectAnswers',
    context: context,
  );

  @override
  List<String> get incorrectAnswers {
    _$incorrectAnswersAtom.reportRead();
    return super.incorrectAnswers;
  }

  @override
  set incorrectAnswers(List<String> value) {
    _$incorrectAnswersAtom.reportWrite(value, super.incorrectAnswers, () {
      super.incorrectAnswers = value;
    });
  }

  late final _$isFinishedAtom = Atom(
    name: '_QuiqyStore.isFinished',
    context: context,
  );

  @override
  bool get isFinished {
    _$isFinishedAtom.reportRead();
    return super.isFinished;
  }

  @override
  set isFinished(bool value) {
    _$isFinishedAtom.reportWrite(value, super.isFinished, () {
      super.isFinished = value;
    });
  }

  late final _$_QuiqyStoreActionController = ActionController(
    name: '_QuiqyStore',
    context: context,
  );

  @override
  void increaseIndex() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.increaseIndex',
    );
    try {
      return super.increaseIndex();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void nextQuestion() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.nextQuestion',
    );
    try {
      return super.nextQuestion();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void finishedQuiz() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.finishedQuiz',
    );
    try {
      return super.finishedQuiz();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setQuizList(List<QuizModel> data) {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.setQuizList',
    );
    try {
      return super.setQuizList(data);
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setAnswers(String correct, List<String> incorrect) {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.setAnswers',
    );
    try {
      return super.setAnswers(correct, incorrect);
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void resetIndex() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.resetIndex',
    );
    try {
      return super.resetIndex();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void increaseScore() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.increaseScore',
    );
    try {
      return super.increaseScore();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void resetScore() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.resetScore',
    );
    try {
      return super.resetScore();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void decreaseScore() {
    final _$actionInfo = _$_QuiqyStoreActionController.startAction(
      name: '_QuiqyStore.decreaseScore',
    );
    try {
      return super.decreaseScore();
    } finally {
      _$_QuiqyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
index: ${index},
score: ${score},
quizs: ${quizs},
allAnswers: ${allAnswers},
correctAnswer: ${correctAnswer},
incorrectAnswers: ${incorrectAnswers},
isFinished: ${isFinished}
    ''';
  }
}
