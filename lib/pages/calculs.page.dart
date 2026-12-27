import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../composants/entete_soleil.dart';
import '../composants/ui_soleil_foret.dart';
import '../theme/soleil_foret_theme.dart';
import 'menu.bottom.dart';
import 'menu.page.dart';

/// Page Calculatrice selon le modèle « Outil » (DESIGN.md §8) :
/// résultat en haut en Affichage, touches de 64 espacées de 12 en bas.
class Calculs extends StatefulWidget {
  const Calculs({super.key});

  @override
  State<Calculs> createState() => _CalculsState();
}

class _CalculsState extends State<Calculs> {
  final TextEditingController _ctrlNombre1 = TextEditingController();
  final TextEditingController _ctrlNombre2 = TextEditingController();

  double _nombre1 = 0;
  double _nombre2 = 0;
  String _resultat = '0';
  bool _estErreur = false;
  int _versionResultat = 0;

  @override
  void dispose() {
    _ctrlNombre1.dispose();
    _ctrlNombre2.dispose();
    super.dispose();
  }

  double _calculer(String operation) {
    if (operation == '+') return _nombre1 + _nombre2;
    if (operation == '-') return _nombre1 - _nombre2;
    if (operation == '*') return _nombre1 * _nombre2;
    if (operation == '/') {
      if (_nombre2 == 0) {
        throw Exception('Division par zéro impossible');
      }
      return _nombre1 / _nombre2;
    }
    throw Exception('Opération inconnue');
  }

  void _afficher(String operation) {
    HapticFeedback.lightImpact();
    String texte;
    bool erreur = false;
    try {
      final double res = _calculer(operation);
      texte = res == res.truncateToDouble()
          ? res.toInt().toString()
          : res.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
    } catch (e) {
      erreur = true;
      texte = e.toString().replaceFirst('Exception: ', '');
    }
    setState(() {
      _resultat = texte;
      _estErreur = erreur;
      _versionResultat++;
    });
  }

  void _reinitialiser() {
    _ctrlNombre1.clear();
    _ctrlNombre2.clear();
    setState(() {
      _nombre1 = 0;
      _nombre2 = 0;
      _resultat = '0';
      _estErreur = false;
      _versionResultat++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: 'Calculatrice',
      largeurMaxContenu: 560,
      drawer: const MenuPage(routeActive: 'calculs'),
      navigationLaterale:
          const BarreNavigationLaterale(routeActive: 'calculs'),
      enfants: [
        // Carte de résultat en dégradé forêt avec valeur en Affichage (44 ExtraBold)
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 120),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.degradeForet,
            borderRadius: BorderRadius.circular(AppRadii.carte),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Résultat',
                style: AppTypography.legende.copyWith(
                  color: AppColors.surface.withAlpha(215),
                ),
              ),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: Text(
                  _resultat,
                  key: ValueKey(_versionResultat),
                  style: (_estErreur
                          ? AppTypography.titreSection
                          : AppTypography.affichage)
                      .copyWith(
                    color: _estErreur ? AppColors.soleil : AppColors.surface,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        CarteStatique(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _ctrlNombre1,
                onChanged: (valeur) =>
                    _nombre1 = double.tryParse(valeur.replaceAll(',', '.')) ?? 0,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                maxLength: 15,
                decoration: const InputDecoration(
                  labelText: 'Premier nombre',
                  hintText: 'Taper un nombre',
                  counterText: '',
                  prefixIcon: Icon(Icons.looks_one_rounded),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _ctrlNombre2,
                onChanged: (valeur) =>
                    _nombre2 = double.tryParse(valeur.replaceAll(',', '.')) ?? 0,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                maxLength: 15,
                decoration: const InputDecoration(
                  labelText: 'Deuxième nombre',
                  hintText: 'Taper un nombre',
                  counterText: '',
                  prefixIcon: Icon(Icons.looks_two_rounded),
                ),
              ),
              const SizedBox(height: 20),
              // Touches d'opération de 64 dp espacées de 12 dp
              Row(
                children: [
                  _touche('+', 'Addition'),
                  const SizedBox(width: 12),
                  _touche('/', 'Division'),
                  const SizedBox(width: 12),
                  _touche('*', 'Multiplication'),
                  const SizedBox(width: 12),
                  _touche('-', 'Soustraction'),
                ],
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _reinitialiser,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Réinitialiser'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _touche(String operation, String libelleAccessibilite) {
    return Expanded(
      child: Semantics(
        button: true,
        label: libelleAccessibilite,
        child: SizedBox(
          height: 64,
          child: ElevatedButton(
            onPressed: () => _afficher(operation),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.champ),
              ),
            ),
            child: Text(
              operation,
              style: AppTypography.titrePage.copyWith(
                color: AppColors.surface,
                fontSize: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}