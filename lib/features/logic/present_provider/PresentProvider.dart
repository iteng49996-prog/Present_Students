import 'package:flutter/material.dart';

class Presentprovider extends ChangeNotifier {
  final List<String> students = [
    "Alaa", "Eman", "Hala", "Sara", "Lana", "Rahaf", "Bayan", "Jana"
  ];

  final Map<String, bool> attendance = {};

  bool isPresent(String name) => attendance[name] ?? false;

  void setPresent(String name) {
    attendance[name] = true;
    notifyListeners();
  }

  void setAbsent(String name) {
    attendance[name] = false;
    notifyListeners();
  }
}