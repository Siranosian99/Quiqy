import 'package:flutter/material.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/screens/question_screen.dart';
import 'package:quiqy/service/service_call.dart';
import 'package:quiqy/widgets/menu_list.dart';
import 'package:toggle_switch/toggle_switch.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> menusSelect = [
      QuiqyTexts.start,
      QuiqyTexts.difficulty,
      QuiqyTexts.exit,
    ];
    return Scaffold(
      appBar: AppBar(title: Text(QuiqyTexts.hello)),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ToggleSwitch(
              initialLabelIndex: 0,
              totalSwitches: 2,
              labels: ['Boolean','Multiple'],
              onToggle: (index) {
                print('switched to: $index');
              },
            ),
            MenuListWidget(onPressed: ()async {
             await Navigator.of(context).push(MaterialPageRoute(builder: (context) => QuestionScreen(index: 0,)));

              // await ApiService().fetchData(10, 'hard','multiple');
            }, child: Text(menusSelect[0])),
            MenuListWidget(onPressed: () {}, child: Text(menusSelect[1])),
            MenuListWidget(onPressed: () {}, child: Text(menusSelect[2])),
          ],
        ),
      ),
    );
  }
}
