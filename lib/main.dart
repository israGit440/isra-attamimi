import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build (BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("CV", style: TextStyle(
            fontWeight:FontWeight.bold,
                color: Color.fromRGBO(183, 192, 149, 1)
          ),),
          centerTitle: true,
          backgroundColor: Color.fromRGBO(4, 34, 4, 1),
        ),
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  width: double.infinity,
                  child:Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: Image.asset("images/user-profile.png").image,
                      ),
                      Text("Engineer :", style:
                        TextStyle(
                          color: Color.fromRGBO(4, 34, 4, 1)
                        )
                        ,),
                      Text("isra attamimi" , style:
                        TextStyle(
                          color: Color.fromRGBO(4, 34, 4, 1)
                        )
                        ,)
                    ],
                  ) ,
                ),
                Divider(
                  color: Color.fromRGBO(4, 34, 4, 1),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.phone, size: 20, color: Color.fromRGBO(4, 34, 4, 1),),
                          SizedBox(width: 10,),
                          Text("Phone :"),
                        ],
                      ),
                      Text("783060389")
                    ],
                  ),
                ),
                Divider(color: Color.fromRGBO(4, 34, 4, 1),),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Row(
                      children: [
                        Icon(Icons.email , size: 20,),
                        SizedBox(width: 10,),
                        Text("Email :"),
                      ],
                    ),
                      Text("israattamimi0@gmail.com")
                    ],
                  ),
                ),
                Divider(color: Color.fromRGBO(4, 34, 4, 1)),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.code),
                          Text("Skils : ",),
                        ],
                      ),
                      
                      Text("1- html"),
                      Text("2- css"),
                      Text("3- javascript")
                    ],
                  ),
                ),
                Divider(color: Color.fromRGBO(4, 34, 4, 1)),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.code),
                          Text("Academic qualifications : ",),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Text("1- High school certificate"),
                      Text("2- Bachelor's degree in information technology "),
          
                    ],
                  ),
                ),
                Divider(color: Color.fromRGBO(4, 34, 4, 1)),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  color: Color.fromRGBO(183, 192, 149, 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.code),
                          Text("Practical qualifications : ",),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Text("1- Time Management course from Forsa website"),
                      Text("2- Content creation course from Forsa website "),
          
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}