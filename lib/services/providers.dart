import 'package:flutter/material.dart';

class HideNavigationBar extends ChangeNotifier {
  bool hide = false;

  void change(bool newvalue) {
    hide = newvalue;
    notifyListeners();
  }
}
