// ignore_for_file: avoid_print
import 'dart:io';

// Lit une ligne au clavier après avoir affiché une invite
String lire(String invite) {
  stdout.write(invite);
  return stdin.readLineSync() ?? '';
}

void exemple() {
  print('--- Boucle for ---');
  List<int> list = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  int sum = 0;

  for (int i = 0; i < list.length; i++) {
    sum += list[i];
  }

  print('Liste : $list');
  print('Somme : $sum');
}

void avecSaisie() {
  int? n = int.tryParse(lire('Additionner les entiers de 1 jusqu\'à : '));
  if (n == null || n < 1) {
    print('Erreur : veuillez saisir un entier supérieur ou égal à 1');
    return;
  }

  int sum = 0;
  for (int i = 1; i <= n; i++) {
    sum += i;
    print('i = $i -> sum = $sum');
  }
  print('Somme totale de 1 à $n = $sum');
}

void main() {
  while (true) {
    print('\n=== Boucle for ===');
    print('1. Exécuter l\'exemple');
    print('2. Tester avec ma limite');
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
