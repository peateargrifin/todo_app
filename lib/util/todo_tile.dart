import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class todo_tile extends StatelessWidget {
  final String task;
  final bool task_complete;
  Function(bool?)? onChanged;
  Function(BuildContext)? delet_func;


  todo_tile({
    super.key,
    required this.task,
    required this.task_complete,
    required this.onChanged,
    required this.delet_func,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 25.0, right: 25.0, top: 25.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: delet_func,
              icon: Icons.delete,
              backgroundColor: Color(0xFFB62248),

            )

          ],
        ),

        child: Container(
          padding: EdgeInsets.all(25.0),
          child: Row(
            children: [
              Checkbox(
                value: task_complete,
                onChanged: onChanged,
                activeColor: Color(0xFF123456),
              ),
              Text(
                task,
                style: TextStyle(
                  decoration: task_complete
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
                //style: TextStyle(decoration: task_complete ? TextDecoration.lineThrough : null),
              ),
            ],
          ),
          decoration: BoxDecoration(
            color: task_complete ? Colors.grey : Colors.amberAccent,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
