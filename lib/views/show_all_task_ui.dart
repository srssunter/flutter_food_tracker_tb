// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_food_tracker_tb/views/add_task_ui.dart';


class ShowAllTaskUi extends StatefulWidget {
  const ShowAllTaskUi({super.key});

  @override
  State<ShowAllTaskUi> createState() => _ShowAllTaskUiState();
}

class _ShowAllTaskUiState extends State<ShowAllTaskUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red[800],
        title: Text(
          'FOOD TRACKER',
          style: TextStyle(
            color: Colors.yellow,
          ),
        ),
        centerTitle: true,
      ),
      //floatingActionButton
      floatingActionButton: FloatingActionButton(
        onPressed:(){
          //เปิดไปหน้า AddTaskUi แบบย้อนกลับได้
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTaskUi(),
            ),
          );
        },
        child: Icon(
          Icons.add,
          color: Colors.yellow,
        ),
        backgroundColor: Colors.red[800],
        ),
        //ตำแหน่งของ FloatingActionButton
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}