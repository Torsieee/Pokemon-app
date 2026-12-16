import '../../../helpers/database_helper.dart';
import '../model/my_pokemon.dart';

class MyPokemonListRepository {
  DatabaseHelper dbHelper = DatabaseHelper();

  Future<List<MyPokemon>> getMyPokemonList() async {
    var rows = await dbHelper.getAllPokemon();
    List<MyPokemon> list = [];

    for (var row in rows) {
      list.add(MyPokemon.fromMap(row));
    }

    return list;
  }
}
