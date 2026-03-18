import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class Detailcorporel extends StatefulWidget {
  const Detailcorporel({super.key});

  @override
  State<Detailcorporel> createState() => _DetailcorporelState();
}

class _DetailcorporelState extends State<Detailcorporel> {
  @override
  Widget build(BuildContext context) {
    final pokemon = Provider.of<ProviderPokemon>(
      context,
    ).les_pokemons[Provider.of<ProviderPokemon>(context).indexpokemon];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start, // Alignement vertical
          children: [
            Expanded(
              // Enveloppez chaque colonne dans un Expanded
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "asset/img/weight.png",
                        width: 20,
                        height: 20,
                      ),
                      Text(
                        "${pokemon['weight'] / 10}kg",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 22), // Espacement entre les éléments

                  Text("Poids", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            Container(color: Colors.black, height: 60, width: 1),
            Expanded(
              // Enveloppez chaque colonne dans un Expanded
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "asset/img/straighten.png",
                        width: 20,
                        height: 20,
                      ),
                      Text(
                        "${pokemon['height'] / 10}m",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 22), // Espacement entre les éléments
                  Text("Taille", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            Container(color: Colors.black, height: 60, width: 1),
            Expanded(
              // Enveloppez chaque colonne dans un Expanded
              child: Column(
                children: [
                  Text(
                    "${pokemon['moves'][0]}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "${pokemon['moves'][1]}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text("Mouvements", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Text(
          pokemon['description'] ?? 'No description available.',
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
