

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
  int c=0;
  Widget build(BuildContext context){
     
    return MaterialApp(
     
   home: Scaffold(
  appBar: AppBar(
    title: Text("Shoes", style: TextStyle(color: Colors.teal[900])),
    backgroundColor: Colors.cyan[100],
    actions: [
      Icon(
        Icons.shopping_cart,
        size: 30.0,
        color: Colors.teal[900],
      )
    ],
  ),
  body: 
  
  Column(
    children: [
      Image.network(
        "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bc67d17a-acbc-48da-b422-bad3017fef1a/AIR+FORCE+1+%2707+LV8.png",
        height: 250,
        width: 500,
        fit: BoxFit.cover, // Optional: scales image to fit area
      ),
      SizedBox(height: 30),
      Row(
        children: [
        SizedBox(width: 30,),
      Text("Nike Air Force 1 '07 LV8",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold ),),
        ]
      ),
      SizedBox(height: 20,),
      Row(
        children: [
          SizedBox(width: 20,),
          ElevatedButton(onPressed:(){}, child:Text("Shoes"),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan[100],foregroundColor: Colors.teal[900]),),
        SizedBox(width: 20,),
        ElevatedButton(onPressed:(){}, child:Text("Footwear"),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan[100],foregroundColor: Colors.teal[900]),)],
      ),
      SizedBox(height: 20,),
      Row(
        children:[
          SizedBox(width: 20,),
          Expanded(
          child: Text(
          "The Nike Air Force 1 '07 LV8 updates the iconic AF1 silhouette with premium materials and fresh design details, "
          "while staying true to the shoe’s basketball roots. Featuring durable leather, crisp overlays, and bold branding, it "
          "combines classic style with modern edge. The encapsulated Air-Sole unit provides lightweight cushioning, and the padded "
          "collar ensures all-day comfort. Perfect for streetwear fans and sneakerheads alike.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16 ) ,
      ),

          )
    ],
  ),
  SizedBox(height: 20,),
  Row(children: [
    SizedBox(width: 10,),
    Text("Quantity"),
    SizedBox(width: 10,),
    ElevatedButton.icon(onPressed: (){
      if(c>=1)
      {c--;}
      setState(() {
        
      });
    }, label: Icon(Icons.remove),style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan[100],
    foregroundColor:Colors.teal[900])),
    SizedBox(width: 10,),
    Text("$c"),
    SizedBox(width: 10,),
      ElevatedButton.icon(onPressed: (){
      if(c>=0)
      {c++;}
      setState(() {
        
      });
    }, label: Icon(Icons.add),style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan[100],
    foregroundColor:Colors.teal[900] ),),
    SizedBox(width: 10,),

  ],),
  SizedBox(height: 20,),
  ElevatedButton(onPressed: (){}, child: Text("Buy Now"),style: ElevatedButton.styleFrom(backgroundColor:Colors.cyan[100],foregroundColor: Colors.teal[900], fixedSize:Size(400, 50),),),
  SizedBox(height: 20,),
  ElevatedButton(onPressed: (){}, child: Text("Add to Cart"),style: ElevatedButton.styleFrom(backgroundColor:Colors.cyan[100],foregroundColor: Colors.teal[900], fixedSize:Size(400, 50)),)

  
    ]
),


          
        
   )   
      
    );
  }
}