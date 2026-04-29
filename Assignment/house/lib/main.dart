import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          backgroundColor: Colors.grey[200],
          title:const Text(
            "Details",
            style: TextStyle(fontSize: 23,fontWeight: FontWeight.w600),
          ),
          leading: const Icon(Icons.arrow_back_sharp),
        ),
        body: Column(
          children: [
            Padding(
              padding:const EdgeInsets.only(top: 5, right: 20, left: 20),
              child: Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/house.jpeg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Night Hill Villa",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      Text(
                        "London, Night Hill",
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 18),
                          children: [
                            TextSpan(
                              text: '\$5900',
                              style: TextStyle(color: Colors.blue),
                              ),
                              TextSpan(
                                 text: ' /Month',
                                 style: TextStyle(color: Color.fromARGB(255, 129, 127, 127)),
                                 ),
                            ],
                        ),
                     )

                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    width: 110,
                    height: 160,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.weekend, size: 35, color: Colors.grey[800]),
                        const SizedBox(height: 10),
                        Text(
                          "Bedrooms",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 20,),
                       const Text(
                          "5",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                   Container(
                    width: 116,
                    height: 160,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.bathtub, size: 35, color: Colors.grey[800]),
                        SizedBox(height: 10),
                        Text(
                          "Bathrooms",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 20,),
                        Text(
                          "6",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 115,
                    height: 160,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.fullscreen,
                            size: 35, color: Colors.grey[800]),
                        SizedBox(height: 10),
                        Text(
                          "Sq. Feet",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 20,),
                        Text(
                          "7,000 ft",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.all(20),
            child: Text("Spacious and stylish villa featuring 4 bedrooms, 3 bathrooms, a modular kitchen, private garden, and terrace. Located in a prime area with easy access to schools, malls, and hospitals — perfect for comfortable family living.",style: TextStyle(fontSize: 17,), textAlign: TextAlign.start,),
            ),
            Padding(padding: EdgeInsets.all(20),
            child: Container(
              alignment: Alignment.center,
              
              height: 65,
              width: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: const Color.fromARGB(255, 49, 185, 248),

              ),
              child: Text("Rent Now",style: TextStyle(color: Colors.white, fontSize: 25),),
            ),)
          ],
        ),
      ),
    );
  }
}