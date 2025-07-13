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
    quizs=await ApiService().fetchData(10, 'medium', 'multiple');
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
                QuestionText(question: quizs[1].question ?? "There is No Question Right now"),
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

            SizedBox(height: 110),
            if(quizs[0].type== 'boolean')
            Expanded(
              child: ListView.separated(
                itemBuilder:
                    (context, index) => Column(
                      children: [
               AnswerContainer(answer:quizs[2].incorrectAnswers?[index] ?? "No Data"),
                        AnswerContainer(answer:quizs[2].correctAnswer ?? "No Data"),
                      ],
                    ),
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemCount: quizs[1].correctAnswer!.length,
              ),
            ),
            NextQuestionButton(txt: QuiqyTexts.nextQuestion,)



          ],
        ),
      ),
    );
  }
}
