abstract class MyPokemonSummaryEvent {}

class FetchMyPokemon extends MyPokemonSummaryEvent {
  final int id;

  FetchMyPokemon(this.id);
}

class DeleteMyPokemon extends MyPokemonSummaryEvent {
  final int id;

  DeleteMyPokemon(this.id);
}
