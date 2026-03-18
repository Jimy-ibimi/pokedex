import 'package:flutter/material.dart';

class BgIconDetailpokemon extends StatelessWidget {
  const BgIconDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -10,
      right: -15,
      child: Icon(
        Icons.catching_pokemon,
        color: Colors.white24, // Changez la couleur pour plus de visibilité
        size: 300,
      ),
    );
  }
}
