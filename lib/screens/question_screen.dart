import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/widgets/answer_container.dart';
import 'package:quiqy/widgets/question_text.dart';

import '../widgets/next_question_button.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  List<QuizModel> quizs=[];
  @override
  void initState() {
    callData();
    super.initState();
  }
  Future<void> callData()async{
    quizs=await ApiService().fetchData(10, 'hard', 'boolean');
    setState(() {
      quizs;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){}, icon:Icon(Icons.transit_enterexit_sharp))
        ],
      ),
      body: SafeArea(
        child: Column(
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
                QuestionText(question: quizs[0].question ?? "There is No Question Right now"),
              ],
            ),
            SizedBox(height: 100),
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

            SizedBox(height: 110),
            Expanded(
              child: ListView.separated(
                itemBuilder:
                    (context, index) => AnswerContainer(),
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemCount: 2,
              ),
            ),
            NextQuestionButton(txt: QuiqyTexts.nextQuestion,)



          ],
        ),
      ),
    );
  }
}
