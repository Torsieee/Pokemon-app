import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../my_pokemon_list/model/my_pokemon.dart';
import '../../bloc/my_pokemon_summary_bloc.dart';
import '../../bloc/my_pokemon_summary_event.dart';
import '../../bloc/my_pokemon_summary_state.dart';

class MyPokemonSummaryScreen extends StatelessWidget {
  final int id;

  const MyPokemonSummaryScreen({super.key, required this.id});

  String capitalize(String text) {
    return text[0].toUpperCase() + text.substring(1);
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }

  void confirmDelete(BuildContext context, MyPokemon pokemon) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Pokémon'),
          content: Text('Remove ${pokemon.nickname} from your list?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<MyPokemonSummaryBloc>().add(
                  DeleteMyPokemon(pokemon.id),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Widget buildDetails(BuildContext context, MyPokemon pokemon) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CachedNetworkImage(
            imageUrl: pokemon.imageUrl,
            width: 200,
            height: 200,
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
          const SizedBox(height: 16),
          infoRow('Name', capitalize(pokemon.pokemonName)),
          infoRow('ID', '#${pokemon.pokemonId}'),
          infoRow('Types', pokemon.pokemonType),
          infoRow('Nickname', pokemon.nickname),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => confirmDelete(context, pokemon),
              child: const Text('Delete'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyPokemonSummaryBloc()..add(FetchMyPokemon(id)),
      child: Scaffold(
        appBar: AppBar(title: const Text('My Pokémon Summary')),
        body: BlocConsumer<MyPokemonSummaryBloc, MyPokemonSummaryState>(
          listener: (context, state) {
            if (state is MyPokemonSummaryDeleted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Pokémon deleted')));
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is MyPokemonSummaryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MyPokemonSummaryError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    ElevatedButton(
                      onPressed: () {
                        context.read<MyPokemonSummaryBloc>().add(
                          FetchMyPokemon(id),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is MyPokemonSummaryLoaded) {
              return buildDetails(context, state.pokemon);
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
