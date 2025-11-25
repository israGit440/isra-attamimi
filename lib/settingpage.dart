import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class settingpage extends StatefulWidget {
  @override
  State<settingpage> createState() => _settingpagestate();
}
class _settingpagestate extends State<settingpage>{
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,

      extendBodyBehindAppBar: true,
    );
  }
}