import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:to_do/database.dart';
import 'package:to_do/to_do_model.dart';
import 'package:intl/intl.dart';


class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  List<ToDoModel> todocards = [
    
  ];


  List colorlist = [
    const Color.fromRGBO(250, 232, 232, 1.0),
    const Color.fromRGBO(232, 237, 250, 1.0),
    const Color.fromRGBO(250, 249, 232, 1.0),
    const Color.fromRGBO(250, 232, 250, 1.0)

  ];

  @override
  void initState () {
    super.initState();
    getData();
  }
  void getData() async{
    List<Map> cardList = await TodoDatabase().getTodoItems();
    log("CARD LIST: $cardList");
    for(var element in cardList) {
      todocards.add(ToDoModel(title: element['title'], description: element['description'], date: element['date'],id: element['id']));

    }
    setState(() {
      
    });
  }
  void clearBottomsheet(){
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  void submit(bool doEdit,[ToDoModel? obj]){
    if(titleController.text.isNotEmpty && descriptionController.text.isNotEmpty && dateController.text.isNotEmpty){
      if(doEdit){
        obj!.title = titleController.text;
        obj.description = descriptionController.text;
        obj.date = dateController.text;

        Map<String, dynamic> mapobj = {
          'title':obj.title,
          'description':obj.description,
          'date':obj.date,
          'id':obj.id,
        };
        TodoDatabase().updateTodoItem(mapobj);
      }
      else{
        todocards.add(
          ToDoModel(title: titleController.text,
           description: descriptionController.text,
            date: dateController.text
            )
        );
        Map<String, dynamic> dataMap = {
          'title':titleController.text,
          'description':descriptionController.text,
          'date':dateController.text,
          
        };
        TodoDatabase().inserTodoItem(dataMap);
      }
      clearBottomsheet();
      setState(() {
        
      });
    }
    Navigator.of(context).pop();
  }
  void showbottomsheet(bool doEdit,[ToDoModel? obj]){
    showModalBottomSheet(context: context, builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Add Task",style: GoogleFonts.quicksand(fontSize: 22,fontWeight: FontWeight.w600))
              ],
            ),
            const SizedBox(height: 10,),
            Text("Title",style: GoogleFonts.quicksand(fontSize: 11,fontWeight: FontWeight.w400,color: const Color.fromRGBO(0, 139, 148, 1.0))),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide:const  BorderSide(
                    color: Color.fromRGBO(2, 167, 177, 1.0)
                  )
                )
              ),
            ),
            const SizedBox(height: 10,),

            Text("Description",style: GoogleFonts.quicksand(fontSize: 11,fontWeight: FontWeight.w400,color: const Color.fromRGBO(0, 139, 148, 1.0))),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide:const  BorderSide(
                    color: Color.fromRGBO(2, 167, 177, 1.0)
                  )
                )
              ),
            ),
            const SizedBox(height: 10,),

            Text("Date",style: GoogleFonts.quicksand(fontSize: 11,fontWeight: FontWeight.w400,color: const Color.fromRGBO(0, 139, 148, 1.0))),
            TextField(
              controller: dateController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide:const  BorderSide(
                    color: Color.fromRGBO(2, 167, 177, 1.0)
                  )
                ),
                suffixIcon:const  Icon(Icons.calendar_month_outlined),
              ),
              onTap: () async{
                DateTime? pickedDate = await showDatePicker(context: context, firstDate: DateTime(2025), lastDate: DateTime(2026));
                dateController.text = DateFormat.yMMMd().format(pickedDate!);
              },
            ),
            const SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: (){
                  if(doEdit){
                    submit(doEdit , obj);
                  }
                  else{
                    submit(doEdit);
                  }

                },style:const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Color.fromRGBO(0, 139, 148, 1))
                ), child: Text("Add",style: GoogleFonts.quicksand(fontSize: 25,fontWeight: FontWeight.w700,color: const Color.fromRGBO(255, 255, 255, 1.0)))),
              ],
            )
          ],
        ),
      );

    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        // leading: Padding(
          // padding: const EdgeInsets.(19),
          // child: 
           leading:
          
             Container(height:32,width:32,margin: const EdgeInsets.all(10), decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.8),
              color: const Color.fromRGBO(255, 255, 255, 1.0),
            ),  child:Image.asset("assets/mdi_todo-auto.png",)),
          
        // ),
        title: Text("To-do list",style: GoogleFonts.quicksand(fontSize: 26,fontWeight: FontWeight.w700,color: const Color.fromRGBO(255, 255, 255, 1.0)),),
        backgroundColor:const  Color.fromRGBO(2, 167, 177, 1.0),
      ),
      body: ListView.builder(itemCount: todocards.length, itemBuilder: (BuildContext context, int index){
        return Padding(
          padding: const EdgeInsets.all(15.0),
          child: Container(
            
            decoration: BoxDecoration(
              color: colorlist[index % colorlist.length],
              borderRadius: BorderRadius.circular(20)
            ),
            
            child: Column(
              children: [
                Row(
                  children: [
                    Container(margin: const EdgeInsets.all(15), height: 52,width: 52,decoration:const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),child: ClipRRect( 
                      borderRadius: BorderRadius.circular(30),
                      child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSs71NIBu5Js5jrpc8roiukHn4itNsH-fttfg&s;",
                      fit: BoxFit.cover,))),
                      const SizedBox(width: 10,),
                       Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10,),

                          Text(todocards[index].title,style: GoogleFonts.quicksand(fontSize:20,fontWeight: FontWeight.w600),),
                          const SizedBox(height: 10,),

                          Text(todocards[index].description,
                          style: GoogleFonts.quicksand(fontSize: 15,fontWeight: FontWeight.w500))
                        ],
                      ))

                  ],
                ),
                Padding(padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Text(todocards[index].date,style: GoogleFonts.quicksand(fontSize: 15,fontWeight: FontWeight.w500),),
                    const Spacer(),
                    GestureDetector(
                      onTap: (){
                        titleController.text = todocards[index].title;
                        descriptionController.text = todocards[index].description;
                        dateController.text = todocards[index].date;

                        showbottomsheet(true,todocards[index]);
                      },
                      child: const Icon(Icons.mode_edit_outlined,color: Color.fromRGBO(0, 139, 140, 1.0),)),
                    const SizedBox(width: 30,),
                    GestureDetector(
                      onTap: () {
                        int id = todocards[index].id;
                        todocards.removeAt(index);
                        TodoDatabase().deleteTodoItem(id);
                        
                        setState(() {
                          
                        });
                      },
                      child: const Icon(Icons.delete_outline_rounded,color: Color.fromRGBO(0, 139, 140, 1.0))),
                  ],
                ),)
              ],
            ),
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        clearBottomsheet();
        showbottomsheet(false);
      },
      
      
      backgroundColor: const Color.fromRGBO(0, 139, 148, 1.0),
      child: const Icon(Icons.add,color: Color.fromRGBO(255, 255, 255, 1),),),
    );
  }
}
