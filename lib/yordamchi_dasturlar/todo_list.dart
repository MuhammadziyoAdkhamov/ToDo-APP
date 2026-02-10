import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoList extends StatelessWidget {
  final String? qaydNomi;
  final bool? qaydTugatildi;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? deleteFunction;

  const TodoList({
    super.key,
    required this.qaydNomi,
    required this.qaydTugatildi,
    required this.onChanged,
    required this.deleteFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, left: 25, right: 25),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(  borderRadius: BorderRadius.circular(20),
              onPressed: deleteFunction,
              icon: Icons.delete,backgroundColor: Colors.red,
            ),
          ],
        ),
        child: Container( 
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              //checkbox
              Checkbox(
                value: qaydTugatildi,
                onChanged: onChanged,
                activeColor: Colors.black,
              ),

              //qaydlar
              Text(
                "$qaydNomi",
                style: TextStyle(
                  decoration: qaydTugatildi == true
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  fontSize: 25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
