import '../model/my_pokemon.dart';

abstract class MyPokemonListState {}

class MyPokemonListLoading extends MyPokemonListState {}

class MyPokemonListLoaded extends MyPokemonListState {
  final List<MyPokemon> pokemon;

  MyPokemonListLoaded(this.pokemon);
}

class MyPokemonListError extends MyPokemonListState {
  final String message;

  MyPokemonListError(this.message);
}
