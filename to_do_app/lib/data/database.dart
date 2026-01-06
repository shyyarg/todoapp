import 'package:hive/hive.dart';

class ToDoDatabase {

  List toDoList = [];

  //reference our box
  final _myBox = Hive.box('mybox');

  //run method if it is the first time ever opening app
  void createInitialData(){
    toDoList = [
      ["Do chores", false],
      ["Finish homework", false],
    ];
  }

  //load data from the database
  void loadData(){
    toDoList = _myBox.get("TODOLIST");
  }

  //update the database
  void updateDataBase(){
    _myBox.put("TODOLIST", toDoList);
  }

}