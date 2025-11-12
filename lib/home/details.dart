import 'package:flutter/material.dart';

class Details extends StatelessWidget {
  final String _image;
  final int _price;

  const Details(this._image , this._price,  {super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        child: Column(
          children: [
            Image.asset(_image, width: 170, height: 90,),
            SizedBox(height: 20),

            TextField(
              maxLines: null, // autorise plusieurs lignes
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Devil May Cry 5 est un jeu de combat développé par Capcom et sorti en 2019. "
                    "Il s'agit du cinquième volet principal de la série Devil May Cry. "
                    "Le jeu suit les aventures de Nero, un chasseur de démons, et de Dante, le protagoniste emblématique, "
                    "alors qu'ils affrontent une nouvelle menace démoniaque. Le gameplay est axé sur des combats rapides et stylisés, "
                    "avec une variété de combos et de techniques spéciales. "
                    "Le jeu a été salué pour ses graphismes impressionnants, son gameplay fluide et son histoire captivante, "
                    "en faisant un favori parmi les fans de la série et les amateurs de jeux d'action.",
              ),
            ),

            SizedBox(height: 30),

            Text("$_price TND", textScaleFactor: 2,),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
              },
              child: Text('Acheter'),
            ),          ],
        )

    );
  }
}