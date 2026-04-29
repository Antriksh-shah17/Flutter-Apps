import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  Widget build(BuildContext context){
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: Text("Hello"),
            centerTitle: true,
            backgroundColor: Colors.blueGrey,
            actions: [
              Icon(Icons.linked_camera_outlined,size: 30,),
              SizedBox(width: 10,),
              Icon(Icons.comment_bank_outlined, size: 30,)
            ],
          ),
        ),
    );
  }
}