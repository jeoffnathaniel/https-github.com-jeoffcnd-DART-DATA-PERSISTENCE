import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:my_app/model/model_expenseEntry.dart';

class ExpenseProvider with ChangeNotifier {
  final List<Expense> _expenseEntries = [];

  // since private, getters
  List<Expense> get expenseEntries => _expenseEntries;

  // notifylisteners para mag show doon sa flutter mismo
  void addExpenseEntry(Expense entry) {
    _expenseEntries.add(entry);
    notifyListeners();
  }

  void removeExpenseEntry(int i) {
    // a specific index will be removed
     _expenseEntries.removeAt(i);
    notifyListeners();
  }
}
