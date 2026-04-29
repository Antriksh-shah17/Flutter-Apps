import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.grey[200],
          leading: const Icon(Icons.arrow_back_ios_new,size: 25,weight: 40,),
          title: const Text("PropertyDetails",style: TextStyle(fontSize: 25),),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: 
            Column(
                  
              children: [ 
                
                Container(
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.all(30),
                  
                  height: 350,
                  width: 450,
                  decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
                  ),
                  child: ClipRRect(
            
            borderRadius: const BorderRadius.all(Radius.circular(25.0)),
            child: Image.asset(
              "assets/image/house.jpeg",
              height: 350,
              width: 450,
              fit: BoxFit.cover, 
            ),
                  ),
                ),
            
                
                  
                  Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 30),
                  child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Dream House",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 27),
            ),
                  ),
                ),
                const SizedBox(height: 5,),
            
            
            
            Row(
              children: [
                 Padding(padding: const EdgeInsets.only(left: 20),child:Icon(Icons.square_outlined,color: Colors.yellow[600],size: 30,),),
                const SizedBox(width: 5,),
                const Text("230 m",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300)),
            
                const SizedBox(width: 20,),
                Icon(Icons.bed,color:Colors.yellow[600],size: 30),
                const SizedBox(width: 5,),
                const Text("3 Bedrooms",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300)),
            
                const SizedBox(width: 20,),
                Icon(Icons.bathroom,color:Colors.yellow[600],size: 30),
                const SizedBox(width: 5,),
                const Text("4 Bathrooms",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300)),
              ],
            ),
            
            const SizedBox(height: 5,),
            
            Row(
              children: [
            
            
                Container(
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.all(30),
                  
                  height: 130,
                  width: 130,
                  decoration:const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(50.0)),
                  ),
                  child: ClipRRect(
            
            borderRadius:const BorderRadius.all(Radius.circular(50.0)),
            child: Image.asset(
              "assets/image/owner.jpeg",
              height: 130,
              width: 130,
              fit: BoxFit.cover, 
            ),
                  ),
                ),
            
               const SizedBox(width: 10,),
               const Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
             Text("Owner",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300)),
            
            SizedBox(height: 10,),
            Text("Mark Wood",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold))
                  ],
                ),
               const SizedBox(width: 100,),
                Container(height: 40,width: 40,
                decoration: BoxDecoration(
            borderRadius:const BorderRadius.all(Radius.circular(50.0)),color: Colors.grey[300]),child: const Icon(Icons.call,color: Colors.green,),
                ),
                const SizedBox(width: 15,),
                Container(height: 40,width: 40,
                decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(50.0)),color: Colors.grey[300]),child: const Icon(Icons.message,color: Colors.green,),
                )
                
            
                
            
              ],
            ),
            const Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(padding: EdgeInsets.only(left: 20),child: 
                Align(alignment: Alignment.centerLeft,child: 
                Text("Description",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)))),
                Padding(padding: EdgeInsets.only(left: 20),child: 
                Align(alignment: Alignment.centerLeft,child: 
                Text("Welcome to your Dream House — a perfect blend of elegance, comfort, and modern living. Nestled in a serene neighborhood, this beautifully designed home features spacious interiors, natural lighting, and premium finishes throughout. With 3 luxurious bedrooms, 2 modern bathrooms, a fully equipped modular kitchen, and a cozy living room that opens into a landscaped garden, this house is an ideal retreat for your family. Enjoy evenings on the private balcony, host gatherings in the backyard, and experience a lifestyle of peace and luxury every day. Designed with both functionality and aesthetics in mind, your Dream House is more than just a place — it’s your future home.",style: TextStyle(fontSize:15,)))),
              ],
            ),
            const SizedBox(height: 10,),
            
             Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(padding: EdgeInsets.only(left: 20),child: 
                Align(alignment: Alignment.centerLeft,child: 
                Text("Location",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)))),
               const SizedBox(height: 5,),
                Row(children: [
            
                Padding(padding: const EdgeInsets.only(left: 50),child: 
                Align(alignment: Alignment.centerLeft,child:Container(height: 40,width: 40,
                decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(50.0)),color: Colors.grey[300]),child: const Icon(Icons.location_on_outlined,color: Colors.green,),
                ))),
                const SizedBox(width: 10,),
                const Text("Palm Residency, Baner, Pune",style: TextStyle(fontSize:20,fontWeight: FontWeight.bold),)
                ],),
            
                const SizedBox(height: 20,),
                Row(
                  children: [
                    const Padding(padding: EdgeInsets.only(left: 20),child: 
                    Text("\$2000/month",style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,color: Colors.green))),
                    const SizedBox(width: 25,),
                    Container(height: 40,width: 200,
                    alignment: Alignment.center,
                decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(50.0)),color: Colors.green),child: const Text("Book Now",style:TextStyle( color: Colors.white)),
                  
                )
            
                  ],
                )
                
              ],
            )
            
                  
                ]
                ),
              ]
            ),
          
        ),
backgroundColor: Colors.grey[200],
      ),
    );
  }
}
