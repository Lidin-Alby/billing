import 'package:flutter/material.dart';

class NavController {
  ValueNotifier<int> index = ValueNotifier(0);

  void changeIndex(int i) => index.value = i;
}

final navController = NavController();
