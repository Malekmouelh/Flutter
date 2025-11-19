import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/entities/game.dart';
import 'home/product_info_grid.dart'; // nouvelle version ProductInfo pour grille verticale

class ProductGridPage extends StatelessWidget {
  final List<Game> games;

  const ProductGridPage({super.key, required this.games});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grille des jeux")),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: games.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,     // 2 cartes par ligne
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.3, // plus grand pour vertical
        ),
        itemBuilder: (context, index) {
          return ProductInfoGrid(games[index]);
        },
      ),
    );
  }
}