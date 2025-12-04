import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notebook/indexpage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notebook/homepage.dart';
import 'package:notebook/login.dart';


class welcomepage extends StatefulWidget{
  @override
  State<welcomepage> createState() => _welcomepagestate();
}
class _welcomepagestate extends State<welcomepage> {
  @override
  TextEditingController _controller1 = TextEditingController();
 void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await Future.delayed(Duration(seconds: 4));
      checkuser();
    });
  }

 Future<void> checkuser () async{
    final prefs = await SharedPreferences.getInstance();
    final savename = prefs.getString("username");

    if (savename != null){
      Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (_) => indexpage(name: savename,))   ,
      );
    }else {
      Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (_) => login())
      );
    }
  }

  Widget build (BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body : Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "images/welcomeback.jpeg",
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Welcome To Our App" ,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage('images/icon.jpeg',),
                      fit: BoxFit.cover,
                    ),
                  ),
                )


              ],
            ),
          )
        ],
      )
    );
  }
}