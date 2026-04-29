import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  Widget build(BuildContext context){
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("RCB11"),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(185, 2, 97, 123),
        ),
        body: Column(
          children:[ 
            
            SizedBox(height: 10,),
            Row(
            children: [Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/1220.png"),),
              SizedBox(height: 10,),
               Row(
                children: [
                  Text("Phil Salt"),
                  Icon(Icons.flight),

                ],
              )
              
            ]
            ),
            SizedBox(width: 12,),

            Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/2.png"),),  
              SizedBox(height: 10,),
              Text("Virat Kohli")
            ]
            ),
            SizedBox(width: 12,),
             Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/200.png"),),
              SizedBox(height: 10,),
               Row(
                children: [
                  Text("Devdutt Padikkal"),
                  Icon(Icons.arrow_forward),

                ],
              )
              
            ] 
             )               
            ],
          ),
                Row(
            children: [Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/597.png"),),
              SizedBox(height: 10,),
              Text("Rajat Patidar(C)")
            ]
            ),
            SizedBox(width: 12,),
            Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/1000.png"),),  
              SizedBox(height: 10,),
              Text("Jitesh Sharma(WK)")
            ]
            ),
            SizedBox(width: 12,),
             Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/636.png"),),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("Tim David"),
                  Icon(Icons.flight),

                ],
              )
              
            ] 
             )               
            ],
          ),
                Row(
            children: [Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/371.png"),),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("Romario Shephard"),
                  Icon(Icons.flight),

                ],
              )
              
            ]
            ),
            SizedBox(width: 12,),
            Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/17.png"),),  
              SizedBox(height: 10,),
              Text("Krunal Pandya")
            ]
            ),
            SizedBox(width: 12,),
             Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/15.png"),),
              SizedBox(height: 10,),
              Text("Bhuvneshwar Kumar")
            ] 
             )               
            ],
          ),
          Row(
            children: [Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/36.png"),),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("Josh Hazlewood"),
                  Icon(Icons.flight),

                ],
              )
            ]
            ),
            SizedBox(width: 12,),
            Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/978.png"),),  
              SizedBox(height: 10,),
              Text("Yash Dayal")
            ]
            ),
            SizedBox(width: 12,),
             Column(children: [
              Container(height: 180,width: 135,child: Image.network("https://documents.iplt20.com/ipl/IPLHeadshot2025/1932.png"),),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("Suyash Sharma"),
                  Icon(Icons.arrow_back),

                ],
              )
              
              
            ] 
             )               
            ],
          ),
          ]
          
        ),
        backgroundColor: const Color.fromARGB(255, 11, 210, 114),
      ),
    );
  }
}