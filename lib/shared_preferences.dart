import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class shared_preferences extends StatefulWidget{
  @override
  State<shared_preferences> createState()=> _sharedprefernces();
}

class _sharedprefernces extends State<shared_preferences>{

  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  Future<void> savename() async {
    final prefs = await SharedPreferences.getInstance();
   prefs.setString("text1", _controller1.text);

  }
  Future<void> loadname() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString("text1");

      _controller2.text = name!;

  }
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("shared preferences"),
      ),
      body: Column(
        children: [
          TextField(
            controller: _controller1,
            decoration: InputDecoration(),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
              onPressed: savename,
              child: Text("save")
          ),
          TextField(
            controller: _controller2,
            readOnly: true,
            decoration: InputDecoration(),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
              onPressed: loadname,
              child: Text("get")
          )
        ],
      ),

    );
  }
}