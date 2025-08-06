import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settings extends ChangeNotifier {
  static const String _keyShowTranslations = 'showTranslations';
  static const String _keyShowHiragana = 'showHiragana';
  static const String _keyShowRomaji = 'showRomaji';
  static const String _keyShowSimpleFlashCards = 'showSimpleFlashCards';
  static const String _keyDailyFlashCardMin = 'dailyFlashCardMinimum';
  static const String _keyGeminiKey = 'geminiKey';

  bool _showTranslations = true;
  bool _showHiragana = true;
  bool _showRomaji = true;
  bool _showSimpleFlashCards = true;
  int _dailyFlashCardMinimum = 20;
  String _geminiKey = "";

  bool get showTranslations => _showTranslations;
  bool get showHiragana => _showHiragana;
  bool get showRomaji => _showRomaji;
  bool get showSimpleFlashCards => _showSimpleFlashCards;
  int get dailyFlashCardMinimum => _dailyFlashCardMinimum;
  String get geminiKey => _geminiKey;

  Settings([void Function(Settings)? callback]) {
    final future = _loadSettings();
    if (callback != null) {
      future.then((_) => callback(this));
    }
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _showTranslations =
        prefs.getBool(_keyShowTranslations) ?? _showTranslations;
    _showHiragana = prefs.getBool(_keyShowHiragana) ?? _showHiragana;
    _showRomaji = prefs.getBool(_keyShowRomaji) ?? _showRomaji;
    _showSimpleFlashCards =
        prefs.getBool(_keyShowSimpleFlashCards) ?? _showSimpleFlashCards;
    _dailyFlashCardMinimum =
        prefs.getInt(_keyDailyFlashCardMin) ?? _dailyFlashCardMinimum;
    _geminiKey = prefs.getString(_keyGeminiKey) ?? _geminiKey;
    notifyListeners();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyShowTranslations, _showTranslations);
    await prefs.setBool(_keyShowHiragana, _showHiragana);
    await prefs.setBool(_keyShowRomaji, _showRomaji);
    await prefs.setInt(_keyDailyFlashCardMin, _dailyFlashCardMinimum);
    await prefs.setString(_keyGeminiKey, _geminiKey);
  }

  void toggleShowTranslations(bool newValue) {
    if (_showTranslations != newValue) {
      _showTranslations = newValue;
      _saveSettings();
      notifyListeners();
    }
  }

  void toggleShowHiragana(bool newValue) {
    if (_showHiragana != newValue) {
      _showHiragana = newValue;
      if (!newValue) {
        _showRomaji = false;
      }
      _saveSettings();
      notifyListeners();
    }
  }

  void toggleShowRomaji(bool newValue) {
    if (_showRomaji != newValue && _showHiragana) {
      _showRomaji = newValue;
      _saveSettings();
      notifyListeners();
    }
  }

  void toggleShowSimpleFlashCards(bool newValue) {
    if (_showSimpleFlashCards != newValue) {
      _showSimpleFlashCards = newValue;
      _saveSettings();
      notifyListeners();
    }
  }

  void setDailyFlashCardMinimum(int newValue) {
    if (_dailyFlashCardMinimum != newValue) {
      _dailyFlashCardMinimum = newValue;
      _saveSettings();
      notifyListeners();
    }
  }

  void setGeminiKey(String newValue) {
    if (_geminiKey != newValue) {
      _geminiKey = newValue;
      _saveSettings();
      notifyListeners();
    }
  }
}
