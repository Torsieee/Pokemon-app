import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/pokemon_list_repository.dart';
import 'pokemon_list_event.dart';
import 'pokemon_list_state.dart';

class PokemonListBloc extends Bloc<PokemonListEvent, PokemonListState> {
  final PokemonListRepository repository = PokemonListRepository();

  PokemonListBloc() : super(PokemonListLoading()) {
    on<FetchPokemonList>(_onFetch);
  }

  Future<void> _onFetch(
    FetchPokemonList event,
    Emitter<PokemonListState> emit,
  ) async {
    emit(PokemonListLoading());

    try {
      final list = await repository.getPokemonList();
      emit(PokemonListLoaded(list));
    } catch (e) {
      emit(PokemonListError('Could not load Pokémon. Please try again.'));
    }
  }
}
