
import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget{
  State createState(){
    return MyAppState();
  }
}
class MyAppState extends State{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(

        appBar: AppBar(
          title: Text("Mom's Magic"),
          centerTitle: true,
          backgroundColor: Colors.blueGrey
        ),
        body: Column(
          children: [
            Container(child: Image.network("https://media.istockphoto.com/id/1829241109/photo/enjoying-a-brunch-together.jpg?s=612x612&w=0&k=20&c=9awLLRMBLeiYsrXrkgzkoscVU_3RoVwl_HA-OT-srjQ=")),
            SizedBox(height: 20,),
            const Text("!!Welcome to MOM's Kitchen!!" ,style: TextStyle(color:Colors.blueGrey,fontSize: 30)),
          ],
        ),

      ),
    );
  }
}