import 'dart:math';

import 'package:flutter/material.dart';
import 'package:project_1/custom_widget/text_field.dart';
import 'package:project_1/custom_widget/text_widget.dart';
import 'package:project_1/screen/login_screen.dart';
class RegScreen extends StatefulWidget {
  const RegScreen({super.key});

  @override
  State<RegScreen> createState() => _RegScreenState();
}

class _RegScreenState extends State<RegScreen> {
  TextEditingController name =TextEditingController();
  TextEditingController email =TextEditingController();
  TextEditingController phon =TextEditingController();
  TextEditingController password =TextEditingController();





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text("REGISTER PAGE",style: TextStyle(
            fontWeight: FontWeight.bold,
              color: Colors.blue,fontSize: 35),),
          MyTextField(email: name, hint: "Enter Your Name",),
          MyTextField(email: email, hint: "Enter Your Email"),
          MyTextField(email: phon, hint: "Enter Your Phon"),
          MyTextField(email: password, hint: "Enter Your Password"),
          InkWell(
            onTap: (){},
            child: Card(
              margin: EdgeInsets.all(8),
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Register",style: TextStyle(color: Colors.white,fontSize: 25),),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Text("Already Registered?"),
              InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
                  },

                  child: Text("Login Now",style: TextStyle(color: Colors.blue),)),
            ],
          ),

        ],
      ),
    );
  }
}
