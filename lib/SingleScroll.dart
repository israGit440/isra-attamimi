import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SingleScroll extends StatefulWidget{
  @override
  State<SingleScroll> createState()=> _SingleScrollstate();
}
class _SingleScrollstate extends State<SingleScroll>{
  @override
 Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Single Scroll"),
      ),
      body: SingleChildScrollView(
        child:
        Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                children: [
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                  Text("hi there! I am isra attamimi and this is my first project,kkkkkkkkk"),
                ],
              ),
            )

          ],
        ),

      ),
    );

  }
}