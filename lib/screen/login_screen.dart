import 'dart:developer';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project_1/screen/reg.dart';

import 'home.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
              "https://coderangon.com/frontend/assets/images/logo/logo-dark.png",

          ),
          Text("LOGIN PAGE",style: TextStyle(
            fontWeight: FontWeight.bold,
              color: Colors.blue,fontSize: 35),),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: email ,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),

            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: password,
              decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: Icon(Icons.remove_red_eye),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
              ),

            ),
          ),
          InkWell(
            onTap: (){
              if(email.text == "mdmehedidesktop@gmail.com" && password.text == "123456" ){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));


              }else{
                print("Wrong Mail or Password");
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wrong Mail or Password")));
              }

            },
            child: Card(
              margin: EdgeInsets.all(8),
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 25),),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Text("Not Register yet?"),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> RegScreen()));
                },

                  child: Text("Sign Up",style: TextStyle(color: Colors.blue),)),
            ],
          ),

        ],
      ),
    );
  }
}
