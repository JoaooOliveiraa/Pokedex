import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class ApiService {
  static const String baseUrl = 'https://pokeapi.co/api/v2';

  // Busca os primeiros 20 Pokémon
  Future<List<Pokemon>> getPokemons({int limit = 20}) async {
    // Primeiro pega a lista de Pokémon
    final response = await http.get(Uri.parse('$baseUrl/pokemon?limit=$limit'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<Pokemon> pokemons = [];

      // Para cada Pokémon na lista, busca os detalhes
      for (var item in data['results']) {
        final detailResponse = await http.get(Uri.parse(item['url']));
        if (detailResponse.statusCode == 200) {
          pokemons.add(Pokemon.fromJson(json.decode(detailResponse.body)));
        }
      }
      return pokemons;
    } else {
      throw Exception('Erro ao carregar Pokémon: ${response.statusCode}');
    }
  }
}