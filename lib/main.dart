import 'package:flutter/material.dart';
import 'package:final_text/shared_preferences.dart';
import 'package:final_text/shared_preferences.dart';
import 'package:final_text/SingleScroll.dart';
import 'package:final_text/textfield.dart';
import 'package:final_text/textfieldform.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: textfieldform()
    );
  }
}

