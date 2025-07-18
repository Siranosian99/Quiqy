import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:mobx/mobx.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/mobx/quiqy_mobx.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/storage/shared_prefences.dart';
import 'package:quiqy/widgets/answer_container.dart';
import 'package:quiqy/widgets/question_text.dart';

import '../utilites/timer.dart';
import '../widgets/next_question_button.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> with TimerMixin{
  List<QuizModel> quizs = [];
  List<String> answers = [];
  // late int index;
  String difficulity='';
  String type='';
  final quiqy = QuiqyStore();
  late ReactionDisposer disposer;

  @override
  void initState() {
    initialize();
    startTimer();
    disposer=reaction<int>(
    (_)=>quiqy.index,(index){
      if(index >50){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Quiz Finished")),
        );
        context.goNamed('/');
      }
    }
    );
    super.initState();
  }
  Future<void> initialize() async {
    await diffAndType(); // Load saved difficulty and type first
    await callData();    // Then fetch data using those values
  }
  Future<void> callData() async {
    quizs = await ApiService().fetchData(50,difficulity, type);
    quiqy.setQuizList(quizs);
    quiqy.setAnswers(
            quiqy.quizs[quiqy.index].correctAnswer ?? '',
            quiqy.quizs[quiqy.index].incorrectAnswers ?? [],
          );

    setState(() {
      quizs;
      answers;
    });
  }
  // Future<void> callIndex() async {
  //   index = await SharedPrefsService().getScore() ?? 0;
  //   print("Saved Index is:$index");
  // }
  Future<void> diffAndType() async {
    difficulity = await SharedPrefsService().getDifficult() ?? '';
    type=await SharedPrefsService().getType() ?? '';
    print("Saved Diff is:$difficulity $type");
  }
  @override
  void dispose() {
    difficulity;
    type;
    seconds;
    disposer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              context.goNamed('/');
              quiqy.resetIndex();
            },
            icon: FaIcon(Icons.exit_to_app_outlined),
          ),
        ],
      ),
      //
      body: Observer(
        builder:
            (context) => SafeArea(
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
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 250,
                                  decoration: BoxDecoration(
                                    borderRadius:BorderRadius.circular(40),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Colors.blueAccent,
                                        Colors.greenAccent,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                ),
                              ),
                              Chip(
                                label: Text(
                                  'Category: ${quiqy.quizs[quiqy.index].category}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                backgroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                elevation: 2,
                                shadowColor: Colors.black45,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: QuestionText(
                                  question:
                                      quiqy.quizs[quiqy.index].question ??
                                      "There is No Question Right now",
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 50),
                          Text(
                            'Timer :${seconds.toString()} s',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          Text("Question: ${quiqy.index}"),
                          Text("Your Score is: ${quiqy.score}"),
                          SizedBox(height: 30),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder:
                                  (context, index) => Column(
                                    children: [
                                      AnswerContainer(
                                        onTap:(){
                                        if(quiqy.quizs[quiqy.index].correctAnswer == quiqy.allAnswers[index]){
                                          quiqy.increaseScore();
                                          quiqy.nextQuestion();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Right Answer'),
                                              duration: Duration(seconds: 2),
                                              backgroundColor: Colors.green,
                                            ),
                                          );
                                        }
                                        else if(quiqy.quizs[quiqy.index].correctAnswer != quiqy.allAnswers[index]){
                                          quiqy.decreaseScore();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Wrong Answer'),
                                              duration: Duration(seconds: 2),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                        },
                                        answer: quiqy.allAnswers[index],
                                      ),
                                    ],
                                  ),
                              separatorBuilder:
                                  (context, index) => SizedBox(height: 12),
                              itemCount:
                                  quiqy
                                      .allAnswers
                                      .length, // ✅ Use the full list length here
                            ),
                          ),
                          // Text(quiqy.quizs[index].correctAnswer ??''),
                          NextQuestionButton(
                            txt: QuiqyTexts.nextQuestion,
                            onTap: quiqy.nextQuestion,
                          ),
                        ],
                      ),
            ),
      ),
    );
  }
}
