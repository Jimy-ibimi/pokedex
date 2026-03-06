import 'package:flutter/material.dart';

class Statistiquesdebase extends StatefulWidget {
  const Statistiquesdebase({super.key});

  @override
  State<Statistiquesdebase> createState() => _StatistiquesdebaseState();
}

class _StatistiquesdebaseState extends State<Statistiquesdebase> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Statistiques de base".toUpperCase(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20),
          // Ajoutez ici les statistiques de base du Pokémon
          // Par exemple :
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("HP", style: TextStyle(fontSize: 16)),
              Text("45", style: TextStyle(fontSize: 16)),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Attack", style: TextStyle(fontSize: 16)),
              Text("49", style: TextStyle(fontSize: 16)),
            ],
          ),
          // Ajoutez d'autres statistiques selon vos besoins
        ],
      ),
    );
  }
}
