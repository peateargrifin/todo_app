import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/data/database.dart';
import 'package:hive/hive.dart';
import 'package:todo/util/todo_tile.dart';

import '../util/dialoge.dart';

class todo_page extends StatefulWidget {
  todo_page({super.key});



  //list

  @override



  State<todo_page> createState() => _todo_pageState();
}

class _todo_pageState extends State<todo_page> {
  TextEditingController mycontrol = TextEditingController();

  final box=Hive.box('dibba');

  todo_db db= todo_db();

  // List tasks=[
  //   ['exercise',false],
  //   ['make videos',false],
  //   ['soup',false],
  //   ['cry',false],
  // ];
  @override
  void initState() {

    if(box.get("tasks") == null){
      db.createdb();
    }else{
      db.load();
    }
    super.initState();
  }

  void checkboxchanged(bool? value, int index){
    setState(() {
      db.tasks[index][1] = !db.tasks[index][1];
    });
    db.update();
  }

  final mycontroller = TextEditingController();

  void savetask(){
    setState(() {
      db.tasks.add([mycontrol.text,false]);
      Navigator.of(context).pop();
    });
    db.update();
  }


  void greet() {
    setState(() {
      greetings = "hello, ${mycontrol.text} !!";
    });
  }

  void deletetask(int index){
    setState(() {
      db.tasks.removeAt(index);
    });
    db.update();
  }


  String greetings = '';

  void createnewtask(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Color(0xFF10F4C5),
        content: Container(
          height: 104,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextField(
                controller: mycontrol ,
                decoration: InputDecoration(
                  hintText: "enter task",
                  border: OutlineInputBorder(),
                ),
              ),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      db.tasks.add([mycontrol.text,false]);
                      Navigator.of(context).pop();
                    });
                  } , child: Text("ADD")),
                  ElevatedButton(onPressed: (){Navigator.of(context).pop();}, child: Text("CANCEL")),

                ],
              )
            ],
          ),

        ),
        //controller: mycontrol,
      );
    });

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: Center(
      //   child: Padding(
      //     padding: const EdgeInsets.all(16.0),
      //     child: Column(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         Text(greetings),
      //
      //         TextField(
      //           controller: mycontrol,
      //           decoration: InputDecoration(
      //             hintText: "enter your name",
      //             border: OutlineInputBorder(),
      //           ),
      //           style: TextStyle(fontSize: 20),
      //         ),
      //
      //         ElevatedButton(
      //           onPressed: greet,
      //           child: Text("TAP"),
      //           style: ElevatedButton.styleFrom(
      //             backgroundColor: Colors.amber,
      //             foregroundColor: Colors.black,
      //             shape: RoundedRectangleBorder(
      //               borderRadius: BorderRadius.circular(0),
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),// yaha tak textfields seekha

      backgroundColor: Colors.yellow[300],
      appBar: AppBar(
        title: Text("TO DO APP"),
        elevation: 0,
        backgroundColor: Colors.yellow[500],
        centerTitle: true,
      ),


      floatingActionButton: FloatingActionButton(
        onPressed: createnewtask,
        child: Icon(Icons.add),
        backgroundColor: Color(0xFF2DA189)),

      body: ListView.builder(
        itemCount: db.tasks.length,
        itemBuilder: (context,index){
          return todo_tile(task: db.tasks[index][0],
            task_complete: db.tasks[index][1],
            onChanged: (value)=> checkboxchanged(value,index),
            delet_func: (context) => deletetask(index),
          );

        }


        // children: [
        //   todo_tile(task: 'exercise',task_complete: false, onChanged:(p0){} ),
        //   todo_tile(task: 'make vid',task_complete: false, onChanged:(p1){}),
        //   todo_tile(task: 'soup',task_complete: false, onChanged:(p2){} ),
        //   todo_tile(task: 'cry',task_complete: false, onChanged:(p3){} ),
        // ],
      ),


    );
  }
}
