


import 'package:currency_converter/controller/api_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CurrencyController extends ChangeNotifier {
  final List<String> currencies = const [
    'USD','EUR','GBP','INR','JPY','AUD','CAD','CHF','CNY','SGD'
  ];

  final Map<String, String> flagByCode = const {
    'USD': '🇺🇸', 'EUR': '🇪🇺', 'GBP': '🇬🇧', 'INR': '🇮🇳', 'JPY': '🇯🇵',
    'AUD': '🇦🇺', 'CAD': '🇨🇦', 'CHF': '🇨🇭', 'CNY': '🇨🇳', 'SGD': '🇸🇬',
  };

  String from = 'USD';
  String to = 'INR';
  String amountText = '1';
  double rate = 1.0;
  bool isLoading = false;
  String? error;

  // ✅ Favorites
  List<String> favorites = [];

  // ✅ History
  List<Map<String, dynamic>> history7 = [];
  bool historyLoading = false;

  CurrencyController() {
    _loadPrefs();
  }

  double get convertedAmount {
    final amt = double.tryParse(amountText) ?? 0.0;
    return amt * rate;
  }

  bool get isFavorite => favorites.contains(_pairKey(from, to));

  get fromCurrency => null;

  get toCurrency => null;

  get converted => null;

  get amount => null;
  String _pairKey(String f, String t) => '$f->$t';

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    from = prefs.getString('from') ?? from;
    to = prefs.getString('to') ?? to;
    amountText = prefs.getString('amountText') ?? amountText;
    favorites = prefs.getStringList('favorites') ?? [];
    await refreshRate();
  }

  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('from', from);
    await prefs.setString('to', to);
    await prefs.setString('amountText', amountText);
    await prefs.setStringList('favorites', favorites);
  }

  void setFrom(String value) {
    from = value;
    _savePrefs();
    refreshRate();
    notifyListeners();
  }

  void setTo(String value) {
    to = value;
    _savePrefs();
    refreshRate();
    notifyListeners();
  }

  void setAmount(String value) {
    amountText = value;
    _savePrefs();
    notifyListeners();
  }

  void swap() {
    final old = from;
    from = to;
    to = old;
    _savePrefs();
    refreshRate();
    notifyListeners();
  }

  // ✅ Favorites
  void toggleFavorite() {
    final key = _pairKey(from, to);
    if (favorites.contains(key)) {
      favorites.remove(key);
    } else {
      favorites.add(key);
    }
    _savePrefs();
    notifyListeners();
  }

  // ✅ Fetch rate
  Future<void> refreshRate() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      rate = await ApiService.fetchRate(from: from, to: to);
    } catch (e) {
      error = e.toString();
      rate = 1.0;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ✅ Fetch 7-day history
  Future<void> loadHistory() async {
    historyLoading = true;
    history7 = [];
    notifyListeners();
    try {
      history7 = await ApiService.fetch7DayHistory(from: from, to: to);
    } catch (_) {
      history7 = [];
    } finally {
      historyLoading = false;
      notifyListeners();
    }
  }

  void setFromCurrency(String val) {}

  void setToCurrency(String val) {}

  void convertCurrency(double amt) {}

  void removeFavorite(String fav) {}

  void convert() {}
}
