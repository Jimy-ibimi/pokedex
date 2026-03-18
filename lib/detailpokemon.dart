import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/bg_icon_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/current_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/decrement_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/header_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/id_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/increment_detailpokemon.dart';
import 'package:pokemon_ibimi/component/detailpokemoncomponent/descriptionpokemon.dart';
import 'package:provider/provider.dart';

class Detailpokemon extends StatefulWidget {
  const Detailpokemon({super.key});

  @override
  State<Detailpokemon> createState() => _DetailpokemonState();
}

class _DetailpokemonState extends State<Detailpokemon> {
  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    int indexpokemon = pokeproviders.indexpokemon; // Récupérez l'index du

    return Scaffold(
      backgroundColor: Color(
        "${pokemons[indexpokemon]['color']}".hashCode,
        // ignore: deprecated_member_use
      ).withOpacity(0.8), // Couleur de fond de l'AppBar

      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 30),
        child: GestureDetector(
          onHorizontalDragStart: (details) {
            // Logique pour détecter le glissement vers la gauche ou la droite
            if (indexpokemon > 0 &&
                details.globalPosition.dx <
                    MediaQuery.of(context).size.width / 2) {
              // Glissement vers la gauche
              pokeproviders.decrementIndexPokemon();
            } else if (indexpokemon < pokemons.length - 1 &&
                details.globalPosition.dx >
                    MediaQuery.of(context).size.width / 2) {
              // Glissement vers la droite
              pokeproviders.incrementIndexPokemon();
            }
          },
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 1000, // Assurez-vous que le conteneur a une taille
                  ),
                  BgIconDetailpokemon(),
                  HeaderDetailpokemon(),
                  DecrementDetailpokemon(),
                  IncrementDetailpokemon(),
                  IdDetailpokemon(),
                  Descriptionpokemon(),
                  CurrentDetailpokemon(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
