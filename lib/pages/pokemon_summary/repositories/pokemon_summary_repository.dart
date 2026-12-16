import '../../../helpers/database_helper.dart';
import '../../../services/api_service.dart';
import '../model/pokemon_summary.dart';

class PokemonSummaryRepository {
  final ApiService apiService = ApiService();
  final DatabaseHelper databaseHelper = DatabaseHelper();

  Future<PokemonSummary> getPokemonSummary(int id) async {
    final data = await apiService.get('/pokemon/$id');
    return PokemonSummary.fromJson(data);
  }

  Future<bool> savePokemon(PokemonSummary pokemon, String nickname) async {
    bool exists = await databaseHelper.pokemonExists(pokemon.id);

    if (exists) {
      return false;
    }

    await databaseHelper.insertPokemon(
      pokemonId: pokemon.id,
      pokemonName: pokemon.name,
      imageUrl: pokemon.imageUrl,
      pokemonType: pokemon.types.join(', '),
      nickname: nickname,
    );

    return true;
  }
}
