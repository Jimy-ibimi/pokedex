import 'package:flutter/material.dart';

class Headerhompage extends StatelessWidget {
  const Headerhompage({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.catching_pokemon, color: Colors.white, size: 40),
        Text(
          'Pokedex',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
