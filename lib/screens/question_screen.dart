import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/mobx/quiqy_mobx.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/storage/shared_prefences.dart';
import 'package:quiqy/widgets/answer_container.dart';
import 'package:quiqy/widgets/question_text.dart';

import '../widgets/next_question_button.dart';

class QuestionScreen extends StatefulWidget {
  final int index;

  const QuestionScreen({super.key, required this.index});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  List<QuizModel> quizs = [];
  late int index;
  final quiqy=QuiqyStore();
  @override
  void initState() {
    callData();
    callIndex();
    super.initState();
  }

  Future<void> callData() async {
    quizs = await ApiService().fetchData(25, 'medium', 'multiple');
    quizs[widget.index].incorrectAnswers?.add(
      quizs[widget.index].correctAnswer ?? '',
    );
    setState(() {
      quizs;
    });
  }
  Future<void> callIndex()async{
    index=await SharedPrefsService().getScore() ?? 0;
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
        // Center(child: CircularProgressIndicator())
      body: SafeArea(
        child:(quizs.isEmpty)? Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(quiqy.index.toString()),
            IconButton(onPressed: (){
              quiqy.increaseIndex();
              print(quiqy.index);
            }, icon: Icon(Icons.add)),
          ],
        ): Column(
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blueAccent, Colors.greenAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                Text('Category : ${quizs[widget.index].category}'),
                SizedBox(height: 12,),
                QuestionText(
                  question:
                      quizs[widget.index].question ??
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
            Text("Your Score is: 1"),
            SizedBox(height: 50),
            Expanded(
                  child: ListView.separated(
                    itemBuilder:
                        (context, index) => Column(
                          children: [
                            AnswerContainer(
                              answer:
                                  quizs[widget.index]
                                      .incorrectAnswers?[index] ??
                                  "No Data",
                            ),
                          ],
                        ),
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                    itemCount:
                        quizs[widget.index].incorrectAnswers?.length ?? 0,
                  ),
                ),
            NextQuestionButton(txt: QuiqyTexts.nextQuestion,onTap:quiqy.increaseIndex ,),
          ],
        ),
      ),
    );
  }
}
