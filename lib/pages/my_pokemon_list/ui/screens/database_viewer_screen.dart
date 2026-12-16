import 'package:flutter/material.dart';

import '../../../../helpers/database_helper.dart';

class DatabaseViewerScreen extends StatelessWidget {
  const DatabaseViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('my_pokemon table')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: DatabaseHelper().getAllPokemon(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final rows = snapshot.data!;

          if (rows.isEmpty) {
            return const Center(child: Text('Table is empty'));
          }

          return SingleChildScrollView(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('id')),
                  DataColumn(label: Text('pokemon_id')),
                  DataColumn(label: Text('pokemon_name')),
                  DataColumn(label: Text('image_url')),
                  DataColumn(label: Text('pokemon_type')),
                  DataColumn(label: Text('nickname')),
                ],
                rows: rows.map((row) {
                  return DataRow(
                    cells: [
                      DataCell(Text('${row['id']}')),
                      DataCell(Text('${row['pokemon_id']}')),
                      DataCell(Text('${row['pokemon_name']}')),
                      DataCell(
                        SizedBox(
                          width: 200,
                          child: Text(
                            '${row['image_url']}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      DataCell(Text('${row['pokemon_type']}')),
                      DataCell(Text('${row['nickname']}')),
                    ],
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
