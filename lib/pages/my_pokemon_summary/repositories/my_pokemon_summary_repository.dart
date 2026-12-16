import '../../../helpers/database_helper.dart';
import '../../my_pokemon_list/model/my_pokemon.dart';

class MyPokemonSummaryRepository {
  DatabaseHelper dbHelper = DatabaseHelper();

  Future<MyPokemon?> getPokemon(int id) async {
    var row = await dbHelper.getPokemonById(id);

    if (row == null) {
      return null;
    }

    return MyPokemon.fromMap(row);
  }

  Future<void> deletePokemon(int id) async {
    await dbHelper.deletePokemon(id);
  }
}
