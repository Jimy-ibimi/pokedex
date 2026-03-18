import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class HeaderDetailpokemon extends StatelessWidget {
  const HeaderDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Positioned(
      child: Row(
        children: [
          IconButton(
            iconSize: 50,
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
          Text(
            "${pokemons[indexpokemon]['name'][0].toUpperCase()}${pokemons[indexpokemon]['name'].substring(1)}",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
