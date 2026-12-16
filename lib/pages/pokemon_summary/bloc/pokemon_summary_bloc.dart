import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/pokemon_summary_repository.dart';
import 'pokemon_summary_event.dart';
import 'pokemon_summary_state.dart';

class PokemonSummaryBloc
    extends Bloc<PokemonSummaryEvent, PokemonSummaryState> {
  final PokemonSummaryRepository repository = PokemonSummaryRepository();

  PokemonSummaryBloc() : super(PokemonSummaryLoading()) {
    on<FetchPokemonSummary>(_onFetch);
    on<SavePokemon>(_onSave);
  }

  Future<void> _onFetch(
    FetchPokemonSummary event,
    Emitter<PokemonSummaryState> emit,
  ) async {
    emit(PokemonSummaryLoading());

    try {
      final pokemon = await repository.getPokemonSummary(event.id);
      emit(PokemonSummaryLoaded(pokemon));
    } catch (e) {
      emit(PokemonSummaryError('Could not load details. Please try again.'));
    }
  }

  Future<void> _onSave(
    SavePokemon event,
    Emitter<PokemonSummaryState> emit,
  ) async {
    try {
      bool saved = await repository.savePokemon(event.pokemon, event.nickname);

      if (saved) {
        emit(
          PokemonSummaryLoaded(event.pokemon, message: 'Successfully saved'),
        );
      } else {
        emit(
          PokemonSummaryLoaded(
            event.pokemon,
            message: 'This Pokémon is already saved',
            isError: true,
          ),
        );
      }
    } catch (e) {
      emit(
        PokemonSummaryLoaded(
          event.pokemon,
          message: 'Could not save. Please try again.',
          isError: true,
        ),
      );
    }
  }
}
