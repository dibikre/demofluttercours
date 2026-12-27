import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../composants/entete_soleil.dart';
import '../../composants/ui_soleil_foret.dart';
import '../../theme/soleil_foret_theme.dart';
import '../menu.bottom.dart';

/// Page Profil selon DESIGN.md §8 :
/// sans soleil, photo de 112 centrée à cheval sur le bas de l'en-tête, puis sections.
class MonProfil extends StatefulWidget {
  const MonProfil({super.key});

  @override
  State<MonProfil> createState() => _MonProfilState();
}

class _MonProfilState extends State<MonProfil> {
  static const String _nomComplet = 'DIBI Kre Michael';
  static const String _filiere = 'SDDI4';
  static const String _classe = 'SDDI4 G2';
  static const String _github = 'https://github.com/dibikre/demofluttercours';

  bool _copie = false;
  Timer? _minuteur;

  @override
  void dispose() {
    _minuteur?.cancel();
    super.dispose();
  }

  void _copierGithub() {
    Clipboard.setData(const ClipboardData(text: _github));
    HapticFeedback.lightImpact();
    setState(() => _copie = true);
    afficherMessageTemporaire(context, 'Lien GitHub copié dans le presse-papiers');
    _minuteur?.cancel();
    _minuteur = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _copie = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget avatar = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: AppColors.vert, width: 3),
        boxShadow: AppColors.ombreDouce,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipOval(
            child: Image.asset(
              'assets/images/photo.jpg',
              width: 112,
              height: 112,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 112,
                height: 112,
                color: AppColors.vertClair,
                child: const Icon(
                  Icons.person_rounded,
                  size: 56,
                  color: AppColors.vert,
                ),
              ),
            ),
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.vert, width: 2),
              ),
              child: const Icon(
                Icons.school_rounded,
                color: AppColors.vert,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );

    return PageSoleilForet(
      titre: 'Mon profil',
      afficherSoleil: false,
      elementChevauchant: avatar,
      hauteurChevauchement: 60,
      largeurMaxContenu: 560,
      bottomNavigationBar: const MenuBottom(currentIndex: 2),
      navigationLaterale: const BarreNavigationLaterale(routeActive: 'profil'),
      enfants: [
        Text(
          _nomComplet,
          textAlign: TextAlign.center,
          style: AppTypography.titrePage.copyWith(color: AppColors.foret),
        ),
        const SizedBox(height: 6),
        Text(
          '$_filiere · $_classe',
          textAlign: TextAlign.center,
          style: AppTypography.legende.copyWith(fontSize: 15),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        const Text(
          'Informations académiques',
          style: AppTypography.titreSection,
        ),
        const SizedBox(height: AppSpacing.sousTitreSection),
        const CarteStatique(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _LigneInfoProfil(
                icone: Icons.school_rounded,
                titre: 'Filière',
                valeur: _filiere,
              ),
              Divider(indent: 72, endIndent: 16),
              _LigneInfoProfil(
                icone: Icons.groups_rounded,
                titre: 'Classe',
                valeur: _classe,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        const Text(
          'Projet et code source',
          style: AppTypography.titreSection,
        ),
        const SizedBox(height: AppSpacing.sousTitreSection),
        CarteInteractive(
          onTap: _copierGithub,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const PastilleIcone(icone: Icons.code_rounded),
              const SizedBox(width: AppSpacing.entreIconeEtTexte),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Dépôt GitHub', style: AppTypography.legende),
                    const SizedBox(height: 2),
                    Text(
                      _github,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titreCarte.copyWith(
                        fontSize: 15,
                        color: AppColors.vert,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              BadgeDoux(
                texte: _copie ? 'Copié' : 'Copier',
                couleurFond: AppColors.vertClair,
                couleurTexte: AppColors.foret,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LigneInfoProfil extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String valeur;

  const _LigneInfoProfil({
    required this.icone,
    required this.titre,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          PastilleIcone(icone: icone),
          const SizedBox(width: AppSpacing.entreIconeEtTexte),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titre, style: AppTypography.legende),
                const SizedBox(height: 2),
                Text(valeur, style: AppTypography.titreCarte),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
