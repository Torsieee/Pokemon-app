import '../model/pokemon_list_item.dart';

abstract class PokemonListState {}

class PokemonListLoading extends PokemonListState {}

class PokemonListLoaded extends PokemonListState {
  final List<PokemonListItem> pokemon;

  PokemonListLoaded(this.pokemon);
}

class PokemonListError extends PokemonListState {
  final String message;

  PokemonListError(this.message);
}