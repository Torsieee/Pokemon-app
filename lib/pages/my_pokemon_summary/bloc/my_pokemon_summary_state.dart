import '../../my_pokemon_list/model/my_pokemon.dart';

abstract class MyPokemonSummaryState {}

class MyPokemonSummaryLoading extends MyPokemonSummaryState {}

class MyPokemonSummaryLoaded extends MyPokemonSummaryState {
  final MyPokemon pokemon;

  MyPokemonSummaryLoaded(this.pokemon);
}

class MyPokemonSummaryDeleted extends MyPokemonSummaryState {}

class MyPokemonSummaryError extends MyPokemonSummaryState {
  final String message;

  MyPokemonSummaryError(this.message);
}
