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
  String toString() {
    return '''
index: ${index},
score: ${score}
    ''';
  }
}
