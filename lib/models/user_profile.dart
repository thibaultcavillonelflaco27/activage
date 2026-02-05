import 'package:flutter/foundation.dart';

class UserProfile extends ChangeNotifier {
  String firstName = '';
  String lastName = '';
  List<String> interests = [];

  void setProfile({
    required String firstName,
    required String lastName,
    required List<String> interests,
  }) {
    this.firstName = firstName;
    this.lastName = lastName;
    this.interests = interests;
    notifyListeners();
  }
}
