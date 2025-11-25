import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class checkboxpage extends StatefulWidget{
  @override
  State<checkboxpage> createState() => _checkpagestate();
}
class _checkpagestate extends State<checkboxpage>{
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,

      extendBodyBehindAppBar: true,
    );
  }
}