import 'package:flutter/material.dart';
import 'package:todo/data/database.dart';
// import 'package:todo/yordamchi_dasturlar/alertdialog_box.dart';
import 'package:todo/yordamchi_dasturlar/todo_list.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BirinchiSahifa extends StatefulWidget {
  const BirinchiSahifa({super.key});

  @override
  State<BirinchiSahifa> createState() => _BirinchiSahifaState();
}

class _BirinchiSahifaState extends State<BirinchiSahifa> {
  TextEditingController textcontroller = TextEditingController();
  ToDoDataBase db = ToDoDataBase();

  //reference our box
  final _mybox = Hive.box('mybox');

  @override
  void initState() {
    // agar ilovaga kirganda qaydlar bo'sh bolsa bu chiqadi
    if (_mybox.get("TODOLIST") == null) {
      db.createInitData();
    } else {
      //agar malumot bor bo'lsa
      db.ladData();
    }

    super.initState();
  }

  // todolist bosilganda
  void checkBoxChanged(bool? bosildi, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateData();
  }
  void onSave() {
    if (textcontroller.text.isNotEmpty) { // Bo'sh bo'lmasa saqlaydi
      setState(() {
        db.todoList.add([textcontroller.text, false]);
      });
      textcontroller.clear(); // Matnni tozalaydi
      Navigator.of(context).pop();
      db.updateData();
    }
  }


  void yangiQaydKirit() {
    showDialog(
      context: context,
      builder: (context) => AlertDialogbox(
        controller: textcontroller,
        cancel: () => Navigator.of(context).pop(),
        save: () => onSave(),
      ),
    );
  }

  void deleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
    db.updateData();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      primary: true,
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Text("TO DO"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),

      body: SafeArea(
        child: ListView.builder(
          itemCount: db.todoList.length,
          itemBuilder: (context, index) {
            return TodoList(
              qaydNomi: db.todoList[index][0],
              qaydTugatildi: db.todoList[index][1],
              onChanged: (value) =>
                  checkBoxChanged(db.todoList[index][1], index),
              deleteFunction: (context) => deleteTask(index),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            yangiQaydKirit();
          });
        },
        backgroundColor: Colors.yellow,
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
