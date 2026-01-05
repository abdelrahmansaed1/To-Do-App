import 'package:flutter/material.dart';

import 'task.dart';

class TaskData extends ChangeNotifier {
  List<Task> tasks = [
    // Task(name: 'Go Shopping'),
    // Task(name: 'Buy a Gift'),
    // Task(name: 'Go to store'),
  ];

  void addTask(String newTaskTitle) {
    tasks.add(Task(name: newTaskTitle));
    notifyListeners();
  }

  void updateTask(Task task) {
    task.changDone();
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }
}
