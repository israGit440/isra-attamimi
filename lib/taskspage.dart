import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class taskspage extends StatefulWidget{
  @override

  State<taskspage>  createState() => _taskspagestate();
}
class _taskspagestate extends State<taskspage> {
  TextEditingController _controller1 = TextEditingController();
  List<Map<String, dynamic>> tasks = [];
  @override
  void initState (){
    super.initState();
    loadtask();
  }
  Future<void> loadtask() async {
   final prefs = await SharedPreferences.getInstance();
   String? data = prefs.getString("tasks");

   if (data != null){
     setState(() {
       tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
     });
   }
}
Future<void> savetasks () async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("tasks", jsonEncode(tasks));
}

void addtasks () {
    if (_controller1.text.isEmpty) return;
    setState(() {
      tasks.add({
        "title" : _controller1.text,
        "done" : false
      });
      _controller1.clear();
    });
    savetasks();
}

void delecttasks (int index){
    setState(() {
      tasks.removeAt(index);
    });
    savetasks();
}

void checkdone (int index){
    setState(() {
      tasks[index]["done"] = !tasks[index]["done"];
    });
    savetasks();
}


  Widget build (BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      //extendBodyBehindAppBar: true,


      body: SafeArea(
        child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 9, vertical: 20),
            child: Column(
              children: [
                  Row(
                    children: [
                      Expanded(
                          child: TextField(
                            controller: _controller1,
                            decoration: InputDecoration(
                              labelText: "Enter Your Tasks",
                              hintText: "Do My HomeWork",
                              labelStyle: TextStyle(
                                color: Color(0xFF272A27)
                              ),
                              hintStyle: TextStyle(
                                color: Color(0xFFDEDED6)
                              ),
                              prefixIcon: Icon(Icons.task_alt),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF5F6658),
                                  width: 2
                                )
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Color(0xFF5F6658), width: 3 ,style: BorderStyle.solid)

                              )
                            ),
                          )
                      ),
                      SizedBox(width: 20,),
                      ElevatedButton(
                          onPressed: addtasks,
                          child: Text("Insert"),
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(Color(0xFF5F6658)),
                         foregroundColor: WidgetStatePropertyAll(Color(0xFFDEDED6))
                        ),

                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                Expanded(
                    child: ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index){
                          return Card(
                            color: Color(0xFFDEDED6),
                            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                            child: ListTile(
                              leading: Checkbox(
                               fillColor: WidgetStatePropertyAll(Color(0xFF5F6658)),
                                  value: tasks[index]["done"],
                                  onChanged: (v) {
                                    checkdone(index);
                                  }
                              ),
                              title: Text( tasks[index]["title"],style: TextStyle(
                                decoration:  tasks[index]["done"] ? TextDecoration.lineThrough : TextDecoration.none,
                                decorationColor: Colors.black,
                                decorationThickness: 2
                              ),),
                              trailing: IconButton(
                                  onPressed: (){
                                    delecttasks(index);
                                  },
                                  icon: Icon(Icons.delete, color: Colors.red,)
                              ),
                            ),
                          );
                        }
                    )
                )
              ],
            ),

        ),
      ),
    );
  }
}