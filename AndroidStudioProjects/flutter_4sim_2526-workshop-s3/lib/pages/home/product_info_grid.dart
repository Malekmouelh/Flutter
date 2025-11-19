import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/entities/game.dart';

class ProductInfoGrid extends StatelessWidget {
  final Game game;

  const ProductInfoGrid(this.game, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
        // IMAGE - plus petite
        ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
    child: Image.asset(
    game.image,
    height: 80,
    width: double.infinity,
    fit: BoxFit.cover,
    ),
    ),

    const SizedBox(height: 8),

    // TITRE - compact
    Padding(
    padding: const EdgeInsets.symmetric(horizontal: 6),
    child: Text(
    game.title,
    style: const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    ),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    textAlign: TextAlign.center,
    ),
    ),

    const SizedBox(height: 8),
    ],
    ),
    );
    }
}