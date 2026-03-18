import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/detailpokemon.dart';
import 'package:provider/provider.dart';

class ListPokemon extends StatefulWidget {
  const ListPokemon({Key? key}) : super(key: key);

  @override
  _ListPokemonState createState() => _ListPokemonState();
}

class _ListPokemonState extends State<ListPokemon> {
  final ScrollController _scrollController = ScrollController();
  List<Map<String, dynamic>> les_pokemons = [];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final pokeproviders = Provider.of<ProviderPokemon>(context);
    if (pokeproviders.les_pokemons.isEmpty) {
      pokeproviders.fetchPokemons(); // Chargez seulement si la liste est vide
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      final pokeprovider = Provider.of<ProviderPokemon>(context, listen: false);
      pokeprovider.fetchPokemons(); // Chargez plus de Pokémon
    }
  }

  @override
  Widget build(BuildContext context) {
    final pokemons = Provider.of<ProviderPokemon>(context).les_pokemons;
    final pokeproviders = Provider.of<ProviderPokemon>(context);

    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white),
          color: Colors.white,
        ),
        child: GridView.builder(
          controller: _scrollController,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1,
          ),
          itemCount:
              pokemons.length +
              (Provider.of<ProviderPokemon>(context).isLoading ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == pokemons.length &&
                Provider.of<ProviderPokemon>(context).isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final p = pokemons[index];
            return GestureDetector(
              onTap: () {
                pokeproviders.setIndexPokemon(
                  index,
                ); // Mettez à jour l'index du Pokémon sélectionné
                // Naviguez vers la page de détails du Pokémon

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Detailpokemon()),
                );
              },
              child: Container(
                height: 100,
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Expanded(child: Image.network(p['image'])),
                    Text(p['name']),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll); // Nettoyer l'écouteur
    _scrollController.dispose(); // Nettoyer le contrôleur
    super.dispose();
  }
}
