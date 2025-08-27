import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController relationshipRoleController = TextEditingController();

  ProfileProvider() {
    fullNameController.text = 'Your full name';
    dateOfBirthController.text = 'DOB';
    relationshipRoleController.text = 'Kid';
  }

  void saveProfile() {
    notifyListeners();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    dateOfBirthController.dispose();
    relationshipRoleController.dispose();
    super.dispose();
  }
}