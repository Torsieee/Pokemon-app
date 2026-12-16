import 'package:equatable/equatable.dart';

class MyPokemon extends Equatable {
  final int id;
  final int pokemonId;
  final String pokemonName;
  final String imageUrl;
  final String pokemonType;
  final String nickname;

  MyPokemon({
    required this.id,
    required this.pokemonId,
    required this.pokemonName,
    required this.imageUrl,
    required this.pokemonType,
    required this.nickname,
  });

  @override
  List<Object?> get props => [
    id,
    pokemonId,
    pokemonName,
    imageUrl,
    pokemonType,
    nickname,
  ];

  factory MyPokemon.fromMap(Map<String, dynamic> map) {
    return MyPokemon(
      id: map['id'],
      pokemonId: map['pokemon_id'],
      pokemonName: map['pokemon_name'],
      imageUrl: map['image_url'],
      pokemonType: map['pokemon_type'],
      nickname: map['nickname'],
    );
  }
}
