import 'package:flutter/material.dart';

class RecordProvider extends ChangeNotifier {
  bool isRecording = false;
  String recordingTime = '00:06';
  
  void toggleRecording() {
    isRecording = !isRecording;
    notifyListeners();
  }
  
  void stopRecording() {
    isRecording = false;
    notifyListeners();
  }
  
  void submitRecording() {
    isRecording = false;
    notifyListeners();
  }
}