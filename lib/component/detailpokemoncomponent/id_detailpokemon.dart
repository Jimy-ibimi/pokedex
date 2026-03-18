import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class IdDetailpokemon extends StatelessWidget {
  const IdDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Positioned(
      right: 0,
      top: 20,
      child: Text(
        "#${pokemons[indexpokemon]['id'] < 10
            ? '00${pokemons[indexpokemon]['id']}'
            : pokemons[indexpokemon]['id'] < 100
            ? '0${pokemons[indexpokemon]['id']}'
            : pokemons[indexpokemon]['id']} ",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
