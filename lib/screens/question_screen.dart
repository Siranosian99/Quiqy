import 'package:flutter/material.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/widgets/answer_container.dart';
import 'package:quiqy/widgets/question_text.dart';

import '../widgets/next_question_button.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                // Background container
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

                // Question Text Positioned in center
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Align(
                      alignment: Alignment.center,
                      child: QuestionText(
                        question: 'Which animation studio animated "Psycho Pass"?',
                      ),
                    ),
                  ),
                ),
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
