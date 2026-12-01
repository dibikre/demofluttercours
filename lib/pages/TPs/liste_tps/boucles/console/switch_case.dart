// ignore_for_file: avoid_print
import 'dart:io';

// Lit une ligne au clavier après avoir affiché une invite
String lire(String invite) {
  stdout.write(invite);
  return stdin.readLineSync() ?? '';
}

void exemple() {
  print('--- Instruction conditionnelle switch case ---');
  // Liste de taille fixe
  List<int> list = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  // Liste de taille dynamique
  List<int> listPaire = List<int>.filled(0, 0, growable: true);
  List<int> listeImpaire = List<int>.filled(0, 0, growable: true);

  for (int e in list) {
    switch (e % 2) {
      case 0:
        listPaire.add(e);
        break;
      default:
        listeImpaire.add(e);
        break;
    }
  }

  print(listPaire);
  print(listeImpaire);
}

void avecSaisie() {
  String saisie = lire('Saisir des entiers séparés par des espaces : ');
  List<int> listPaire = [];
  List<int> listeImpaire = [];

  for (String morceau in saisie.trim().split(RegExp(r'\s+'))) {
    int? e = int.tryParse(morceau);
    if (e == null) continue;
    switch (e % 2) {
      case 0:
        listPaire.add(e);
        break;
      default:
        listeImpaire.add(e);
        break;
    }
  }

  if (listPaire.isEmpty && listeImpaire.isEmpty) {
    print('Erreur : aucun entier valide saisi');
    return;
  }

  print('Nombres pairs   : $listPaire');
  print('Nombres impairs : $listeImpaire');
}

void main() {
  while (true) {
    print('\n=== Condition switch case ===');
    print('1. Exécuter l\'exemple');
    print('2. Tester avec ma liste');
    print('0. Quitter');
    String choix = lire('Choix : ');
    if (choix == '1') {
      exemple();
    } else if (choix == '2') {
      avecSaisie();
    } else if (choix == '0') {
      print('Au revoir !');
      break;
    } else {
      print('Choix invalide');
    }
  }
}
