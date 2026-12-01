// ignore_for_file: avoid_print, avoid_function_literals_in_foreach_calls
import 'dart:io';

// Lit une ligne au clavier après avoir affiché une invite
String lire(String invite) {
  stdout.write(invite);
  return stdin.readLineSync() ?? '';
}

void exemple() {
  print('--- Boucle forEach sur une List ---');
  List<int> list = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  //---- foreach
  int sum = 0;
  list.forEach((int e) => sum += e);

  print('Liste : $list');
  print('Somme : $sum');

  print('--- Boucle forEach sur une Map ---');
  Map<String, int> notes = {'Dart': 18, 'Flutter': 19};
  notes.forEach((String cle, int valeur) => print('$cle : $valeur/20'));
}

void avecSaisie() {
  String saisie = lire('Saisir des entiers séparés par des espaces : ');
  List<int> nombres = [];
  saisie.trim().split(RegExp(r'\s+')).forEach((String morceau) {
    int? valeur = int.tryParse(morceau);
    if (valeur != null) {
      nombres.add(valeur);
    }
  });

  if (nombres.isEmpty) {
    print('Erreur : aucun entier valide saisi');
    return;
  }

  int sum = 0;
  nombres.forEach((int e) {
    sum += e;
    print('e = $e -> sum = $sum');
  });
  print('Somme : $sum');
}

void main() {
  while (true) {
    print('\n=== Boucle forEach ===');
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
