import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class textfield extends StatefulWidget{
  @override
  State<textfield> createState()=> _textfieldstate();
}
class _textfieldstate extends State<textfield>{
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("text field"),
        
      ),
      body: Column(
        children: [
          TextField(
            controller: _controller1,
            decoration: InputDecoration(
              hintText: "Enter the name"
            ),
          ),
          SizedBox(height: 20,),
          TextField(
            controller: _controller2,
            decoration: InputDecoration(
              hintText: "the name"
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
              onPressed: (){
                _controller2.text = _controller1.text;
              }, 
              child: Text("submit")
          )
        ],
      ),
    );
  }
}