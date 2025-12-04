import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notebook/homepage.dart';
import 'package:notebook/settingpage.dart';
import 'package:notebook/taskspage.dart';
import 'package:notebook/notepage.dart';


class indexpage extends StatefulWidget {
  final String name;

  const indexpage({required this.name});
  @override
  State<indexpage> createState() => _indexpagestate();

}

class _indexpagestate extends State<indexpage> {
  int _bottomNaviind = 0;

  List<Widget> _pages = [];
  void initState() {
    super.initState();

    _pages = [
      homepage(name: widget.name),
      notepage(),
      taskspage(),
      settingpage(),
    ];
  }


  String _gettitle(int index) {
    switch(index) {
      case 0:
        return "Home page";
      case 1:
        return "notes page";
      case 2:
        return "tasks page";
      case 3:
        return "setting page";
      default:
        return "";
    }
  }
  @override
  // void initState(){
  //   super.initState();
  //   _pages = [
  //     homepage(name: widget.name),
  //     settingpage(),
  //     taskspage(),
  //     notepage()
  //   ];
  // }
  Widget build (BuildContext context){
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
       // elevation: 0,
        title: Text(_gettitle((_bottomNaviind))),
      ),

      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("images/appimg.jpeg",
              fit: BoxFit.cover,
            ),
          ),
          IndexedStack(
            index:  _bottomNaviind,
            children: _pages,
          ),


        ],
      ),
      bottomNavigationBar: Padding(
          padding: EdgeInsets.all(10.0),
          child: Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: BottomNavigationBar(
                    currentIndex: _bottomNaviind,
                    onTap: (index) {
                    setState(() {
                      _bottomNaviind = index;
                    });
                    },
                    selectedItemColor: Color(0xFFDEDED6),
                    unselectedItemColor: Color(0xFFDEDED6),
                    items: [
                      BottomNavigationBarItem(
                        backgroundColor: Color(0xFF5F6758),
                          icon: Icon(Icons.home),
                        label: "Home Page"
                      ),
                       BottomNavigationBarItem(
                           backgroundColor: Color(0xFF5F6758),
                          icon: Icon(Icons.note_alt_rounded),
                        label: "Note Page"
                      ),
              BottomNavigationBarItem(
                  backgroundColor: Color(0xFF5F6758),
                  icon: Icon(Icons.add_task,),
                  label: "Tasks Page"
              ),
                      BottomNavigationBarItem(
              backgroundColor: Color(0xFF5F6758),
                          icon: Icon(Icons.settings),
                        label: "Setting Page"
                      ),

                    ]
                ),
              ),
      ),
      ) ,
    );
  }
}
