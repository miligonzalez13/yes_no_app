import 'package:flutter/material.dart';

class ContactProvider extends ChangeNotifier {
  String _contactName = "Pablo";

  String get contactName => _contactName;

  void setContactName(String newName) {
    _contactName = newName;
    notifyListeners();
  }
}
