import 'package:equatable/equatable.dart';

class PokemonListItem extends Equatable {
  final int id;
  final String name;
  final String imageUrl;

  PokemonListItem({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, imageUrl];

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    String name = json['name'];
    String url = json['url'];

    List<String> parts = url.split('/');
    int id = int.parse(parts[parts.length - 2]);

    String imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

    return PokemonListItem(id: id, name: name, imageUrl: imageUrl);
  }
}
