import 'package:flutter/material.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
   MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar:AppBar(title: Text("Hello",style:TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey),
        body: Center(
          child: Text('Hello World!',style:TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
