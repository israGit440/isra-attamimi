import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
class topage extends StatefulWidget{
  final String name;
  topage({super.key,
  required this.name});

  @override
  State<topage> createState() => _secondpage();
}
class _secondpage extends State<topage>{
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page "),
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
                  height: 120,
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
                      
                      Text(widget.name , style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold

                      ),)
                      
                      
                    ],
                  ),
                ),
              ),
            )
            ,
          )
        ],
      ),
    );
  }
}