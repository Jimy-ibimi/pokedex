import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class DecrementDetailpokemon extends StatelessWidget {
  const DecrementDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Positioned(
      top: 200,
      child: indexpokemon > 0
          ? IconButton(
              onPressed: () {
                // Logique pour aller au Pokémon précédent
                pokeproviders.decrementIndexPokemon();
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 50),
            )
          : Container(), // Affiche un conteneur vide si il n'y a pas de Pokémon précédent
    );
  }
}
