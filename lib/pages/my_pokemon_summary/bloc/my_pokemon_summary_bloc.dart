import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/my_pokemon_summary_repository.dart';
import 'my_pokemon_summary_event.dart';
import 'my_pokemon_summary_state.dart';

class MyPokemonSummaryBloc
    extends Bloc<MyPokemonSummaryEvent, MyPokemonSummaryState> {
  MyPokemonSummaryRepository repository = MyPokemonSummaryRepository();

  MyPokemonSummaryBloc() : super(MyPokemonSummaryLoading()) {
    on<FetchMyPokemon>((event, emit) async {
      emit(MyPokemonSummaryLoading());

      try {
        var pokemon = await repository.getPokemon(event.id);

        if (pokemon == null) {
          emit(MyPokemonSummaryError('Pokémon not found'));
        } else {
          emit(MyPokemonSummaryLoaded(pokemon));
        }
      } catch (e) {
        emit(MyPokemonSummaryError('Failed to load Pokémon'));
      }
    });

    on<DeleteMyPokemon>((event, emit) async {
      try {
        await repository.deletePokemon(event.id);
        emit(MyPokemonSummaryDeleted());
      } catch (e) {
        emit(MyPokemonSummaryError('Failed to delete Pokémon'));
      }
    });
  }
}
