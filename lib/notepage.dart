import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class notepage extends StatefulWidget {
  @override
   State<notepage> createState() => _notepagestate();
}
class _notepagestate extends State<notepage> {
  TextEditingController _controller1 = TextEditingController();
  List<String> nodes = [];

  @override
  void initState (){
    super.initState();
    loadnodes();
  }

  Future<void> loadnodes() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? data = prefs.getStringList("nodes");

    if (data != null){
      setState(() {
        nodes = data;
      });
    }
  }
  Future<void> savenodes () async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("nodes", nodes);
  }
  void addnodes (){
    if (_controller1.text.isEmpty) return;
    setState(() {
      nodes.add(_controller1.text);
      _controller1.clear();

    });
    savenodes();
  }

  void delecttasks (int index){
    setState(() {
      nodes.removeAt(index);
    });
    savenodes();
  }

  Widget build (BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.transparent,
        extendBody: true,


      body: SafeArea(
          child: Padding (
            padding: EdgeInsets.symmetric(horizontal: 9, vertical: 20),
            child: Column (
              children: [
                Row(
                  children: [
                    Expanded(
                        child: TextField(
                          controller: _controller1,
                          decoration: InputDecoration(
                              labelText: "Enter Your Node",
                              hintText: "It's Fantastic  day",
                              labelStyle: TextStyle(
                                  color: Color(0xFF272A27)
                              ),
                              hintStyle: TextStyle(
                                  color: Color(0xFFDEDED6)
                              ),
                              prefixIcon: Icon(Icons.note_add_rounded),
                              focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0xFF5F6658),
                                      width: 2
                                  )
                              ),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: Color(0xFF042204), width: 3 ,style: BorderStyle.solid)

                              )
                          ),
                        ),
                    ),
                    SizedBox(width: 20,),
                    ElevatedButton(
                      onPressed: addnodes,
                      child: Text("Insert"),
                      style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(Color(0xFF5F6658)),
                          foregroundColor: WidgetStatePropertyAll(Color(0xFFDEDED6))
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                Expanded(
                    child: ListView.builder(
                      itemCount: nodes.length,
                        itemBuilder: (context, index) {
                        return Card(
                          color: Color(0xFFDEDED6),
                          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                          child: ListTile(
                            title: Text(nodes[index],
                            maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap: (){
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(

                                      title: Text("Detailed node", style: TextStyle(fontWeight: FontWeight.w600),),

                                      content: SingleChildScrollView(
                                        child: Text(nodes[index],  style: TextStyle(fontSize: 16),),
                                      ),
                                      actions: [
                                        TextButton(onPressed: (){
                                          Navigator.pop(context);
                                        },
                                            child: Text("Cancel"))
                                      ],
                                    );
                                  }
                              );
                            },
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
            )
          )
      )

    );
  }
}