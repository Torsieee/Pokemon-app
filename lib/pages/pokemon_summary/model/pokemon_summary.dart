import 'package:equatable/equatable.dart';

class PokemonSummary extends Equatable {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final List<String> abilities;
  final int height;
  final int weight;
  final int baseExperience;
  final Map<String, int> stats;

  PokemonSummary({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.abilities,
    required this.height,
    required this.weight,
    required this.baseExperience,
    required this.stats,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        imageUrl,
        types,
        abilities,
        height,
        weight,
        baseExperience,
        stats,
      ];

  factory PokemonSummary.fromJson(Map<String, dynamic> json) {
    int id = json['id'];
    String name = json['name'];
    int height = json['height'];
    int weight = json['weight'];
    int baseExperience = json['base_experience'] ?? 0;

    String imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

    List<String> types = [];
    for (var item in json['types']) {
      types.add(item['type']['name']);
    }

    List<String> abilities = [];
    for (var item in json['abilities']) {
      abilities.add(item['ability']['name']);
    }

    Map<String, int> stats = {};
    for (var item in json['stats']) {
      String statName = item['stat']['name'];
      int statValue = item['base_stat'];
      stats[statName] = statValue;
    }

    return PokemonSummary(
      id: id,
      name: name,
      imageUrl: imageUrl,
      types: types,
      abilities: abilities,
      height: height,
      weight: weight,
      baseExperience: baseExperience,
      stats: stats,
    );
  }
}