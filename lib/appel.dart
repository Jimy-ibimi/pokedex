import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

class Appel {
  Future<Map<String, dynamic>?> fetchPokemonByName(String name) async {
    final url = Uri.parse("https://pokeapi.co/api/v2/pokemon/$name");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonResponse = convert.jsonDecode(response.body);

      // Récupération de la description
      final speciesUrl = Uri.parse(
        "https://pokeapi.co/api/v2/pokemon-species/${jsonResponse['id']}",
      );
      final speciesResponse = await http.get(speciesUrl);

      String description = 'No description available.'; // Message par défaut
      String color = 'No color available.'; // Message par défaut
      if (speciesResponse.statusCode == 200) {
        final speciesResponseJson = convert.jsonDecode(speciesResponse.body);
        final flavorTextEntries = speciesResponseJson['flavor_text_entries'];
        color = speciesResponseJson['color']['name'] ?? color;
        print(
          " la couleur du pokemon : ${speciesResponseJson['color']['name']}",
        );

        // Vérifiez que flavorTextEntries existe et n'est pas vide
        if (flavorTextEntries != null && flavorTextEntries.isNotEmpty) {
          description =
              flavorTextEntries.firstWhere(
                (entry) => entry['language']['name'] == 'fr',
                orElse: () => null,
              )?['flavor_text'] ??
              description;
        }
      } else {
        print('Failed to load species information.');
      }

      print("Voila la description : ${description}");

      return {
        "id": jsonResponse['id'],
        'name': jsonResponse['name'],
        'image': jsonResponse['sprites']['front_default'],
        "description": description,
        "weight": jsonResponse['weight'],
        "height": jsonResponse['height'],
        "moves": jsonResponse['moves']
            .map((moveInfo) => moveInfo['move']['name'])
            .toList(),
        'stats': jsonResponse['stats']
            .map(
              (statInfo) => {
                'name': statInfo['stat']['name'],
                'base_stat': statInfo['base_stat'],
              },
            )
            .toList(),

        "cries": jsonResponse["cries"]['latest'],
        "types": jsonResponse['types']
            .map((typeInfo) => typeInfo['type']['name'])
            .toList(),
        "color": color,
        // Vous pouvez ajouter d'autres détails si nécessaire
      };
    } else if (response.statusCode == 404) {
      print("Pokémon not found");
      return null; // Pokémon non trouvé
    } else {
      throw Exception('Failed to load Pokémon');
    }
  }

  Future<List<Map<String, dynamic>>> fetchPokemons(int offset) async {
    final url = Uri.parse(
      "https://pokeapi.co/api/v2/pokemon?limit=20&offset=$offset",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonResponse = convert.jsonDecode(response.body);
      List<dynamic> results = jsonResponse['results'];

      // Récupérer les détails de chaque Pokémon en parallèle
      List<Map<String, dynamic>> pokemons = [];

      // Créer une liste de futures pour les requêtes
      List<Future<void>> futureList = results.map((item) async {
        var pokemonResponse = await http.get(Uri.parse(item['url']));
        if (pokemonResponse.statusCode == 200) {
          var pokemonDetails = convert.jsonDecode(pokemonResponse.body);
          // Récupération de la description
          final speciesUrl = Uri.parse(
            "https://pokeapi.co/api/v2/pokemon-species/${pokemonDetails['id']}",
          );
          final speciesResponse = await http.get(speciesUrl);

          String description =
              'No description available.'; // Message par défaut
          String color = 'No color available.'; // Message par défaut
          if (speciesResponse.statusCode == 200) {
            final speciesResponseJson = convert.jsonDecode(
              speciesResponse.body,
            );
            final flavorTextEntries =
                speciesResponseJson['flavor_text_entries'];
            color = speciesResponseJson['color']['name'] ?? color;

            // Vérifiez que flavorTextEntries existe et n'est pas vide
            if (flavorTextEntries != null && flavorTextEntries.isNotEmpty) {
              description =
                  flavorTextEntries.firstWhere(
                    (entry) => entry['language']['name'] == 'fr',
                    orElse: () => null,
                  )?['flavor_text'] ??
                  description;
            }
          } else {
            print('Failed to load species information.');
          }
          pokemons.add({
            "id": pokemonDetails['id'],
            'name': pokemonDetails['name'],
            'image': pokemonDetails['sprites']['front_default'],
            "weight": pokemonDetails['weight'],
            "height": pokemonDetails['height'],
            "moves": pokemonDetails['moves']
                .map((moveInfo) => moveInfo['move']['name'])
                .toList(),
            'stats': pokemonDetails['stats']
                .map(
                  (statInfo) => {
                    'name': statInfo['stat']['name'],
                    'base_stat': statInfo['base_stat'],
                  },
                )
                .toList(),

            "cries": pokemonDetails["cries"]['latest'],
            "types": pokemonDetails['types']
                .map((typeInfo) => typeInfo['type']['name'])
                .toList(),
            "description": description,
            "color": color,
          });
        } else {
          print('Failed to load details for ${item['name']}');
        }
      }).toList();

      // Attend que toutes les futures soient complètes
      await Future.wait(futureList);

      // Affiche l'URL pour le chargement suivant
      print("Voila le resultat : ${jsonResponse["next"]}");

      return pokemons;
    } else {
      throw Exception('Failed to load Pokémon');
    }
  }
}
