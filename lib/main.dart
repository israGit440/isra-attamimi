import 'package:flutter/material.dart';
import 'package:notebook/homepage.dart';
import 'package:notebook/indexpage.dart';
import 'package:notebook/login.dart';
import 'package:notebook/welcomepage.dart';
//import 'package:notebook/welcomepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Work Sans"
      ),
      home: welcomepage(),

    );
  }
}




