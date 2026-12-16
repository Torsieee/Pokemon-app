import '../../../services/api_service.dart';
import '../model/pokemon_list_item.dart';

class PokemonListRepository {
  final ApiService apiService = ApiService();

  Future<List<PokemonListItem>> getPokemonList() async {
    final data = await apiService.get('/pokemon?limit=20&offset=0');

    List results = data['results'];
    List<PokemonListItem> pokemonList = [];

    for (var item in results) {
      pokemonList.add(PokemonListItem.fromJson(item));
    }

    return pokemonList;
  }
}