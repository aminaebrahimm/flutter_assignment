import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String base = 'https://rickandmortyapi.com/api';

  Future<List<Character>> fetchCharacters({int page = 1}) async {
    final uri = Uri.parse('$base/character?page=$page');
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      final body = json.decode(res.body) as Map<String, dynamic>;
      final results = body['results'] as List<dynamic>;
      return results.map((e) => Character.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to load characters (${res.statusCode})');
    }
  }
}
