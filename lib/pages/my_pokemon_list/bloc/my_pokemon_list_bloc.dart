import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/my_pokemon_list_repository.dart';
import 'my_pokemon_list_event.dart';
import 'my_pokemon_list_state.dart';

class MyPokemonListBloc extends Bloc<MyPokemonListEvent, MyPokemonListState> {
  MyPokemonListRepository repository = MyPokemonListRepository();

  MyPokemonListBloc() : super(MyPokemonListLoading()) {
    on<FetchMyPokemonList>((event, emit) async {
      emit(MyPokemonListLoading());

      try {
        var list = await repository.getMyPokemonList();
        emit(MyPokemonListLoaded(list));
      } catch (e) {
        emit(MyPokemonListError('Failed to load saved Pokémon'));
      }
    });
  }
}
