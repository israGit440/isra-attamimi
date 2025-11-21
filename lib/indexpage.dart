import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bottombavigationbar/Homepage.dart';
import 'package:bottombavigationbar/searchpage.dart';
import 'package:bottombavigationbar/settingpage.dart';
import 'package:bottombavigationbar/checkboxpage.dart';


class indexpage extends StatefulWidget{
  @override
  State<indexpage> createState() => _indexpagestate();
}

class _indexpagestate extends State<indexpage>{
  int _bottomnavindex = 0;
  List<Widget> _pages = [
    Homepage(),
    searchpage(),
    settingpage(),
    checkboxpage()
  ];
  String _gettitle (int index) {
    switch(index){
      case 0:
        return "Home Page";
      case 1:
        return "search Page";
      case 2:
        return "Setting Page";
      case 3:
        return "login Page";
      default:
        return "";
    }
  }
  @override
  Widget build (BuildContext context){
    return Scaffold(
      extendBody: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(_gettitle(_bottomnavindex), style: TextStyle(
          color: Colors.green[900],
          decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dashed,
            decorationColor: Colors.green[900],
          decorationThickness: 2

        ),),
      ),
      extendBodyBehindAppBar: true,
      body:

      Stack(
        children: [
          IndexedStack(
            index: _bottomnavindex,
            children: _pages,
          ),
          Positioned.fill(
            child: Image.asset(
              "images/ww.jpeg",
              fit: BoxFit.cover,
            ),
          )
        ]
      ),
      bottomNavigationBar:

      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(40),

          ),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
            child: BottomNavigationBar(
                backgroundColor: Colors.green.withOpacity(0.5),
                currentIndex: _bottomnavindex,
                onTap: (index){
                  setState(() {
                    _bottomnavindex = index;
                  });
                },
                selectedItemColor: Colors.lightGreen[900],
                unselectedItemColor: Colors.grey[800],
                items: [
                  BottomNavigationBarItem(

              icon: Icon(Icons.home),

                          label: "Home Page"
                  ),
                  BottomNavigationBarItem(
                   
                      icon: Icon(Icons.search),
                      label: 'search page'
                  ),
                  BottomNavigationBarItem(

                      icon: Icon(Icons.settings),
                      label: 'setting page'
                  ),
                  BottomNavigationBarItem(

                      icon: Icon(Icons.login),
                      label: 'login page'
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}