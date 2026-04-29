import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ToDoUi extends StatefulWidget {
  const ToDoUi({super.key});

  @override
  State<ToDoUi> createState() => _ToDoUiState();
}

class _ToDoUiState extends State<ToDoUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset("assets/mdi_todo-auto.png"),
        title: Text("To-do list",style: GoogleFonts.quicksand(fontWeight: FontWeight.w700,fontSize: 26)),
      ),
    );
  }
}