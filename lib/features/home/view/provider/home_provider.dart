import 'package:flutter/material.dart';
import '../../data/model/profile_model.dart';

class HomeProvider extends ChangeNotifier {
  int _selectedProfileIndex = 0;
  
  int get selectedProfileIndex => _selectedProfileIndex;
  
  final List<Map<String, dynamic>> profiles = [
    {
      'name': 'Sarah Johnson',
      'role': 'RelationshipRole',
      'date': '12 April 2001',
      'image': 'assets/images/user.jpg',
    },
    {
      'name': 'Sarah Johnson',
      'role': 'RelationshipRole',
      'date': '12 April 2001',
      'image': 'assets/images/user.jpg',
    },
    {
      'name': 'Sarah Johnson',
      'role': 'RelationshipRole',
      'date': '12 April 2001',
      'image': 'assets/images/user.jpg',
    },
    {
      'name': 'Sarah Johnson',
      'role': 'RelationshipRole',
      'date': '12 April 2001',
      'image': 'assets/images/user.jpg',
    },
  ];
  
  void selectProfile(int index) {
    _selectedProfileIndex = index;
    final selectedProfile = ProfileModel(
      name: profiles[index]['name'],
      role: profiles[index]['role'],
      date: profiles[index]['date'],
      image: profiles[index]['image'],
    );
    ProfileModel.setSelectedProfile(selectedProfile);
    notifyListeners();
  }
  
  void addProfile() {
    notifyListeners();
  }
}