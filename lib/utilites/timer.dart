import 'dart:async';

import 'package:flutter/material.dart';

mixin TimerMixin <T extends StatefulWidget> on State<T> {
  Timer? timer;
  int seconds=0;
  void startTimer(){
    timer?.cancel();
    Timer.periodic(Duration(seconds: 1), (timer){
      setState(() {
        seconds++;
      });

    });
  }
}