import 'package:flutter/material.dart';
import 'package:project_1/screen/custom_text.dart';
import 'package:project_1/screen/home.dart';
import 'package:project_1/screen/login_screen.dart';
import 'package:project_1/screen/reg.dart';
import 'package:project_1/screen/splash.dart';
void main (){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen () ,
    )
  );
}