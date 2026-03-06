import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/descriptionpokemon.dart';
import 'package:provider/provider.dart';

class Detailpokemon extends StatefulWidget {
  const Detailpokemon({super.key});

  @override
  State<Detailpokemon> createState() => _DetailpokemonState();
}

class _DetailpokemonState extends State<Detailpokemon> {
  List<Map<String, dynamic>> les_pokemons = [];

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
                  Positioned(
                    top: -10,
                    right: -15,
                    child: Icon(
                      Icons.catching_pokemon,
                      color: Colors
                          .white24, // Changez la couleur pour plus de visibilité
                      size: 300,
                    ),
                  ),
                  Positioned(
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
                  ),
                  Positioned(
                    top: 200,
                    child: indexpokemon > 0
                        ? IconButton(
                            onPressed: () {
                              // Logique pour aller au Pokémon précédent
                              pokeproviders.decrementIndexPokemon();
                            },
                            icon: Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,
                              size: 50,
                            ),
                          )
                        : Container(), // Affiche un conteneur vide si il n'y a pas de Pokémon précédent
                  ),
                  Positioned(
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
                  ),
                  Positioned(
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
                  ),
                  Positioned(
                    top: 260,
                    left: 0,
                    right: 0,
                    child: Descriptionpokemon(),
                  ),
                  Positioned(
                    bottom: 600,
                    right: 0,
                    left: 0,
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          AudioPlayer audioPlayer = AudioPlayer();
                          audioPlayer.play(
                            UrlSource(pokemons[indexpokemon]['cries']),
                          );
                        },
                        child: Image.network(
                          pokemons[indexpokemon]['image'],
                          height: 300,
                          width: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
