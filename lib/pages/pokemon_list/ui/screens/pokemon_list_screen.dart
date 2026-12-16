import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/pokemon_list_bloc.dart';
import '../../bloc/pokemon_list_event.dart';
import '../../bloc/pokemon_list_state.dart';
import '../widgets/pokemon_list_tile.dart';
import '../../../my_pokemon_list/ui/screens/my_pokemon_list_screen.dart';

class PokemonListScreen extends StatelessWidget {
  const PokemonListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonListBloc()..add(FetchPokemonList()),
      child: Scaffold(
                appBar: AppBar(
                  title: const Text('Pokémon List'),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.favorite),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyPokemonListScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
        body: BlocBuilder<PokemonListBloc, PokemonListState>(
          builder: (context, state) {
            if (state is PokemonListLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PokemonListError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<PokemonListBloc>().add(FetchPokemonList());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is PokemonListLoaded) {
              return ListView.builder(
                itemCount: state.pokemon.length,
                itemBuilder: (context, index) {
                  return PokemonListTile(pokemon: state.pokemon[index]);
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
