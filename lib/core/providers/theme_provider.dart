import 'package:flutter/material.dart';
import 'package:news/core/remote/local/prefs_manager.dart';

class ThemeProvider extends ChangeNotifier{
  ThemeMode mode = ThemeMode.light;

  void initTheme(){
    mode = PrefsManager.getThemeMode();
    notifyListeners();
  }

  void changeTheme(ThemeMode newMode){
    mode = newMode;
    PrefsManager.saveThemeMode(newMode);
    notifyListeners();
  }
}