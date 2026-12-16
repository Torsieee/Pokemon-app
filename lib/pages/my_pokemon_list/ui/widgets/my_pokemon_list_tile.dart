import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/my_pokemon.dart';
import '../../bloc/my_pokemon_list_bloc.dart';
import '../../bloc/my_pokemon_list_event.dart';
import '../../../my_pokemon_summary/ui/screens/my_pokemon_summary_screen.dart';
class MyPokemonListTile extends StatelessWidget {
  final MyPokemon pokemon;

  const MyPokemonListTile({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    String name =
        pokemon.pokemonName[0].toUpperCase() + pokemon.pokemonName.substring(1);

    return ListTile(
      leading: CachedNetworkImage(
        imageUrl: pokemon.imageUrl,
        width: 60,
        height: 60,
        placeholder: (context, url) => const CircularProgressIndicator(),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
      title: Text(name),
      subtitle: Text(
        'Nickname: ${pokemon.nickname}\nType: ${pokemon.pokemonType}',
      ),
      isThreeLine: true,
            onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MyPokemonSummaryScreen(id: pokemon.id),
          ),
        );

        if (context.mounted) {
          context.read<MyPokemonListBloc>().add(FetchMyPokemonList());
        }
      },
    );
  }
}
