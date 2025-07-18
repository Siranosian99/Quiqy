import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/screens/question_screen.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/storage/shared_prefences.dart';
import 'package:quiqy/widgets/menu_list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toggle_switch/toggle_switch.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  int score = 0;

  Future<void> getScoreInit() async {
    score = await SharedPrefsService().getScore() ?? 0;
    setState(() {
      score;
    });
  }

  @override
  void didChangeDependencies() {
    getScoreInit();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    List<String> menusSelect = [QuiqyTexts.start, QuiqyTexts.exit];
    return Scaffold(
      appBar: AppBar(title: Text(QuiqyTexts.hello)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Your LastScore:$score',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            ToggleSwitch(
              initialLabelIndex: 0,
              totalSwitches: 2,
              labels: ['Boolean', 'Multiple'],
              onToggle: (index) {
                print('Type to: $index');
                if (index == 0) {
                  SharedPrefsService().saveType('boolean');
                } else if (index == 1) {
                  SharedPrefsService().saveType('multiple');
                }
              },
            ),
            ToggleSwitch(
              initialLabelIndex: 0,
              totalSwitches: 3,
              labels: ['Easy', 'Medium', 'Hard'],
              onToggle: (index) {
                print('diff to: $index');
                if (index == 0) {
                  SharedPrefsService().saveDifficult('easy');
                } else if (index == 1) {
                  SharedPrefsService().saveDifficult('medium');
                } else if (index == 2) {
                  SharedPrefsService().saveDifficult('hard');
                }
              },
            ),
            MenuListWidget(
              onPressed: () {
                context.goNamed('quizScreen');

                // await ApiService().fetchData(10, 'hard','multiple');
              },
              child: Text(menusSelect[0]),
            ),
            MenuListWidget(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: Text(menusSelect[1]),
            ),
          ],
        ),
      ),
    );
  }
}
