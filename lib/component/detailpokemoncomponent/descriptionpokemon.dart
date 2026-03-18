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
    return Positioned(
      top: 260,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(left: 20, right: 20, top: 100, bottom: 10),
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Typepokemon(), Detailcorporel(), BarChartSample7()],
        ),
      ),
    );
  }
}
