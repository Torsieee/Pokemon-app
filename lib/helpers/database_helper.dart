import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:xml/xml.dart';

class DatabaseHelper {
  static Database? _database;
  static Map<String, String>? _queries;

  Future<Database> getDatabase() async {
    if (_database != null) {
      return _database!;
    }

    String folder = await getDatabasesPath();
    String path = join(folder, 'pokemon_explorer.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE my_pokemon (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            pokemon_id INTEGER NOT NULL UNIQUE,
            pokemon_name TEXT NOT NULL,
            image_url TEXT NOT NULL,
            pokemon_type TEXT NOT NULL,
            nickname TEXT NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  Future<String> getQuery(String name) async {
    if (_queries == null) {
      String xmlText = await rootBundle.loadString(
        'lib/assets/database_queries.xml',
      );
      var document = XmlDocument.parse(xmlText);
      Map<String, String> queries = {};

      for (var element in document.findAllElements('query')) {
        String queryName = element.getAttribute('name')!;
        queries[queryName] = element.innerText.trim();
      }

      _queries = queries;
    }

    String? sql = _queries![name];

    if (sql == null) {
      throw Exception('Query not found: $name');
    }

    return sql;
  }

  Future<bool> pokemonExists(int pokemonId) async {
    final db = await getDatabase();
    String sql = await getQuery('checkPokemonExists');

    final result = await db.rawQuery(sql, [pokemonId]);

    int total = result.first['total'] as int;
    return total > 0;
  }

  Future<int> insertPokemon({
    required int pokemonId,
    required String pokemonName,
    required String imageUrl,
    required String pokemonType,
    required String nickname,
  }) async {
    final db = await getDatabase();
    String sql = await getQuery('insertPokemon');

    return await db.rawInsert(sql, [
      pokemonId,
      pokemonName,
      imageUrl,
      pokemonType,
      nickname,
    ]);
  }

  Future<List<Map<String, dynamic>>> getAllPokemon() async {
    final db = await getDatabase();
    String sql = await getQuery('getAllPokemon');

    return await db.rawQuery(sql);
  }

  Future<Map<String, dynamic>?> getPokemonById(int id) async {
    final db = await getDatabase();
    String sql = await getQuery('getPokemonById');

    final result = await db.rawQuery(sql, [id]);

    if (result.isEmpty) {
      return null;
    }

    return result.first;
  }

  Future<int> deletePokemon(int id) async {
    final db = await getDatabase();
    String sql = await getQuery('deletePokemon');

    return await db.rawDelete(sql, [id]);
  }
}
