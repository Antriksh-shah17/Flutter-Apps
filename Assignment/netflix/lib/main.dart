import 'package:flutter/material.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
   MainApp({super.key});

  final List<Map> movielist = [
    {
    "category":"Comedy",
    "poster1":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_PVbJtBxmICIBFmBVo_gFA-YsuD6iA2ZiEA&s",
    "poster2":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxeO9KWxFrz25DBKt5bA7v2ElJwWbpqTqoYA&s",
    "poster3":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQz3yfJsLO8ldEW-c8ehOo6S6kID-QrjcXt8g&s",
    "poster4":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRusR_nXVuwdLpvCdaJxbYGJ050JUS7FKtbPw&s"
},
 {
    "category":"Action",
    "poster1":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5l0zvcKNTv17aW_v_e0LVktddyOEpIYnvWg&s",
    "poster2":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAhTyJHY830ANVi4b7IeHmEjsqu9V9255USg&s",
    "poster3":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIo4_amMd40pWriK0ChyzUiFsrB4vlQCcsFQ&s",
    "poster4":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQExGcuXZVIKcbqX_6h4XW4rgFGYPFBHj8OTw&s"
},
 {
    "category":"Thriller",
    "poster1":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfrdyjDq3fFxS6Sk-ir0CJ96KpnUuvAEdBZw&s",
    "poster2":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKv0OFs55DIJgXrBB6Irx2n_-pUcwNPbY3PQ&s",
    "poster3":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFmyM2WQNo_obA3TXywJLSauVckPhRt6w0zA&s",
    "poster4":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7lo6VdVE0M2J3bsVAuzZfSnlnihTIgaI3Vg&s"
},
 {
    "category":"Romance",
    "poster1":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOMgdqEPqSLSPnz-J_OYkQJOk_SfLSB09ALA&s",
    "poster2":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSgVz8fEu7wMSJQL7QNYp0isH5WtIE47cjNw&s",
    "poster3":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7HsZbzKgxt7cLM6TDvYDSqEQfulxbUcZ2_A&s",
    "poster4":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ67CWFQxB8ePWPo5OzvZMYMSXnjWtuvdF2qQ&s"
}
];

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: "Netflix",
      debugShowCheckedModeBanner: false,
      home: Scaffold(

        

        appBar: AppBar(title:Image.network("https://yt3.googleusercontent.com/CvgBA1ypUZNxOjiCX0l1V2FbAm7oSDPZE4YkMvkpT_4iLXQ3IXWVtBgWnznHxgtcUoj50TXqZA=s900-c-k-c0x00ffffff-no-rj",height: 40,width: 40,),
        actions: const [Icon(Icons.file_download,color: Colors.white,size: 30,),
        SizedBox(width: 40,),
        Icon(Icons.search,color: Colors.white,size: 30,)],
                backgroundColor: Colors.black,
),
        

        body: SingleChildScrollView(
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white,width: 2)
                  ),
                  height: 40,
                  width: 120,
                  child: const Text("TV Shows",style:  TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white),)
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white,width: 2)
                  ),
                  height: 40,
                  width: 100,
                  child: const Text("Movies",style:  TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white),)
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white,width: 2)
                  ),
                  height: 40,
                  width: 140,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text("Categories",style:  TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white),),
                       Icon(Icons.keyboard_arrow_down_sharp,color: Colors.white,size: 30,)
                    ],
                  )
                )

              ],
            ),

      Container(
  margin: const EdgeInsets.all(14), // Moved margin here
  height: 500,
  width: double.infinity,
  child: ClipRRect(
    
    borderRadius: BorderRadius.circular(20),
    child: Stack(
      children: [
        
        // Background image
        Positioned.fill(
          child: Image.network(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzu4r0bvH3xwYzDslhCxLEVkHNc2gOwlM0jg&s",
            fit: BoxFit.cover,
          ),
        ),

        // Example overlay text
        
        Positioned(
          left: 15,
          bottom: 30,
          child: Container(
            color: Colors.white,
            height: 40,
            width: 180,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               const Icon(Icons.play_arrow,size: 40,),
                Text(
                "Play",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.7),
                      blurRadius: 6,
                    ),
                  ],
                ),
                          ),
              ],
            ),

           
          ),
        ),
        const SizedBox(width: 20,),
        Positioned(
          right: 15,
          bottom: 30,
          
            child: Container(
              color: Colors.black,
              height: 40,
              width: 180,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add,size:  40,color: Colors.white,),
                  Text(
                  "My List",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.7),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                            ),
                ],
              ),
            
             
            ),
          
        ),


        // Example overlay button
       
      ],
    ),
  ),
),

            Padding(padding:const EdgeInsets.only(left: 10),child:Text(movielist[0]["category"],style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[0]["poster1"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[0]["poster2"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[0]["poster3"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[0]["poster4"]),)

              ],
            )
        ),

            Padding(padding: const EdgeInsets.only(left: 10),child:Text(movielist[1]["category"],style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[1]["poster1"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[1]["poster2"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[1]["poster3"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[1]["poster4"]),)

              ],
            )
        ),

            Padding(padding: const EdgeInsets.only(left: 10),child:Text(movielist[2]["category"],style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[2]["poster1"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[2]["poster2"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[2]["poster3"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[2]["poster4"]),)

              ],
            )
        ),

            Padding(padding: const EdgeInsets.only(left: 10),child:Text(movielist[3]["category"],style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[3]["poster1"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[3]["poster2"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[3]["poster3"]),),
                Container(height: 230,width: 130,margin:const EdgeInsets.all(20),child: Image.network(movielist[3]["poster4"]),)

              ],
            )
        )
          ]
        )
      
        
      ),
      backgroundColor: Colors.black,
      )
    );
  }
}
