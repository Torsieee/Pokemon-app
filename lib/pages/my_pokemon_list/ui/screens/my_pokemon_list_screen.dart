import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/my_pokemon_list_bloc.dart';
import '../../bloc/my_pokemon_list_event.dart';
import '../../bloc/my_pokemon_list_state.dart';
import '../widgets/my_pokemon_list_tile.dart';
import 'database_viewer_screen.dart';

class MyPokemonListScreen extends StatelessWidget {
  const MyPokemonListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyPokemonListBloc()..add(FetchMyPokemonList()),
      child: Scaffold(
          appBar: AppBar(
          title: const Text('My Pokémon'),
          actions: [
            IconButton(
              icon: const Icon(Icons.storage),
              tooltip: 'View table',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DatabaseViewerScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<MyPokemonListBloc, MyPokemonListState>(
          builder: (context, state) {
            if (state is MyPokemonListLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MyPokemonListError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    ElevatedButton(
                      onPressed: () {
                        context.read<MyPokemonListBloc>().add(
                          FetchMyPokemonList(),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is MyPokemonListLoaded) {
              if (state.pokemon.isEmpty) {
                return const Center(child: Text('No saved Pokémon yet'));
              }

              return ListView.builder(
                itemCount: state.pokemon.length,
                itemBuilder: (context, index) {
                  return MyPokemonListTile(pokemon: state.pokemon[index]);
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
