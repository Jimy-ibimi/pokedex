import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class CurrentDetailpokemon extends StatelessWidget {
  const CurrentDetailpokemon({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Positioned(
      bottom: 600,
      right: 0,
      left: 0,
      child: Center(
        child: GestureDetector(
          onTap: () {
            AudioPlayer audioPlayer = AudioPlayer();
            audioPlayer.play(UrlSource(pokemons[indexpokemon]['cries']));
          },
          child: Image.network(
            pokemons[indexpokemon]['image'],
            height: 300,
            width: 300,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
