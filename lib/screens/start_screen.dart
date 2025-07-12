import 'package:flutter/material.dart';
import 'package:quiqy/constants/quiqy_texts.dart';
import 'package:quiqy/widgets/menu_list.dart';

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
            MenuListWidget(onPressed: () {}, child: Text(menusSelect[0])),
            MenuListWidget(onPressed: () {}, child: Text(menusSelect[1])),
            MenuListWidget(onPressed: () {}, child: Text(menusSelect[2])),
          ],
        ),
      ),
    );
  }
}
