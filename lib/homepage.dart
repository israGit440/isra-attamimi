import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notebook/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class homepage extends StatefulWidget {
  final String name;

  homepage({required this.name});
  @override
  State<homepage> createState() => homepagestate();
}
class homepagestate extends State<homepage> {
  List<Map<String , dynamic>> tasks = [];
  List<String> nodes = [];

  @override
  void initState(){
    super.initState();
    loaddata();
  }
  Future<void> loaddata ()async {
    final prefs = await SharedPreferences.getInstance();
    String? taskdata = prefs.getString("tasks");
    if (taskdata != null && taskdata.isNotEmpty){
      tasks = List<Map<String , dynamic>>.from(jsonDecode(taskdata));
    }
    nodes = prefs.getStringList("nodes") ?? [];
    setState(() {

    });
  }

  Future<void> deleteuser () async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("username");
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => login()
        )
    );
  }
  Widget build (BuildContext context) {
    int totaltasks = tasks.length;
    int donetasks = tasks.where((t) => t["done"]).length;
    int totalnode = nodes.length;
    double progress =
    totaltasks == 0 ? 0 : donetasks / totaltasks;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body:SafeArea(
          child: Padding(
              padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Welcome ${widget.name} to our app",
                style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w600,
                ),
                ),
                SizedBox(height: 20,),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 4,
                  child: Padding(
                      padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text("tasks" , style: TextStyle(fontWeight: FontWeight.w600),),
                        SizedBox(height: 10,),
                        Text("done's tasks : $donetasks from $totaltasks tasks"),
                        SizedBox(height: 10,),
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          color: Color(0xFF48524A),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)
                  ),
                  elevation: 4,
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 90 , vertical: 10),
                    child: Column(
                      children: [
                        Text("nodes", style: TextStyle(fontWeight: FontWeight.w600),),
                        SizedBox(height: 10,),
                        Text("number of nodes: $totalnode")
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton.icon(
                    onPressed: loaddata,
                  icon: Icon(Icons.refresh),
                  label: Text("Refresh"),
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Color(0xFF48524A),),
                    foregroundColor:   WidgetStatePropertyAll(Color(0xFFDEDED6))
                  
                  ),
                    
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                    onPressed: deleteuser,
                    child: Text("Delete Your Account"),
                  style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Color(0xFF48524A),),
                      foregroundColor:   WidgetStatePropertyAll(Color(0xFFDEDED6))

                  ),
                )
              ],
            ),
          )

      ),
    );
  }
}