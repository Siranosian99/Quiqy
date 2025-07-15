import 'package:flutter/material.dart';

class NextQuestionButton extends StatelessWidget {
  final String txt;
  final VoidCallback onTap;
  const NextQuestionButton({super.key,required this.txt,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return   InkWell(
      onTap: onTap, // Replace with your action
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
