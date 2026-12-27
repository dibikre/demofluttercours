import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../composants/ui_soleil_foret.dart';
import '../../../../theme/soleil_foret_theme.dart';

/// Onglet indiquant quel fichier console exécuter, avec bouton de copie.
class OngletExecuter extends StatefulWidget {
  final String titre;
  final String fichier;

  const OngletExecuter({
    super.key,
    required this.titre,
    required this.fichier,
  });

  @override
  State<OngletExecuter> createState() => _OngletExecuterState();
}

class _OngletExecuterState extends State<OngletExecuter> {
  bool _copie = false;
  Timer? _minuteur;

  @override
  void dispose() {
    _minuteur?.cancel();
    super.dispose();
  }

  void _copierCommande() {
    Clipboard.setData(ClipboardData(text: 'dart run ${widget.fichier}'));
    HapticFeedback.lightImpact();
    setState(() => _copie = true);
    afficherMessageTemporaire(context, 'Commande copiée dans le presse-papiers');
    _minuteur?.cancel();
    _minuteur = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _copie = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CarteStatique(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.titre, style: AppTypography.titreSection),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.fond,
              borderRadius: BorderRadius.circular(AppRadii.champ),
              border: Border.all(color: AppColors.contour),
            ),
            child: SelectableText(
              'executer le code: ${widget.fichier}',
              style: AppTypography.corps.copyWith(
                fontFamily: 'monospace',
                fontSize: 14,
                color: AppColors.foret,
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _copierCommande,
            icon: Icon(
              _copie ? Icons.check_rounded : Icons.copy_rounded,
              size: 20,
            ),
            label: Text(_copie ? 'Copié' : 'Copier la commande dart run'),
          ),
        ],
      ),
    );
  }
}