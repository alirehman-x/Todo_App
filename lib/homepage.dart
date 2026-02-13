import 'package:flutter/material.dart';
import 'package:todoapp/constants.dart';
import 'package:todoapp/data/database.dart';
import 'utils/todo_tile.dart';
import 'utils/dialogue_box.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}
class _HomepageState extends State<Homepage>{
  final _myBox = Hive.box('mybox');
  ToDoDataBase db = ToDoDataBase();
  @override
  void initState(){
    if (_myBox.get("TODOLIST")== null){
      db.createInitialData();
    } else {
      db.loadData();
    }
    super.initState();
  }
  final _controller= TextEditingController();
  
  // List <List<dynamic>> toDoList = [
  //   ['Text 1', false],
  //   ['Text 2', false],
  //   ['Text 3', false],
  // ];
  void checkBoxChanged(int index, bool? value){
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  void saveNewTask(){
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase();
  }

  void addNewTask(){
    showDialog(context: context, builder: (context){
      return DialogueBox(
        controller: _controller,
        onSave: saveNewTask,
        onCancel: () => Navigator.of(context).pop(),
      );
    });
    db.updateDataBase();
  }
  void deleteTask(int index){
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
        centerTitle: true,
        backgroundColor: AppColors.primaryDark,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewTask,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusLarge)),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(index, value!),
            onDelete:(context)=> deleteTask(index),
          );
        },
      ),
    );
  }
}