import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/barchart.dart';
import 'package:pokemon_ibimi/detailcorporel.dart';
import 'package:pokemon_ibimi/typepokemon.dart';
import 'package:provider/provider.dart';

class Descriptionpokemon extends StatefulWidget {
  const Descriptionpokemon({super.key});

  @override
  State<Descriptionpokemon> createState() => _DescriptionpokemonState();
}

class _DescriptionpokemonState extends State<Descriptionpokemon> {
  @override
  Widget build(BuildContext context) {
    final pokemon = Provider.of<ProviderPokemon>(
      context,
    ).les_pokemons[Provider.of<ProviderPokemon>(context).indexpokemon];
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 100, bottom: 10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Typepokemon(),
          Text(
            "à propos".toUpperCase(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(pokemon['color'].hashCode).withOpacity(1.0),
            ),
          ),
          Detailcorporel(),
          SizedBox(height: 20),
          Text(
            pokemon['description'] ?? 'No description available.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 30),
          SizedBox(child: Container(child: BarChartSample7())),
        ],
      ),
    );
  }
}
