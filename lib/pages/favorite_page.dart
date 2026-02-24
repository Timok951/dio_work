import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import '../models/jetfavorite.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Box<JetFavorite> jetBox = Hive.box("Jets");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Jets"),
      ),
      body: ValueListenableBuilder(
        valueListenable: jetBox.listenable(),
        builder: (context, Box<JetFavorite> box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text(
                "No favorite jets yet ✈️",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final jet = box.getAt(index);

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: const Icon(Icons.airplanemode_active),
                  title: Text(jet!.name),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      box.deleteAt(index);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}