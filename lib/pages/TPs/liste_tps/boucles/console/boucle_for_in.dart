// ignore_for_file: avoid_print
import 'dart:io';

// Lit une ligne au clavier après avoir affiché une invite
String lire(String invite) {
  stdout.write(invite);
  return stdin.readLineSync() ?? '';
}

void exemple() {
  print('--- Boucle for in ---');
  List<int> list = [1, 2, 3, 4, 5, 6, 7, 10, 9];

  int sum = 0;

  for (int element in list) {
    sum += element;
  }

  print('Liste : $list');
  print('Somme : $sum');
}

void avecSaisie() {
  String saisie = lire('Saisir des entiers séparés par des espaces : ');
  List<int> nombres = [];
  for (String morceau in saisie.trim().split(RegExp(r'\s+'))) {
    int? valeur = int.tryParse(morceau);
    if (valeur != null) {
      nombres.add(valeur);
    }
  }

  if (nombres.isEmpty) {
    print('Erreur : aucun entier valide saisi');
    return;
  }

  int sum = 0;
  for (int element in nombres) {
    sum += element;
    print('élément = $element -> sum = $sum');
  }
  print('Liste : $nombres');
  print('Somme : $sum');
}

void main() {
  while (true) {
    print('\n=== Boucle for in ===');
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
