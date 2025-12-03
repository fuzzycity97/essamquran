import 'package:flutter/cupertino.dart';

class AppConfigProvider extends ChangeNotifier {
  String applanguge = 'en';

  void changeLanguge(String newLanguge) {
    if (applanguge == newLanguge) {
      return;
    }
    applanguge = newLanguge;
    notifyListeners();
  }
}
