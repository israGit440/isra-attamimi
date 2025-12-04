import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notebook/homepage.dart';
import 'package:notebook/indexpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class login extends StatefulWidget {
  @override
  State<login> createState() => _loginpage();
}
class _loginpage extends State<login> {

  TextEditingController _controller1 = TextEditingController();

  Future<void> savename () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", _controller1.text);
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => indexpage(name: _controller1.text)
    )
    );
  }
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "images/welcomeback.jpeg",
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 100,
            right: 150,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage('images/icon.jpeg',),

                ),
              ),
            )
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: 320,
                  height: 200,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        controller: _controller1,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.account_circle),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey
                            )
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color:  Colors.grey , width: 2
                            )
                          ),
                          labelText: "Enter your name",
                          hintText: "isra",
                          labelStyle: TextStyle(
                            color: Colors.white
                          )
                        ),
                      ),
                      SizedBox(height: 20,),
                      ElevatedButton(
                          onPressed: savename,
                          child: Text("Login",
                          style: TextStyle(
                            color: Colors.grey[400]
                          ),
                          ),
                        style: ButtonStyle(
                          backgroundColor:
                             WidgetStatePropertyAll(Color(0xFF48524A))
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}