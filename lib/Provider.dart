import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/appel.dart';

class ProviderPokemon with ChangeNotifier {
  List<Map<String, dynamic>> les_pokemons = [];
  int offset = 0;
  bool isLoading = false;
  int indexpokemon = 0;

  void setIndexPokemon(int index) {
    indexpokemon = index;
    notifyListeners();
  }

  void incrementIndexPokemon() {
    if (indexpokemon < les_pokemons.length - 1) {
      indexpokemon++;
      notifyListeners();
    }
  }

  void decrementIndexPokemon() {
    if (indexpokemon > 0) {
      indexpokemon--;
      notifyListeners();
    }
  }

  Future<void> fetchPokemons() async {
    if (isLoading) return; // Ne pas appeler si déjà en chargement
    isLoading = true;
    notifyListeners(); // Notifiez que le chargement a démarré

    final appel = Appel();
    final newPokemons = await appel.fetchPokemons(offset);
    les_pokemons.addAll(newPokemons); // Ajoutez plutôt que de remplacer
    offset += 20; // Incrémenter l'offset pour la prochaine requête
    isLoading = false; // Fin du chargement
    notifyListeners(); // Notifiez que le chargement est terminé
  }

  Future<void> fetchPokemonByName(String name) async {
    if (isLoading) return; // Ne pas appeler si déjà en chargement
    isLoading = true;
    notifyListeners(); // Notifiez que le chargement a démarré

    final appel = Appel();
    var lepokemon =
        (await appel.fetchPokemonByName(name)) ??
        {}; // Récupère le Pokémon ou un objet vide
    if (lepokemon.isNotEmpty) {
      les_pokemons.clear(); // Efface la liste actuelle
      les_pokemons.add(lepokemon); // Ajoute le Pokémon trouvé
    }

    isLoading = false; // Fin du chargement
    notifyListeners();
  }

  void sortPokemonsByName() {
    les_pokemons.sort(
      (a, b) => (a['name'] as String).compareTo(b['name'] as String),
    );
    notifyListeners();
  }

  void sortPokemonsById() {
    les_pokemons.sort((a, b) => (a['id'] as int).compareTo(b['id'] as int));
    notifyListeners();
  }
}
