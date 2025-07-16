import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/mobx/quiqy_mobx.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/storage/shared_prefences.dart';
import 'package:quiqy/widgets/answer_container.dart';
import 'package:quiqy/widgets/question_text.dart';

import '../widgets/next_question_button.dart';

class QuestionScreen extends StatefulWidget {

  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  List<QuizModel> quizs = [];
  List<String> answers=[];
  late int index;
  final quiqy = QuiqyStore();

  @override
  void initState() {
    callData();
    callIndex();
    super.initState();
  }

  Future<void> callData() async {
    quizs = await ApiService().fetchData(25, 'medium', 'boolean');
    quiqy.setQuizList(quizs);
    List<String> fakeList=quiqy.quizs[quiqy.index].incorrectAnswers?? [];
    String? correctAnswer=quiqy.quizs[quiqy.index].correctAnswer ??'';
    answers= [...fakeList, correctAnswer]..shuffle();
    quiqy.setAnswersList(answers);

    // quiqy.quizs[quiqy.index].incorrectAnswers?.add(
    //   quiqy.quizs[quiqy.index].correctAnswer ?? '',
    // );

    setState(() {
      quizs;
    });
  }

  Future<void> callIndex() async {
    index = await SharedPrefsService().getScore() ?? 0;
    print("Saved Index is:$index");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              // quiqy.resetIndex();
              print("Quiqy Index:${quiqy.index}");
              print("inside Page:$index");
            },
            icon: Icon(Icons.transit_enterexit_sharp),
          ),
        ],
      ),
      //
      body: Observer(
        builder:
            (_) => SafeArea(
              child:
                  (quiqy.quizs.isEmpty)
                      ? Center(
                        child: CircularProgressIndicator(
                          color: Colors.lightGreen,
                        ),
                      )
                      : Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 250,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.blueAccent,
                                      Colors.greenAccent,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                              ),
                              Text(
                                'Category : ${quiqy.quizs[quiqy.index].category}',
                              ),
                              SizedBox(height: 12),
                              QuestionText(
                                question:
                                    quiqy.quizs[quiqy.index].question ??
                                    "There is No Question Right now",
                              ),
                            ],
                          ),
                          SizedBox(height: 50),
                          Text(
                            'Timer : 00:00',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          Text("Your Score is: ${quiqy.index}"),
                          SizedBox(height: 50),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder:
                                  (context, index) => Column(
                                    children: [
                                      AnswerContainer(
                                        answer:
                                            quiqy
                                                .answers[quiqy.index]
                                               ??
                                            "No Data",
                                      ),
                                    ],
                                  ),
                              separatorBuilder:
                                  (context, index) => SizedBox(height: 12),
                              itemCount:
                                  quiqy
                                      .answers[quiqy.index]
                                      .length ??
                                  0,
                            ),
                          ),
                          NextQuestionButton(
                            txt: QuiqyTexts.nextQuestion,
                            onTap: quiqy.increaseIndex,
                          ),
                        ],
                      ),
            ),
      ),
    );
  }
}
