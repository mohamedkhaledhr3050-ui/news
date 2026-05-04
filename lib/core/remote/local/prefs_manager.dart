import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static late SharedPreferences preferences;

  static Future<void> init()async{
    preferences = await SharedPreferences.getInstance();
  }

  static void saveThemeMode(ThemeMode newMode){
    if(newMode == ThemeMode.dark){
      preferences.setString("theme", "dark");
    }
    else{
      preferences.setString("theme", "light");
    }
  }

  static ThemeMode getThemeMode(){
    String value = preferences.getString("theme")??"light";

    if(value == "dark"){
      return ThemeMode.dark;
    }
    else{
      return ThemeMode.light;
    }
  }
}