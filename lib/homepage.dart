import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/listpokemon.dart';
import 'package:pokemon_ibimi/popupmenubuttonsort.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController searchpokemon = TextEditingController();
  List<Map<String, dynamic>> les_pokemons = [];

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).padding.top;
    final pokeprovider = Provider.of<ProviderPokemon>(context);
    les_pokemons = pokeprovider.les_pokemons;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          color: Colors.red,
          padding: EdgeInsets.only(top: h, left: 5, right: 5, bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.catching_pokemon,
                        color: Colors.white,
                        size: 40,
                      ),
                      Text(
                        'Pokedex',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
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
                                  if (searchpokemon.text
                                      .toString()
                                      .trim()
                                      .isNotEmpty) {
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
                  ),
                ],
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white),
                    color: Colors.white,
                  ),
                  child: ListPokemon(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
