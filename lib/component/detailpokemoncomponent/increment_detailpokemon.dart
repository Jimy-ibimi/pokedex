import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class IncrementDetailpokemon extends StatelessWidget {
  const IncrementDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Positioned(
      top: 200,
      right: 0,
      child: indexpokemon < pokemons.length - 1
          ? IconButton(
              onPressed: () {
                // Logique pour aller au Pokémon suivant
                pokeproviders.incrementIndexPokemon();
              },
              icon: Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 50,
              ),
            )
          : Container(), // Affiche un conteneur vide si il n'y a pas de Pokémon suivant
    );
  }
}
