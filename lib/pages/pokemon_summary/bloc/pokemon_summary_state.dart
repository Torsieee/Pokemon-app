import '../model/pokemon_summary.dart';

abstract class PokemonSummaryState {}

class PokemonSummaryLoading extends PokemonSummaryState {}

class PokemonSummaryLoaded extends PokemonSummaryState {
  final PokemonSummary pokemon;
  final String? message;
  final bool isError;

  PokemonSummaryLoaded(this.pokemon, {this.message, this.isError = false});
}

class PokemonSummaryError extends PokemonSummaryState {
  final String message;

  PokemonSummaryError(this.message);
}
