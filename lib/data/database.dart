import 'package:hive/hive.dart';

class ToDoDataBase {
  List<List<dynamic>> toDoList = [];

  // Reference our Hive box
  final Box _myBox = Hive.box('myBox');

  // Create initial data if nothing exists
  void createInitialData() {
    toDoList = [
      ['Dummy Task', false],
    ];
  }

  // Load data from Hive
  void loadData() {
    // If no data exists yet, Hive will return null, so provide default
    toDoList = _myBox.get('TODOLIST', defaultValue: toDoList).cast<List<dynamic>>();
  }

  // Save data to Hive
  void updateDataBase() {
    _myBox.put('TODOLIST', toDoList);
  }
}
