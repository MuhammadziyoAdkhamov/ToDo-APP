import 'package:hive/hive.dart';

class ToDoDataBase {
  // todolist ma'lumotlari
  List todoList = [];

  // reference our box
  final _mybox = Hive.box('mybox');

  // agar malumot bolmasa 1-marta kirganda ko'rinadi
  void createInitData() {
    todoList = [
      ["5:00 da uyg'onish", false],
      ["22:00 da uxlash", false],
    ];
  }

  void ladData() {
    todoList = _mybox.get("TODOLIST");
  }

  void updateData() {
    _mybox.put("TODOLIST", todoList);
  }
}
