import 'package:flutter/material.dart';
import 'package:quiqy/routes.dart';
import 'package:quiqy/screens/question_screen.dart';
import 'package:quiqy/screens/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Quiqy',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

