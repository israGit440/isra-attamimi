import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class textfieldform extends StatefulWidget{
  @override
  State<textfieldform> createState()=> _textfieldformstate();
}
class _textfieldformstate extends State<textfieldform>{
  TextEditingController _usercontroller = TextEditingController();
  TextEditingController _passcontroller = TextEditingController();
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _gendercontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build (BuildContext context){
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Text Field Form",style: TextStyle(
          color: Colors.white
        ),),
        backgroundColor: Colors.transparent,
      ),
       body: Stack(
         children: [
           Container(
             decoration: BoxDecoration(
               gradient:LinearGradient(
                   colors:[
                     Color(0xFF051F33),
                     Color(0xFF042204)
                   ],
                 begin: Alignment.topLeft,
                 end: Alignment.bottomRight
               )
             ),
           ),
           Padding(
               padding: EdgeInsets.only(top: 100, left: 15, right: 15),
             child: Center(
               child: Card(
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                 child: Padding(
                     padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                   child: Container(
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(20),
                       gradient: LinearGradient(
                           colors: [
                             Colors.teal,
                             Colors.brown
                           ],
                         begin: Alignment.topLeft,
                         end: Alignment.bottomRight
                       )
                     ),
                     child: Form(
                       key: _formKey,
                         child: Column(
                           children: [
                             SizedBox(height: 10,),
                                Text("login Form"),
                             SizedBox(height: 20,),
                            Padding(
                                padding: EdgeInsets.symmetric(horizontal: 30),
                              child: TextFormField(
                                controller: _usercontroller,
                                decoration: InputDecoration(
                                  labelText: "Enter User Name",
                                  labelStyle: TextStyle(
                                      color: Color(0xFF051F33),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15
                                  ),
                                ),
                                validator: (v){
                                  if(v == null || v.trim().isEmpty){
                                    return "Please Enter User Name";
                                  }
                                  return null;
                                },
                              ),
                            ),
                             SizedBox(height: 20,),
                             Padding(
                                 padding: EdgeInsets.symmetric(horizontal: 30),
                               child: TextFormField(
                                 controller: _passcontroller,
                                 decoration: InputDecoration(
                                   labelText: "Enter Password",
                                   labelStyle: TextStyle(
                                       color: Color(0xFF051F33),
                                       fontWeight: FontWeight.w400,
                                   fontSize: 15
                                   ),
                                 ),
                                 validator: (v){
                                   if(v== null || v.length<6){
                                     return "Please Enter A valid Password";
                                   }
                                 },
                               ),
                             ),
                             SizedBox(height: 20,),
                             Padding(
                                 padding: EdgeInsets.symmetric(horizontal: 30),
                               child: TextFormField(
                                 controller: _emailcontroller,
                                 decoration: InputDecoration(
                                     labelText: "Enter Email",
                                     labelStyle: TextStyle(
                                         color: Color(0xFF051F33),
                                         fontWeight: FontWeight.w400,
                                         fontSize: 15
                                     )
                                 ),
                                 validator: (v){
                                   if(v== null|| v.isEmpty){
                                     return "Plesse Enter Email";
                                   }
                                   if(!v.contains("@"))
                                     return "Enter @ symbol";
                                 },
                               ),
                             ),
                             SizedBox(height: 20,),
                             ElevatedButton(
                               onPressed: () {
                                 if (_formKey.currentState!.validate()) {
                                   // منطق النجاح
                                 }
                               },
                               style: ElevatedButton.styleFrom(
                                 padding: const EdgeInsets.symmetric(
                                     horizontal: 40, vertical: 14),
                                 shape: RoundedRectangleBorder(
                                   borderRadius: BorderRadius.circular(15),
                                 ),
                                 backgroundColor: Color(0xFF051F33)
                               ),

                               child: const Text(
                                 "Submit",
                                 style: TextStyle(fontSize: 12 , color: Colors.teal),
                               ),
                             )
                           ],
                         )
                     ),
                   ),
                 ),
               ),
             ),
           )
         ],
       ),
    );
  }
}