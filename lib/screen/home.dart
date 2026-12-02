import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:project_1/custom_widget/text_field.dart';
import 'package:project_1/custom_widget/text_widget.dart';
import 'package:project_1/data/nots.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  TextEditingController title = TextEditingController();
  TextEditingController details = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100,),
            MyTextWidget(title: "Contacts",tSize: 32,),
            Card(
              elevation: .2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  spacing: 15,
                  children: [
                    Icon(Icons.settings),
                    MyTextWidget(title:"Settings" )
                  ],
                ),
              ),
            ),
            Card(
              elevation: .2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  spacing: 15,
                  children: [
                    Icon(Icons.delete_sweep_outlined),
                    MyTextWidget(title:"Clear history" )
                  ],
                ),
              ),
            ),
            Card(
              elevation: .2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  spacing: 15,
                  children: [
                    Icon(Icons.help_outline),
                    MyTextWidget(title:"Help" )
                  ],
                ),
              ),
            ),
            Card(
              elevation: .2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  spacing: 15,
                  children: [
                    Icon(Icons.settings),
                    MyTextWidget(title:"Settings" )
                  ],
                ),
              ),
            ),
          ],

        ),
      ),),

      appBar: AppBar(title:
      MyTextWidget(title: "My Note App",tColor: Colors.black,
        tSize: 30,
      ),
        centerTitle: true,backgroundColor: Color(0Xff2757F5),

      ),
      body:ListView.builder(
        itemCount: NoteData.note.length,
          itemBuilder:(context,i)=> Padding(
            key: ValueKey(NoteData.note[i]),
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical:2 ),
            child: ListTile
              (
              onTap: (){
                showDialog(
                  barrierDismissible: false,
                    context: context, builder: (context)=>AlertDialog(
                  title: MyTextWidget(title:"${NoteData.note[i]['title']}" ),
                  content: MyTextWidget(title:"${NoteData.note[i]['details']}",tmxLines: 50, ),
                  actions: [
                    ElevatedButton(onPressed: (){
                      Navigator.pop(context);
                    }, child: Text("OK"))
                  ],

                ));
              },
              onLongPress: (){
                NoteData.note.removeAt(i);
                setState(() {});
              },
              title: MyTextWidget(title: "${NoteData.note[i]['title']}"),
              subtitle:MyTextWidget(title: "${NoteData.note[i]['details']}",tmxLines: 1,) ,
              tileColor: Colors.grey.shade300,
              leading:CircleAvatar(child: MyTextWidget(title: "$i"),),
              trailing: InkWell(
                onTap: (){
                  title.text ="${NoteData.note[i]["title"]}";
                  details.text ="${NoteData.note[i]["details"]}";
                  showDialog(

                    barrierDismissible: false,
                      context: context, builder:(context)=>AlertDialog(
                    title: MyTextWidget(title: "Update Your Note"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MyTextField(email: title, hint: "Enter Your Title"),
                        MyTextField(email: details, hint: "Enter Your Details"),
                      ],
                    ),
                    actions: [
                      ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text("Cancel")),
                      ElevatedButton(onPressed: (){

                        if(title.text.isEmpty && details.text.isEmpty){
                          return;
                        }

                        NoteData.note[i]["title"] = title.text;
                        NoteData.note[i]["details"] = details.text;
                        setState(() {});
                        Navigator.pop(context);},
                          child:Text("Save") )
                    ],
                    
                  ) );

                  },
                child: Icon(Icons.edit_note,color: Colors.black,),
              ),
            ),
          ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(onPressed:(){
        title.clear();
        details.clear();
        showDialog(
          barrierDismissible: false,
            context: context, builder: (context)=>AlertDialog(

          title: MyTextWidget(title: "Add Your Note"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyTextField(email: title , hint:"Enter Title" ),
              MyTextField(email: details , hint:"Enter Note Details",mLine: 3, ),
            ],
          ),
          actions: [
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text("Cancel")),
            ElevatedButton(onPressed: (){
              if (title.text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("Please Data In",style: TextStyle(color: Colors.white,fontSize: 28),),
                  backgroundColor:Colors.blue ,));
                return ;
                
              }
              NoteData.note.add({"title" : title.text, "details" : details.text});

              setState(() {});
              title.clear();
              details.clear();
              Navigator.pop(context);
            }, child: Text("Add"))
          ],


        ));

        
        

      } ,
        child: Icon(Icons.add),),

    );
  }
}
