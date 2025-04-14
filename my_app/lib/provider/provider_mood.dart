import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:my_app/model/model_moodEntry.dart';

class MoodProvider with ChangeNotifier {
  final List<MoodEntry> _moodEntries = [];

  // since private, getters
  List<MoodEntry> get moodEntries => _moodEntries;

  // notifylisteners para mag show doon sa flutter mismo
  void addMoodEntry(MoodEntry entry) {
    _moodEntries.add(entry);
    notifyListeners();
  }

  void removeMoodEntry(int i) {
    // a specific index will be removed
     _moodEntries.removeAt(i);
    notifyListeners();
  }
}
