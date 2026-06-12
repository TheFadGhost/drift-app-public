import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/scene.dart';

class PreferencesService {
  static const String _keyPremium = 'is_premium';
  static const String _keyScenes = 'saved_scenes';

  Future<void> savePremiumStatus(bool isPremium) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyPremium, isPremium);
  }

  Future<bool> loadPremiumStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyPremium) ?? false;
  }

  Future<void> saveScenes(List<Scene> scenes) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(scenes.map((s) => s.toJson()).toList());
    await prefs.setString(_keyScenes, encoded);
  }

  Future<List<Scene>> loadScenes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_keyScenes);
    if (encoded == null) return [];
    
    final List decoded = jsonDecode(encoded);
    return decoded.map((s) => Scene.fromJson(s)).toList();
  }
}
