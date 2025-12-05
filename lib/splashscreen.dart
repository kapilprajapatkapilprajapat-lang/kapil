import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_pref/homescreen.dart';
import 'package:shared_pref/loginscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
    void initState(){
      super.initState;
      Timer(Duration(seconds:4),()async{
        SharedPreferences prefs = await SharedPreferences.getInstance();
        final check = prefs.getBool("login");
        if (check==true) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Homescreen()),
          );
        }
        else{
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder:(context)=>Loginscreen()),
          );
        }

      }
      );
    }

    Widget build(BuildContext context) {
      return Scaffold(
        body:Center(
          child:Icon(Icons.person,size:100),
        )
      );
  }
}
