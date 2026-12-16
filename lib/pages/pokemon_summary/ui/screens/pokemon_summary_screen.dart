import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/pokemon_summary_bloc.dart';
import '../../bloc/pokemon_summary_event.dart';
import '../../bloc/pokemon_summary_state.dart';
import '../../model/pokemon_summary.dart';
import '../widgets/nickname_form.dart';

class PokemonSummaryScreen extends StatelessWidget {
  final int id;
  final String name;

  const PokemonSummaryScreen({super.key, required this.id, required this.name});

  String capitalize(String text) {
    return text[0].toUpperCase() + text.substring(1);
  }

  Widget buildInfoRow(String label, String value) {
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

  Widget buildStatRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 130, child: Text(label)),
          SizedBox(width: 40, child: Text('$value')),
          Expanded(
            child: LinearProgressIndicator(value: value / 255, minHeight: 8),
          ),
        ],
      ),
    );
  }

  Widget buildDetails(PokemonSummary pokemon) {
    final statLabels = {
      'hp': 'HP',
      'attack': 'Attack',
      'defense': 'Defense',
      'special-attack': 'Special Attack',
      'special-defense': 'Special Defense',
      'speed': 'Speed',
    };

    List<Widget> statRows = [];
    for (var entry in statLabels.entries) {
      int value = pokemon.stats[entry.key] ?? 0;
      statRows.add(buildStatRow(entry.value, value));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CachedNetworkImage(
              imageUrl: pokemon.imageUrl,
              width: 200,
              height: 200,
              placeholder: (context, url) => const CircularProgressIndicator(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          const SizedBox(height: 16),
          buildInfoRow('Name', capitalize(pokemon.name)),
          buildInfoRow('ID', '#${pokemon.id}'),
          buildInfoRow('Types', pokemon.types.join(', ')),
          buildInfoRow('Abilities', pokemon.abilities.join(', ')),
          buildInfoRow('Height', '${pokemon.height / 10} m'),
          buildInfoRow('Weight', '${pokemon.weight / 10} kg'),
          buildInfoRow('Base Experience', '${pokemon.baseExperience}'),
          const SizedBox(height: 16),
          const Text(
            'Base Stats',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...statRows,
          const SizedBox(height: 24),
          NicknameForm(pokemon: pokemon),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonSummaryBloc()..add(FetchPokemonSummary(id)),
      child: Scaffold(
        appBar: AppBar(title: Text(capitalize(name))),
        body: BlocConsumer<PokemonSummaryBloc, PokemonSummaryState>(
          listener: (context, state) {
            if (state is PokemonSummaryLoaded && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: state.isError ? Colors.red : Colors.green,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is PokemonSummaryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PokemonSummaryError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<PokemonSummaryBloc>().add(
                          FetchPokemonSummary(id),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is PokemonSummaryLoaded) {
              return buildDetails(state.pokemon);
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
