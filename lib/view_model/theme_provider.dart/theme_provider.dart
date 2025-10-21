import 'package:flutter/material.dart';
import 'package:structure/resources/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _kSelectedThemeKey = 'selected_theme';

  // All available themes
  final Map<String, ThemeData> _themes = {
    'green': AppTheme.greenTheme,
    'blue': AppTheme.blueTheme,
    'orange': AppTheme.orangeTheme,
    'purple': AppTheme.purpleTheme,
    
  };

  // ✅ Default theme is green (no late or null)
  ThemeData _currentTheme = AppTheme.greenTheme;
  String _currentId = 'green';

  ThemeData get currentTheme => _currentTheme;
  String get currentId => _currentId;


  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString(_kSelectedThemeKey);

    if (savedId != null && _themes.containsKey(savedId)) {
      _currentId = savedId;
      _currentTheme = _themes[savedId]!;
      notifyListeners();
    }
  }

  Future<void> changeTheme(String id) async {
    if (!_themes.containsKey(id)) return;

    _currentId = id;
    _currentTheme = _themes[id]!;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kSelectedThemeKey, id);

    notifyListeners();
  }
}
