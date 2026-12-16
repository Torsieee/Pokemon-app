  import 'dart:convert';
  import 'package:http/http.dart' as http;

  class ApiService {
    final String baseUrl = 'https://pokeapi.co/api/v2';

    Future<Map<String, dynamic>> get(String path) async {
      final response = await http.get(Uri.parse('$baseUrl$path'));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data');
      }
    }
  }       