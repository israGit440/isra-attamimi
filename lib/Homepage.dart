import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class Homepage extends StatefulWidget{
  @override
  State<Homepage> createState() => _Homepagestate();
}
class _Homepagestate extends State<Homepage>{
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,

    extendBodyBehindAppBar: true,
    body: Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 320,
            height: 320,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextField(
                  controller: _controller1,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.account_circle_sharp),
                    prefixIconColor: Color(0xFF042204),
                    labelText: "Enter Your Name",
                    labelStyle: TextStyle(
                      color: Colors.white,
                      
                    ),
                    hintText: "isra",
                    hintStyle: TextStyle(
                      color: Color(0xFF042204)
                    )
                  ),
                ),
                TextField(
                  controller: _controller2,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.account_circle_sharp),
                    prefixIconColor: Color(0xFF042204),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: (){
                          setState(() {
                            _controller2.text = _controller1.text;
                          });
                        },
                        child: Text("Submit")
                    ),
                    ElevatedButton(
                        onPressed: (){
                          setState(() {
                            _controller2.text = " ";
                            _controller1.text = " ";
                          });
                        },
                        child: Text("Clear"))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    ),

    );
  }
}