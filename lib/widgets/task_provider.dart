import 'package:flutter/material.dart';

class TaskPoovider extends ChangeNotifier {
  List<Map> currentTask = [{}];
  List<Map> deletedTask = [{}];

  void add() {
    Map<String, String> addTask = {};
    currentTask.add(addTask);
    notifyListeners();
  }

  void remove() {
    Map<String, String> remTask = {};
    currentTask.remove(remTask);
    notifyListeners();
  }
}
