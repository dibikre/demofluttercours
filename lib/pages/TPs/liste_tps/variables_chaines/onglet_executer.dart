import 'package:flutter/material.dart';

// Onglet qui indique quel fichier exécuter dans le terminal
class OngletExecuter extends StatelessWidget {
  final String titre;
  final String fichier; // chemin du fichier console à exécuter

  const OngletExecuter({
    super.key,
    required this.titre,
    required this.fichier,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 12),
          SelectableText(
            'executer le code: $fichier',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}