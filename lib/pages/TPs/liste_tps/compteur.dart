import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';

/// TP 2 : Compteur (exemple 2 du cours — StatefulWidget).
class Compteur extends StatefulWidget {
  final String title;

  const Compteur({super.key, this.title = 'TP 2 : Compteur'});

  @override
  State<Compteur> createState() => _CompteurState();
}

class _CompteurState extends State<Compteur> {
  int _counter = 0;

  void _incrementCounter() {
    HapticFeedback.lightImpact();
    setState(() => _counter++);
  }

  void _reinitialiser() {
    setState(() => _counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: widget.title,
      afficherRetour: true,
      largeurMaxContenu: 560,
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Incrémenter',
        child: const Icon(Icons.add_rounded, size: 28),
      ),
      enfants: [
        CarteStatique(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          child: Column(
            children: [
              Text(
                'Vous avez incrémenté le compteur :',
                textAlign: TextAlign.center,
                style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
              ),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.25),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: Text(
                  '$_counter',
                  key: ValueKey(_counter),
                  style: AppTypography.affichage.copyWith(
                    color: AppColors.foret,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'fois',
                style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _incrementCounter,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Incrémenter'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: _reinitialiser,
                    child: const Text('Zéro'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}