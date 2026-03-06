import 'package:flutter/material.dart';
import 'package:pokemon_ibimi/Provider.dart';
import 'package:pokemon_ibimi/appel.dart';
import 'package:pokemon_ibimi/homepage.dart';
import 'package:pokemon_ibimi/listpokemon.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProviderPokemon(),
        ), // Ajoute ton Provider ici
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
      ),
      home: MyHomePage(),
    );
  }
}
