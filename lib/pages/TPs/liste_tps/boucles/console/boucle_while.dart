// ignore_for_file: avoid_print
import 'dart:io';

// Lit une ligne au clavier après avoir affiché une invite
String lire(String invite) {
  stdout.write(invite);
  return stdin.readLineSync() ?? '';
}

void exemple() {
  print('--- Boucle do-while ---');
  List<int> list = [1, 14, 3, 4, 5, 6, 7, 8, 9];
  int sum = 0;

  int i = 0;

  do {
    sum += list[i];
    i++;
  } while (i < list.length);

  print('Liste : $list');
  print('Somme : $sum');

  print('--- Différence while vs do-while (condition fausse dès le départ) ---');
  int compteurWhile = 10;
  while (compteurWhile < 5) {
    print('while exécuté');
    compteurWhile++;
  }
  print('while : 0 exécution (compteurWhile = $compteurWhile)');

  int compteurDoWhile = 10;
  do {
    print('do-while : exécuté au moins une fois (compteurDoWhile = $compteurDoWhile)');
    compteurDoWhile++;
  } while (compteurDoWhile < 5);
}

void avecSaisie() {
  print('Saisissez des nombres à additionner (tapez 0 pour arrêter) :');
  int sum = 0;
  int saisies = 0;
  int valeur = 0;

  do {
    int? lu = int.tryParse(lire('Nombre (0 pour terminer) : '));
    if (lu == null) {
      print('Entier invalide, ignoré.');
      continue;
    }
    valeur = lu;
    if (valeur != 0) {
      sum += valeur;
      saisies++;
      print('Somme partielle : $sum');
    }
  } while (valeur != 0);

  print('Nombre de valeurs saisies : $saisies, somme totale : $sum');
}

void main() {
  while (true) {
    print('\n=== Boucles while et do-while ===');
    print('1. Exécuter l\'exemple');
    print('2. Additionner avec do-while');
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
