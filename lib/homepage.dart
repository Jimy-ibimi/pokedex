import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/component/homepagecoponent/headerhompage.dart';
import 'package:pokemon_ibimi/component/homepagecoponent/researchepokemonhomepage.dart';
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
              Column(children: [Headerhompage(), Researchepokemonhomepage()]),
              ListPokemon(),
            ],
          ),
        ),
      ),
    );
  }
}
