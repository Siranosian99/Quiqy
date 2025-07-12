import 'package:flutter/material.dart';

class NextQuestionButton extends StatelessWidget {
  final String txt;
  const NextQuestionButton({super.key,required this.txt});

  @override
  Widget build(BuildContext context) {
    return   InkWell(
      onTap: () => print('Next Question'), // Replace with your action
      borderRadius: BorderRadius.circular(122),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.blue],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child:  Text(
          txt,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
