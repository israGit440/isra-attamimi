import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bottombavigationbar/list.dart';

class searchpage extends StatefulWidget {
  @override
  State<searchpage> createState() => _searchpagestate();
}

class _searchpagestate extends State<searchpage>{
 final List<list> lists = [
   list("isra", "attamimi", Icons.account_circle_sharp),
   list("marwa", "abdon", Icons.account_circle_sharp),
   list("khawla", "alhabshi", Icons.account_circle_sharp),
   list("motiea", "alamiri", Icons.account_circle_sharp),
   list("asma", "jabran", Icons.account_circle_sharp),
   list("aryam", "alamiri", Icons.account_circle_sharp),
   list("hoda", "ba-abbad", Icons.account_circle_sharp),
 ];
  @override
 Widget build (BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: ListView.builder(
        itemCount: lists.length,
          itemBuilder: (context,index){
          return Column(
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      width: 320,
                      height: 65,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.40),
                        borderRadius: BorderRadius.circular(10),
                        // border: Border.all(
                        //   color: Colors.white.withOpacity(0.2),
                        // ),
                      ),
                      child: ListTile(
                        iconColor: Color(0xFF042204),
                        subtitleTextStyle: TextStyle(
                          color: Color(0xFF042204)
                        ),
                        leading: Icon(lists[index].icon),
                        title: Text(lists[index].title),
                        subtitle: Text(lists[index].subtitle),
                      ),

                    ),
                  ),
                ),
              ),
              SizedBox(height: 30,)
            ],
          );
          }
      ),
    );
  }
}