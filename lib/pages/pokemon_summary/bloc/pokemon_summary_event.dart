import '../model/pokemon_summary.dart';

abstract class PokemonSummaryEvent {}

class FetchPokemonSummary extends PokemonSummaryEvent {
  final int id;

  FetchPokemonSummary(this.id);
}

class SavePokemon extends PokemonSummaryEvent {
  final PokemonSummary pokemon;
  final String nickname;

  SavePokemon(this.pokemon, this.nickname);
}
