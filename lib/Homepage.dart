import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class Homepage extends StatefulWidget{
  @override
  State<Homepage> createState() => _Homepagestate();
}
class _Homepagestate extends State<Homepage>{
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      //  title: Text("isra"),
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,

    );
  }
}