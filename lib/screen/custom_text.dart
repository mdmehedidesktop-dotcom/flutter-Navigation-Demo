import 'package:flutter/material.dart';

import '../custom_widget/text_widget.dart';
class CustomTextScreen extends StatefulWidget {
  const CustomTextScreen({super.key});

  @override
  State<CustomTextScreen> createState() => _CustomTextScreenState();
}

class _CustomTextScreenState extends State<CustomTextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Custom Widger"),),
      body: Column(
        children: [
          MyTextWidget(title: "Mehedi app developer",),
          MyTextWidget(title: "Mahamudul app developer",tSize: 15,tColor: Colors.red,),
          MyTextWidget(title: "My hart rubina islam",tSize: 20,),
          MyTextWidget(title: " shohel app developer",tSize: 35,),
          MyTextWidget(title: "Masum app developer",tColor: Colors.grey,tmxLines:5,),






        ],
      ),
    );
  }
}


