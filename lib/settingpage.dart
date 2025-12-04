import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class settingpage extends StatefulWidget {
  @override

  State<settingpage> createState() => _settingpagestate();
}

class _settingpagestate extends State<settingpage> {
  bool darkMode = false;
  String language = "ar";
  @override
  void initState() {
    super.initState();
    loadSettings();
  }
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      darkMode = prefs.getBool("darkMode") ?? false;
      language = prefs.getString("language") ?? "ar";
    });
  }
  Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("darkMode", value);
  }
  Future<void> saveLanguage(String value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("language", value);
  }
  Widget build (BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,

      body: SafeArea(
        child: ListView(
        padding: EdgeInsets.only(top: 120),
          children: [
             Card(
               color: Color(0xFFDEDED6),
              child: SwitchListTile(
                activeTrackColor: Color(0xFF48524A),
                title: Text("Dark Mode"),
                  value: darkMode,
                  onChanged: (value){
                  setState(() {
                    darkMode = value;
                    saveDarkMode(value);
                  });
                  }
              ),
            ),
            Card(
                color: Color(0xFFDEDED6),
               child: ListTile(
                title: Text("Languages"),
                subtitle: Text(language == "ar" ? "Arabic" : "English"),
                trailing: DropdownButton<String>(
                  borderRadius: BorderRadius.circular(10),
                  dropdownColor: Color(0xFF48524A) ,
                  style: TextStyle(color: Color(0xFFDEDED6)),
                  value: language,
                    items: [
                      DropdownMenuItem(
                        value: "ar",
                          child: Text("Arabic")
                      ),
                      DropdownMenuItem(
                        value: "en",
                          child: Text("English")
                      )
                    ],
                    onChanged: (value){
                    setState(() {
                      language = value!;
                    });
                    saveLanguage(value!);
                    }
                ),
              ),
            )
          ],
        ),
      ),

    );
  }
}