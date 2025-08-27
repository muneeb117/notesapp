import 'package:flutter/material.dart';

class AccessLogProvider extends ChangeNotifier {
  late DateTime selectedDate;
  
  AccessLogProvider() {
    final now = DateTime.now();
    selectedDate = DateTime(now.year, now.month, now.day);
  }
  
  final List<Map<String, dynamic>> logEntries = [
    {
      'date': '3 Wed 2025',
      'time': '12:23',
      'title': 'Title Goes here',
      'description': 'Lorem ipsem is a dummy text.',
    },
    {
      'date': '3 Wed 2025',
      'time': '12:23',
      'title': 'Title Goes here',
      'description': 'Lorem ipsem is a dummy text.',
    },
    {
      'date': '3 Wed 2025',
      'time': '12:23',
      'title': 'Title Goes here',
      'description': 'Lorem ipsem is a dummy text.',
    },
    {
      'date': '3 Wed 2025',
      'time': '12:23',
      'title': 'Title Goes here',
      'description': 'Lorem ipsem is a dummy text.',
    },
  ];
  
  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }
  
  void previousMonth() {
    final newMonth = selectedDate.month - 1;
    final newYear = newMonth == 0 ? selectedDate.year - 1 : selectedDate.year;
    final month = newMonth == 0 ? 12 : newMonth;
    final daysInMonth = DateTime(newYear, month + 1, 0).day;
    final day = selectedDate.day > daysInMonth ? daysInMonth : selectedDate.day;
    
    selectedDate = DateTime(newYear, month, day);
    notifyListeners();
  }
  
  void nextMonth() {
    final newMonth = selectedDate.month + 1;
    final newYear = newMonth == 13 ? selectedDate.year + 1 : selectedDate.year;
    final month = newMonth == 13 ? 1 : newMonth;
    final daysInMonth = DateTime(newYear, month + 1, 0).day;
    final day = selectedDate.day > daysInMonth ? daysInMonth : selectedDate.day;
    
    selectedDate = DateTime(newYear, month, day);
    notifyListeners();
  }
}