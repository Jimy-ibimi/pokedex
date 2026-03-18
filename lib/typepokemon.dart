import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class Typepokemon extends StatefulWidget {
  const Typepokemon({super.key});

  @override
  State<Typepokemon> createState() => _TypepokemonState();
}

class _TypepokemonState extends State<Typepokemon> {
  @override
  Widget build(BuildContext context) {
    // Obtenez les informations du Pokémon
    final pokemon = Provider.of<ProviderPokemon>(
      context,
    ).les_pokemons[Provider.of<ProviderPokemon>(context).indexpokemon];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color("${pokemon['color']}".hashCode).withOpacity(1.0),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "${pokemon['types'][0][0].toString().toUpperCase()}${pokemon['types'][0].substring(1)}",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            if (pokemon['types'].length > 1)
              Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(
                    "${pokemon['color']} merci".hashCode,
                  ).withOpacity(1.0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "${pokemon['types'][1][0].toString().toUpperCase()}${pokemon['types'][1].substring(1)}",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
          ],
        ),
        Text(
          "à propos".toUpperCase(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(pokemon['color'].hashCode).withOpacity(1.0),
          ),
        ),
      ],
    );
  }
}
