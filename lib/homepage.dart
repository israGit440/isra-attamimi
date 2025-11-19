import 'dart:ui';
import 'package:untitled2/topage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class homepage extends StatefulWidget{
  @override
 State<homepage> createState() => _Hoomepagestate();

}
class _Hoomepagestate extends State<homepage>{
  TextEditingController _controller = TextEditingController();
  TextEditingController _controller2 = TextEditingController();
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),

      ),
      body: Stack(
        children: [
         Positioned.fill(

      child: Image.asset("images/ww.jpeg",
        fit: BoxFit.cover,
         )
         ),
          Center(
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        labelText: "Enter the name",
                        labelStyle: TextStyle(
                          color: Colors.white
                        )
                      ),
                    ),
                    TextField(
                      controller: _controller2,
                      decoration: InputDecoration(
                          
                      ),
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed:
                    (){
                      setState(() {
                        _controller2.text = _controller.text;
                      });
                    }
                        , child: Text("submit")
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>  topage(name: _controller.text)),
                        );
                      },
                      child: Text("Second page"),
                    )
                  ],
                ),
                ),
              ),
            )
            ,
          )
        ],
      )
    );
  }
}