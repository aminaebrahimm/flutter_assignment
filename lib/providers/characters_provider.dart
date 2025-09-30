import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/api_service.dart';

class CharactersProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Character> characters = [];
  bool isLoading = false;
  String? error;

  Future<void> loadCharacters() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();
      characters = await _api.fetchCharacters();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
