import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:provider/provider.dart';

class Popupmenubuttonsort extends StatelessWidget {
  const Popupmenubuttonsort({super.key});

  @override
  Widget build(BuildContext context) {
    final pokeprovider = Provider.of<ProviderPokemon>(context);
    return PopupMenuButton<String>(
      icon: Text("#"), // Icône avec trois points verticaux
      onSelected: (String value) async {
        // Action à réaliser lorsque l'option est sélectionnée
        switch (value) {
          case "Trier par ID":
            pokeprovider.sortPokemonsById();
            break;
          case "Trier par nom":
            pokeprovider.sortPokemonsByName();
            break;
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: "Trier par ID",
            child: Row(
              children: [
                Icon(Icons.format_list_numbered_rounded),
                Text("Trier par ID"),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: "Trier par nom",
            child: Row(
              children: [Icon(Icons.sort_by_alpha), Text("Trier par nom")],
            ),
          ),
        ];
      },
    );
  }
}
