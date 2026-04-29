import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //Image searchbar 
        body: Column(
          children: [

            Stack(
  children: <Widget>[
 
    SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 300,
      child: Image.network(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS70mk6X9WJSQf2pLDmE1iK6vCWjlHwlJHETy5lX3BVo_FatuAZDL88KCyQrlpnCpc6Ts&usqp=CAU",
        fit: BoxFit.cover,
      ),
    ),

    Positioned(
      top: 20,
      left: 20,
      child: SizedBox(
        height: 50,
        width: 400,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromRGBO(255, 255, 255, 1.0), // Black background
                  prefixIcon: const Icon(Icons.search, color: Colors.black),
                  hintText: "Pay anyone on UPI",
                  hintStyle:const  TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 25,),
            Container(height:50,width:50,
            decoration:const BoxDecoration(
            color: Colors.grey,
            shape: BoxShape.circle,
          ),
            child:const Icon(Icons.account_circle,color: Colors.black,))
          ],
        ),
      ),
    ),
  ],
),
//  const SizedBox(height: 10,),
 //Scan any QR,Payanyone UI

 
    Row(
    children: [
      Container(
        margin: const EdgeInsets.all(15),
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.blue[200],
        ),
        child:  Icon(Icons.qr_code_scanner,size: 30,color: Colors.indigo[700],),
      ),
      Container(
        margin: const EdgeInsets.all(15),
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
                color: Colors.blue[200],
        ),
        child: Icon(Icons.payments_sharp,size: 30,color: Colors.indigo[700],),

      ),Container(
        margin: const EdgeInsets.all(15),
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
                color: Colors.blue[200],
   
        ),
                child:  Icon(Icons.account_balance,size: 30,color: Colors.indigo[700],),

      ),
      Container(
        margin: const EdgeInsets.all(15),
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.blue[200],
        ),
        child:  Icon(Icons.charging_station_outlined,size: 30,color: Colors.indigo[700],),

      )
    ],
   ),
 

          ],
        )
      ),
    );
  }
}
