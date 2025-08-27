class ProfileModel {
  final String name;
  final String role;
  final String date;
  final String image;

  ProfileModel({
    required this.name,
    required this.role,
    required this.date,
    required this.image,
  });

  static ProfileModel? selectedProfile;

  static void setSelectedProfile(ProfileModel profile) {
    selectedProfile = profile;
  }

  static ProfileModel? getSelectedProfile() {
    return selectedProfile;
  }
}