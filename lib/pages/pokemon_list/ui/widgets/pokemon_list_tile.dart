import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../model/pokemon_list_item.dart';
import '../../../pokemon_summary/ui/screens/pokemon_summary_screen.dart';

class PokemonListTile extends StatelessWidget {
  final PokemonListItem pokemon;

  const PokemonListTile({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    String name = pokemon.name[0].toUpperCase() + pokemon.name.substring(1);

    return ListTile(
      leading: CachedNetworkImage(
        imageUrl: pokemon.imageUrl,
        width: 60,
        height: 60,
        placeholder: (context, url) => const CircularProgressIndicator(),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
      title: Text(name),
      subtitle: Text('#${pokemon.id}'),
            onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PokemonSummaryScreen(id: pokemon.id, name: pokemon.name),
          ),
        );
      },
    );
  }
}
