import 'package:flutter/material.dart';

void main(){
  runApp(const Myapp());
}

class Myapp extends StatelessWidget{
  const Myapp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          children: [
            Container(
            
              height: 440,
              decoration:const BoxDecoration(borderRadius:BorderRadius.only(bottomRight: Radius.circular(150.0)),
              color: Color.fromRGBO(154, 101, 48, 1),
              ),
              
              child: Column(
                children: [
                  const Padding(padding: EdgeInsets.all(20.0)),
                 const Row(children: [
                    
                    SizedBox(height: 20,),
                    SizedBox(width: 10,),
                    Icon(Icons.arrow_back,size: 40,color: Colors.white38,),
                    SizedBox(width: 350,),
                    Icon(Icons.favorite_border,size: 40,color: Colors.white38)
                  ],),
                  Image.asset("assets/coffee.png" )
                ],
              ),
            ),
            Container(
              height: 55,
              margin: const EdgeInsets.all(20.0),
              alignment: Alignment.bottomRight,
              child: Row(
                
                children: [
                  
                  
                  Text("Iced Mocha",style: TextStyle(fontSize: 43,color: Colors.brown[900],fontWeight: FontWeight.bold),textAlign: TextAlign.left,),
                  const SizedBox(width: 50,),
                  Text("₹150.00",style: TextStyle(fontSize: 30 ,color: Colors.brown[900],fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            
            Container(
              margin: const EdgeInsets.only(left: 20.0),
              child: Row(
                children: [
                  Text("Cup size",style: TextStyle(fontSize: 25,fontWeight:FontWeight.bold,color:  Colors.brown[900])),
                ],
              ),
            ),
            const SizedBox(height: 15,),
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 35),
                  height: 40,width: 110,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(border:Border.all(width: 2.0),borderRadius: const BorderRadius.all(Radius.circular(10.0),)),
                  child: Text("Small",style: TextStyle(fontSize: 20 ,color: Colors.brown[900]),),
              )  ,    
               Container(
                  margin: const EdgeInsets.only(left: 25),
                  height: 40,width: 110,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: Colors.brown[900],border:Border.all(width: 1.0),borderRadius:const BorderRadius.all(Radius.circular(10.0),)),
                  child: const Text("Medium",style: TextStyle(fontSize: 20 ,color: Colors.white),),
              ) ,     

               Container(
                                  

                  margin:const EdgeInsets.only(left: 25,right: 25),
                  height: 40,width: 110,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(border:Border.all(width: 2.0),borderRadius: const BorderRadius.all(Radius.circular(10.0),)),
                  child: Text("Large",style: TextStyle(fontSize: 20 ,color: Colors.brown[900]),),
              )    
                      ],

            ),
            const SizedBox(height: 20,),
            Container(
              margin:const EdgeInsets.only(left: 20),
              
            child: Row(
                children: [
                  Text("Description",style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold,color:  Colors.brown[900])),
                ],
            )
            ),
            const SizedBox(height: 10,),
            Container(
              margin:const EdgeInsets.only(left:20.0,right: 20.0),
              child: Text("Chilled espresso blended with rich chocolate and milk, served over ice for a refreshing, energizing treat."
              ,style: TextStyle(fontSize: 20,color:  Colors.brown[600])),
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                const SizedBox(width: 20,),
                Text("280 Cal.",style: TextStyle(fontSize: 35,fontWeight:FontWeight.bold,color:  Colors.brown[900])),
                const SizedBox(width: 150,),
                Container(
                  alignment: Alignment.center,
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(border:Border.all(width: 2),borderRadius: const BorderRadius.all(Radius.circular(10.0))),
                  child:const Icon(Icons.remove,size: 30,),

                ),
                const SizedBox(width: 10,),
                Text("1",style: TextStyle(fontSize: 30,fontWeight:FontWeight.bold,color:  Colors.brown[900])),
                const SizedBox(width: 10,),
                Container(

                  alignment: Alignment.center,
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(color:Colors.brown[900],border:Border.all(width: 2),borderRadius: const BorderRadius.all(Radius.circular(10.0))),
                  child:const Icon(Icons.add,size: 30,color: Colors.white,),

                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(20.0),
              alignment: Alignment.center,
              height: 50,
              width: 325,
              decoration: BoxDecoration(color:Colors.brown[900],border:Border.all(width: 2),borderRadius: const BorderRadius.all(Radius.circular(15.0))),
              child: const Text("Add To Cart",style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold,color:  Colors.white)),

            )
          ],
        ),
        

      ),
    );
  }

}