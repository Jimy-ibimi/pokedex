import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/popupmenubuttonsort.dart';
import 'package:provider/provider.dart' show Provider;

class Researchepokemonhomepage extends StatelessWidget {
  Researchepokemonhomepage({super.key});
  TextEditingController searchpokemon = TextEditingController();
  List<Map<String, dynamic>> les_pokemons = [];

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).padding.top;
    final pokeprovider = Provider.of<ProviderPokemon>(context);
    les_pokemons = pokeprovider.les_pokemons;
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            height: 35,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextFormField(
              controller: searchpokemon,
              decoration: InputDecoration(
                border: InputBorder.none,
                fillColor: Colors.white,
                filled: true,
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.red),
                prefixIcon: IconButton(
                  onPressed: () async {
                    if (searchpokemon.text.toString().trim().isNotEmpty) {
                      await pokeprovider.fetchPokemonByName(
                        searchpokemon.text.trim(),
                      );
                    } else {
                      pokeprovider
                          .fetchPokemons(); // Recharge la liste complète si le champ de recherche est vide
                    }
                  },
                  icon: Icon(Icons.search, color: Colors.red),
                ),
              ),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          height: 35,
          width: 35,
          child: Popupmenubuttonsort(),
        ),
      ],
    );
  }
}
