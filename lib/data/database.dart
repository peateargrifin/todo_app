import 'package:hive_flutter/hive_flutter.dart';

class todo_db{
  final box= Hive.box('dibba');
  List tasks = [];

  void createdb(){
    tasks = [
      ["task1",false]
    ];
  }

  void load(){
    tasks=box.get("tasks");
  }

  void update(){

    box.put("tasks",tasks);
  }




}