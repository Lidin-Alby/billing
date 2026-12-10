import 'package:billing_app/frame.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: .new(
          brightness: Brightness.light,
          primary: Colors.white,
          onPrimary: Color(0xff5748E5),
          secondary: Color(0xffE8EDF3), //border
          onSecondary: Color(0xffD0D0D0),
          error: Color(0xffEC003F),
          onError: Color(0xffFFF1F2),
          surface: Color(0xffF7F8FC), //body
          onSurface: Color(0xffC0C0C0),
          tertiary: Color(0xffEEECFF),
        ),
        progressIndicatorTheme: ProgressIndicatorThemeData(
          color: Color(0xff5748E5),
        ),
      ),
      home: Frame(),
    );
  }
}
